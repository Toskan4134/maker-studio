#===============================================================================
# MakerStudio - Hooks & Menu Integration
# Uses the Tauri v2 desktop app for tile editing (reads .rxdata directly).
#===============================================================================

#---------------------------------------------------------------------------
# Debug menu entries under MakerStudio
#---------------------------------------------------------------------------
if $DEBUG
  # Register the parent menu. MenuHandlers.add overwrites by key, so re-adding
  # is a harmless no-op — no existence guard needed. (Avoid MenuHandlers.get:
  # it is absent on some LBDS / Essentials v21.1 builds and raises NoMethodError.)
  MenuHandlers.add(:debug_menu, :maker_studio_menu, {
    "name"        => _INTL("Maker Studio..."),
    "parent"      => :main,
    "description" => _INTL("Maker Studio plugin.")
  })

  # Command: Open Maker Studio (launches Tauri editor directly with current project)
  MenuHandlers.add(:debug_menu, :ms_open_editor, {
    "name"        => _INTL("Open Maker Studio"),
    "parent"      => :maker_studio_menu,
    "description" => _INTL("Open Maker Studio for this project."),
    "effect"      => proc {
      pbOpenMakerStudio
    }
  })

  # Command: Reload Map Data
  MenuHandlers.add(:debug_menu, :ms_reload_map_data, {
    "name"        => _INTL("Reload Map Data"),
    "parent"      => :maker_studio_menu,
    "description" => _INTL("Hot-reload current map: clears cache, reloads .rxdata and extended layers, refreshes renderer."),
    "effect"      => proc {
      pbReloadCurrentMapData
    }
  })

  # Command: Live Reload on/off
  MenuHandlers.add(:debug_menu, :ms_live_reload, {
    "name"        => _INTL("Live Reload (on save)"),
    "parent"      => :maker_studio_menu,
    "description" => _INTL("Turn the editor's save-triggered map reload on or off for this session."),
    "effect"      => proc {
      on = MakerStudio.live_reload_toggle
      pbMessage(on ? _INTL("Live reload ON.") : _INTL("Live reload OFF."))
    }
  })
end

#---------------------------------------------------------------------------
# Locate the installed (or portable) Maker Studio editor.
# The app is no longer bundled with the plugin — it is installed separately
# from the Releases page (MakerStudio::DOWNLOAD_URL) and auto-updates itself.
# Returns the path to launch, or nil if not found.
#   1. Portable copy dropped at EDITOR_EXE_PATH (next to the plugin).
#   2. Per-OS install location of the packaged app.
#---------------------------------------------------------------------------
module MakerStudio
  def self.host_os
    case RUBY_PLATFORM
    when /mswin|mingw|cygwin/i then :windows
    when /darwin/i             then :macos
    else                            :linux
    end
  end

  def self.find_editor_executable
    # 1. Portable copy next to the plugin
    portable = File.expand_path(EDITOR_EXE_PATH)
    return portable if File.exist?(portable)

    # 2. Per-OS install location
    case host_os
    when :windows
      [ENV["LOCALAPPDATA"], ENV["PROGRAMFILES"], ENV["PROGRAMFILES(X86)"], ENV["APPDATA"]].each do |base|
        next unless base
        exe = File.join(base, "Maker Studio", "maker-studio.exe")
        return exe if File.exist?(exe)
      end
    when :macos
      app = "/Applications/Maker Studio.app"
      return app if File.exist?(app)
    when :linux
      ["/usr/bin/maker-studio", "/usr/local/bin/maker-studio",
       File.expand_path("~/.local/bin/maker-studio")].each do |p|
        return p if File.exist?(p)
      end
    end
    nil
  end
end

#---------------------------------------------------------------------------
# Launch Maker Studio with the current project path. No map picker needed —
# the editor has its own map browser. Falls back to the download link.
#---------------------------------------------------------------------------
def pbOpenMakerStudio
  root_path = File.expand_path(Dir.pwd)
  editor = MakerStudio.find_editor_executable
  unless editor
    pbMessage(_INTL("Maker Studio is not installed.\nDownload it from:\n{1}", MakerStudio::DOWNLOAD_URL))
    return
  end

  case MakerStudio.host_os
  when :windows
    system("start \"\" \"#{editor.gsub("/", "\\")}\" \"#{root_path.gsub("/", "\\")}\"")
  when :macos
    # .app bundle → use `open`; a bare executable → run directly
    if editor.end_with?(".app")
      system("open", "-a", editor, "--args", root_path)
    else
      system(editor, root_path)
    end
  else # linux
    system(editor, root_path)
  end
end

#---------------------------------------------------------------------------
# Refresh in-memory map data so changes are visible immediately
#---------------------------------------------------------------------------
class Game_Map
  def ms_rebuild_events(events)
    @events = {}
    @active_events = []
    @side_stairs = {}
    @display_x_tiles = display_x / REAL_RES_X
    @display_y_tiles = display_y / REAL_RES_Y
    @screen_width_tiles ||= Graphics.width / TILE_WIDTH
    @screen_height_tiles ||= Graphics.height / TILE_HEIGHT
    @display_changed = true
    events.each { |id, event| @events[id] = Game_Event.new(@map_id, event, self) }
    @events.each_value { |event| add_side_stair(@map_id, event) }
  end
end

def pbRefreshLiveMapData(map_id)
  return unless $game_map && $game_map.map_id == map_id
  # Reload tileset data so graphic name / passage / priority changes from the
  # editor are visible immediately without restarting the game.
  fresh_tilesets = load_data("Data/Tilesets.rxdata") rescue nil
  if fresh_tilesets
    $data_tilesets = fresh_tilesets
    # Clear RPG::Cache tileset entries so stale bitmaps are not reused
    RPG::Cache.clear if defined?(RPG::Cache)
  end
  # Reload native tile data from the updated .rxdata into $game_map
  fresh_map = load_data(sprintf("Data/Map%03d.rxdata", map_id)) rescue nil
  if fresh_map && $game_map.data
    # Update the RPG::Map reference so DataStore can read @extended_layers
    $game_map.instance_variable_set(:@map, fresh_map)
    # Game_Map caches the tileset's @passages/@priorities/@terrain_tags (and
    # @tileset_name/@autotile_names) at setup. Reloading $data_tilesets above
    # does NOT refresh those cached ivars, so passage/priority/terrain edits
    # from the editor wouldn't apply on hot-reload or Continue — the renderer
    # reads map.priorities (the stale cached array) — until the tile happened to
    # already carry that priority at setup time. Re-read them from the freshly
    # loaded tileset so editor changes take effect immediately.
    ts = $data_tilesets[fresh_map.tileset_id] rescue nil
    if ts
      $game_map.instance_variable_set(:@tileset_name, ts.tileset_name)
      $game_map.instance_variable_set(:@autotile_names, ts.autotile_names)
      # Mirror panorama/battleback too, so base-map "Change Battleback" and
      # tileset-panorama edits apply on live reload — apply_map_background_overrides
      # (below) re-bridges battleback onto metadata and re-suppresses the native
      # panorama when MS panorama layers exist.
      $game_map.instance_variable_set(:@panorama_name, ts.panorama_name)
      $game_map.instance_variable_set(:@panorama_hue, ts.panorama_hue)
      $game_map.instance_variable_set(:@battleback_name, ts.battleback_name)
      $game_map.instance_variable_set(:@passages, ts.passages)
      $game_map.instance_variable_set(:@priorities, ts.priorities)
      $game_map.instance_variable_set(:@terrain_tags, ts.terrain_tags)
    end
    # Game_Map#data reads @map.data, so swapping @map above already applied
    # the fresh tiles; no per-cell copy needed.
    # Rebuild events from the fresh map so new/edited/deleted events
    # appear without a full game restart.
    $game_map.ms_rebuild_events(fresh_map.events || {})
  end
  # Reload extended layers (now reads from embedded @extended_layers in fresh_map)
  MakerStudio.load_extended_layers_for_map(map_id, $game_map)
  MakerStudio.refresh_fog_graphics if MakerStudio.respond_to?(:refresh_fog_graphics)
  # Re-apply per-map panorama / battleback + native-fog suppression after reload.
  if MakerStudio.respond_to?(:apply_map_background_overrides)
    MakerStudio.apply_map_background_overrides($game_map, map_id)
  end
  # Force the TilemapRenderer to rebuild all tile sprites
  if $scene.respond_to?(:map_renderer) && $scene.map_renderer
    $scene.map_renderer.refresh
  end
  # Rebuild spriteset so character sprites match the refreshed events
  if $scene.respond_to?(:disposeSpritesets) && $scene.respond_to?(:createSpritesets)
    $scene.disposeSpritesets
    $scene.createSpritesets
  end
end

#---------------------------------------------------------------------------
# Hot-reload current map data (debug helper)
#---------------------------------------------------------------------------
def pbReloadCurrentMapData
  return unless $game_map
  map_id = $game_map.map_id
  # 1. Full cache nuke: extended data + shadow bitmaps + extra autotile/tileset
  #    bitmaps. Needed because editor changes may have altered source tiles,
  #    shadow config, or extra-autotile assets.
  MakerStudio.clear_all_caches
  MakerStudio::TileEffects.clear_cache
  # 2-4. Reload .rxdata, extended layers JSON, and force renderer refresh
  pbRefreshLiveMapData(map_id)
  # 5. Display brief confirmation message
  pbMessage(_INTL("Map data reloaded"))
end

#---------------------------------------------------------------------------
# Event handler: Load extended layers on new game start
# (:on_game_map_setup may not fire for the very first map load)
#---------------------------------------------------------------------------
EventHandlers.add(:on_new_game, :maker_studio_new_game,
  proc {
    next unless MakerStudio::ENABLED
    next unless $game_map
    MakerStudio.load_extended_layers_for_map($game_map.map_id, $game_map)
  }
)

#---------------------------------------------------------------------------
# Event handler: Load extended layer data when entering a map
#---------------------------------------------------------------------------
EventHandlers.add(:on_game_map_setup, :maker_studio_load,
  proc { |map_id, map, tileset|
    next unless MakerStudio::ENABLED
    MakerStudio.load_extended_layers_for_map(map_id, map)
  }
)

#---------------------------------------------------------------------------
# Event handler: Clean up on map change
#---------------------------------------------------------------------------
EventHandlers.add(:on_leave_map, :maker_studio_cleanup,
  proc { |new_map_id, new_map|
    MakerStudio.clear_extended_layers
  }
)

#---------------------------------------------------------------------------
# Save-load refresh: Game.load_map skips Game_Map#setup when the script
# magic_number matches (the common case), which means the cached @map.data
# inside the save file shadows any edits made to .rxdata after the save.
# Alias load_map to force a refresh from disk so editor changes show up
# immediately on Continue, instead of requiring "Reload Map Data" by hand.
#---------------------------------------------------------------------------
module Game
  class << self
    # Alias the original ONCE, but (re)define load_map UNCONDITIONALLY.
    # An mkxp F12 soft-reset re-evaluates every script: the engine re-runs
    # 001_StartGame (restoring the stock Game.load_map) and then re-runs the
    # plugins. If the `def` lived inside the alias guard it would be skipped
    # on that second pass (the alias name already exists), so our override would
    # be permanently lost after a soft-reset — and on a magic-number-matching
    # Continue, load_map is the only thing that refreshes MakerStudio map data
    # (setup/on_game_map_setup are skipped), so the map would load with no
    # extended layers / native overrides. Keep the def outside the guard.
    # Also guard the alias itself: some v21.1-lineage bases (e.g. v21.1 Hotfixes /
    # Grand Order) may not define load_map, in which case alias_method would raise
    # NameError and abort plugin load.
    if (method_defined?(:load_map) || private_method_defined?(:load_map)) &&
       !method_defined?(:__mkst__load_map) && !private_method_defined?(:__mkst__load_map)
      alias_method :__mkst__load_map, :load_map
    end
    if method_defined?(:__mkst__load_map) || private_method_defined?(:__mkst__load_map)
      def load_map
        __mkst__load_map
        return unless MakerStudio::ENABLED
        return unless $game_map
        if $DEBUG
          # Playtest from the editor: reload map, tileset, events and caches so
          # edits made after the save show up on Continue.
          MakerStudio.clear_all_caches if MakerStudio.respond_to?(:clear_all_caches)
          MakerStudio::TileEffects.clear_cache if defined?(MakerStudio::TileEffects)
          pbRefreshLiveMapData($game_map.map_id)
        else
          # Released game: keep the saved map and events, as Essentials does
          # (saving in Maker Studio bumps magic_number, so an updated game
          # already re-runs Game_Map#setup). Only MakerStudio's own per-map
          # data needs loading, since setup/on_game_map_setup were skipped.
          map_id = $game_map.map_id
          MakerStudio.load_extended_layers_for_map(map_id, $game_map)
          MakerStudio.refresh_fog_graphics if MakerStudio.respond_to?(:refresh_fog_graphics)
          if MakerStudio.respond_to?(:apply_map_background_overrides)
            MakerStudio.apply_map_background_overrides($game_map, map_id)
          end
        end
      end
    end
  end
end
