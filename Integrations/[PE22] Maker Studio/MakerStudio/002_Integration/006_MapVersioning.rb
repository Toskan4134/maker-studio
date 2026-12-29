#===============================================================================
# MakerStudio - Map Versioning
#
# One logical map (map_id) can hold multiple full "versions" of its content
# (tiles + events + extended layers), all stored INSIDE the same MapXXX.rxdata
# under a native @map_versions instance variable on the RPG::Map. Vanilla RPG
# Maker XP ignores unknown ivars, so the base map (version 0) is untouched and
# still loads in stock RMXP. No sidecar files.
#
# A version is selected in-game by a switch or variable chosen in the editor.
# When the selector's state changes, the WHOLE current map swaps in place with
# no Transfer Player / map change: the player stays put and the world changes
# around them. This reuses the same live-swap mechanics as pbRefreshLiveMapData
# (002_Integration/001_Hooks.rb).
#
# Storage (@map_versions ivar on the base RPG::Map):
#   [ { "index"    => 1,
#       "name"     => "Cinematic",
#       "selector" => { "kind" => "variable", "id" => 27, "value" => 4 },
#       "map"      => <a full nested RPG::Map> },
#     { "index"    => 2,
#       "name"     => "Destroyed",
#       "selector" => { "kind" => "switch", "id" => 88 },
#       "map"      => <RPG::Map> } ]
# Each "map" is a complete RPG::Map (its own @data Table3, @events, @tileset_id,
# and its own @extended_layers JSON for that version's fog/shadow/extended). It
# arrives ready-to-use from a single load_data of the base map — no base64,
# no nested Marshal.load.
#
# Active-version rule: evaluate entries by ASCENDING index; the FIRST whose
# selector matches wins (variable == value, or switch ON); none match => version
# 0 (the base map on disk).
#===============================================================================
module MakerStudio
  @active_version    = {}  # map_id => last applied version index
  @base_map_cache    = {}  # map_id => base RPG::Map loaded from disk (manifest source)
  @versions_cache    = {}  # map_id => index-sorted Array of version entry hashes

  #---------------------------------------------------------------------------
  # Load (and cache) the base map from disk. The base map carries @map_versions;
  # we read it from disk (not $game_map.@map) because after a swap @map points at
  # a version map that has no @map_versions of its own.
  #---------------------------------------------------------------------------
  def self.base_map_for(map_id)
    @base_map_cache ||= {}
    return @base_map_cache[map_id] if @base_map_cache.has_key?(map_id)
    rpg = (load_data(sprintf("Data/Map%03d.rxdata", map_id)) rescue nil)
    @base_map_cache[map_id] = rpg
  end

  #---------------------------------------------------------------------------
  # Index-sorted version manifest for a map (empty array when the map has none).
  # Entries are the raw Ruby hashes from @map_versions (string keys).
  #---------------------------------------------------------------------------
  def self.versions_manifest(map_id)
    @versions_cache ||= {}
    return @versions_cache[map_id] if @versions_cache.has_key?(map_id)
    base = base_map_for(map_id)
    arr  = base ? (base.instance_variable_get(:@map_versions) rescue nil) : nil
    sorted = arr.is_a?(Array) ? arr.sort_by { |v| (v["index"] || 0).to_i } : []
    @versions_cache[map_id] = sorted
  end

  #---------------------------------------------------------------------------
  # Resolve the active version index from current switch/variable state.
  # Returns 0 (base) when nothing matches.
  #---------------------------------------------------------------------------
  def self.active_version_index(map_id)
    versions_manifest(map_id).each do |v|
      sel = v["selector"]
      next unless sel.is_a?(Hash)
      case sel["kind"]
      when "variable"
        cur  = $game_variables[sel["id"].to_i]
        want = sel["value"]
        return v["index"].to_i if cur == want || cur.to_s == want.to_s
      when "switch"
        return v["index"].to_i if $game_switches[sel["id"].to_i] == true
      end
    end
    0
  end

  #---------------------------------------------------------------------------
  # The RPG::Map for a version index. Index 0 => the base map (from disk); else
  # the nested RPG::Map stored in the matching @map_versions entry. nil if absent.
  #---------------------------------------------------------------------------
  def self.version_map(map_id, index)
    return base_map_for(map_id) if index == 0
    entry = versions_manifest(map_id).find { |v| v["index"].to_i == index }
    entry ? entry["map"] : nil
  end

  #---------------------------------------------------------------------------
  # Currently-applied version index for a map (0 = base / unversioned).
  # Public reader used by the Game_SelfSwitches override below.
  #---------------------------------------------------------------------------
  def self.active_version_for(map_id)
    (@active_version && @active_version[map_id]) || 0
  end

  #---------------------------------------------------------------------------
  # Namespace a self-switch key per active version.
  #
  # Self-switch keys are [map_id, event_id, letter]. Versions share map_id, so
  # without this the SAME [map_id, event_id, letter] is used by what are really
  # DIFFERENT events across versions (e.g. base event #1 = a person, version #1
  # event #1 = a surf spot) — toggling one wrongly affects the other, and an
  # event whose only pages are self-switch-gated shows/hides based on the wrong
  # version's state. We rebase keys for non-base versions to a 4-element key
  # ["mkstv<N>", map_id, event_id, letter], which can never collide with a
  # vanilla 3-element key. Base (version 0) / unversioned maps are untouched, so
  # existing saves and non-versioned maps behave exactly as before.
  #---------------------------------------------------------------------------
  def self.versioned_self_switch_key(key)
    return key unless key.is_a?(Array) && key.size == 3
    v = active_version_for(key[0])
    return key if v == 0
    ["mkstv#{v}", key[0], key[1], key[2]]
  end

  #---------------------------------------------------------------------------
  # Swap the live $game_map to the given version, IN PLACE (no Transfer Player).
  # Models 002_Integration/001_Hooks.rb#pbRefreshLiveMapData.
  #---------------------------------------------------------------------------
  def self.apply_map_version(map_id, index)
    return unless $game_map && $game_map.map_id == map_id
    fresh = version_map(map_id, index)
    return unless fresh && fresh.respond_to?(:data) && fresh.data

    # Different tileset per version: reload tilesets so the new graphic / passage
    # data is available (Game_Map reads its tileset via @map.tileset_id).
    fresh_tilesets = (load_data("Data/Tilesets.rxdata") rescue nil)
    if fresh_tilesets
      $data_tilesets = fresh_tilesets
      RPG::Cache.clear if defined?(RPG::Cache)
    end

    # Point Game_Map at the version's RPG::Map (carries @tileset_id, @data,
    # @events and the version's own @extended_layers). Game_Map#data/#width/etc
    # all delegate to @map, so the live map now reads from `fresh` directly — no
    # cell copy needed (the old hand-copy wrote fresh.data into itself).
    $game_map.instance_variable_set(:@map, fresh)

    # CRITICAL: mirror Game_Map#setup — rebuild @tileset_name / @autotile_names /
    # @passages / @priorities / @terrain_tags from the (possibly different)
    # version tileset. The TilemapRenderer reads map.autotile_names/priorities/
    # terrain_tags and collision reads @passages; without this they stay on the
    # previous version's tileset and tiles + collision break.
    $game_map.send(:updateTileset) if $game_map.respond_to?(:updateTileset, true)

    # Mark the active version NOW — before rebuilding events — so each new
    # Game_Event's internal refresh reads self-switches from THIS version's
    # namespace (see versioned_self_switch_key). Setting it only at the end made
    # the rebuild evaluate page conditions against the wrong version's self-
    # switch state, so self-switch-gated events showed/hid incorrectly.
    @active_version[map_id] = index

    # Rebuild events from the version's event hash (3rd arg required for moveto).
    # Game_Event.new runs refresh internally (selects the active page).
    if fresh.events
      new_events = {}
      fresh.events.each do |key, rpg_event|
        new_events[key] = Game_Event.new(map_id, rpg_event, $game_map)
      end
      $game_map.instance_variable_set(:@events, new_events)
    end

    # Rebuild common-event objects too (setup does this; harmless to refresh).
    if defined?($data_common_events) && $data_common_events
      new_common = {}
      (1...$data_common_events.size).each do |i|
        new_common[i] = Game_CommonEvent.new(i)
      end
      $game_map.instance_variable_set(:@common_events, new_common)
    end

    # Leave the running interpreter alone: Interpreter#clear zeroes its map and
    # event ids but not its command list, so the event would run on into Map000.
    $game_map.refresh if $game_map.respond_to?(:refresh)

    # Reload MakerStudio extended layers (fog / shadow / extended / native props)
    # from the swapped @map's @extended_layers, busting per-map caches first.
    clear_all_caches if respond_to?(:clear_all_caches)
    MakerStudio::TileEffects.clear_cache if defined?(MakerStudio::TileEffects)
    load_extended_layers_for_map(map_id, $game_map)
    # Re-apply this version's per-map panorama / battleback + native-fog
    # suppression (the version's own @extended_layers mapSettings / fogLayers).
    if respond_to?(:apply_map_background_overrides)
      apply_map_background_overrides($game_map, map_id)
    end

    # Rebuild character spritesets (so swapped events get fresh sprites) and
    # force a full renderer REFRESH (not a dispose). The stale-tile glitch that
    # used to need a full renderer dispose is now fixed by the TileSprite#
    # set_bitmap transform reset (see below) — the base update re-runs set_bitmap
    # for every visible tile on refresh, and clears stale transforms for off-
    # screen tiles when they scroll back in. Disposing the renderer every swap
    # was the source of the post-swap lag; a refresh is far cheaper and the
    # set_bitmap reset keeps tiles correct.
    if $scene.respond_to?(:map_renderer) && $scene.map_renderer
      $scene.map_renderer.refresh
    end
    if $scene.respond_to?(:disposeSpritesets) && $scene.respond_to?(:createSpritesets)
      $scene.disposeSpritesets
      $scene.createSpritesets
    end

    @active_version[map_id] = index
  end

  #---------------------------------------------------------------------------
  # Swap the current map when its selector resolves to another version. Runs once
  # per frame and after a transfer, never from Game_Map#update: rebuilding the
  # spritesets and events while the maps are being updated corrupts the scene
  # (events stop rendering and lose collision). Allocation-free when nothing changed.
  #---------------------------------------------------------------------------
  def self.sync_active_version
    return unless $game_map
    map_id = $game_map.map_id
    return if versions_manifest(map_id).empty?
    want = active_version_index(map_id)
    apply_map_version(map_id, want) if want != active_version_for(map_id)
  end

  #---------------------------------------------------------------------------
  # Optional explicit API for map makers. Forces a version now; does NOT change
  # the bound selector (use Control Switch / Variable for persistent changes).
  #---------------------------------------------------------------------------
  def self.set_map_version(map_id, index)
    apply_map_version(map_id, index)
  end

  #---------------------------------------------------------------------------
  # Drop per-map applied marker + manifest memo so the next setup re-evaluates
  # against a freshly loaded base map (picks up editor hot-reloads).
  #---------------------------------------------------------------------------
  def self.reset_version_state(map_id)
    @active_version.delete(map_id) if @active_version
    @versions_cache.delete(map_id) if @versions_cache
    @base_map_cache.delete(map_id) if @base_map_cache
  end

  #---------------------------------------------------------------------------
  # Drop all applied-version markers (e.g. on save -> Continue / new game).
  #---------------------------------------------------------------------------
  def self.reset_all_version_state
    @active_version = {}
  end
end

#-------------------------------------------------------------------------------
# Tile-sprite transform reset on rebind.
#
# The engine's TilemapRenderer::TileSprite#set_bitmap resets zoom/src_rect/
# visible but NOT angle / mirror / opacity / ox / oy (see gotchas.md). The
# renderer recycles a fixed pool of tile sprites as the camera scrolls: when a
# slot that previously showed a ROTATED or FLIPPED per-tile-property tile is
# reused for a plain tile (or a different version's tile after a swap), it keeps
# the stale rotation/flip — tiles appear to "flip" / change properties when
# scrolled off-screen and back. MakerStudio only binds properties onto sprites
# whose cell HAS them (in its refresh_tile hook), so a plain tile inheriting a
# stale transform is never corrected.
#
# Fix: reset those leftover transform fields inside set_bitmap. MakerStudio's
# refresh_tile hook runs right after the base one and re-applies real rotation/
# flip/opacity on top, so prop tiles are unaffected; only stale carry-over is
# cleared. Pattern A (alias once guarded, def unconditional) for F12 survival.
#-------------------------------------------------------------------------------
class TilemapRenderer
  class TileSprite < Sprite
    unless method_defined?(:__mkst_ver__set_bitmap) || private_method_defined?(:__mkst_ver__set_bitmap)
      alias_method :__mkst_ver__set_bitmap, :set_bitmap
    end
    def set_bitmap(filename, tile_id, autotile, animated, priority, bitmap)
      __mkst_ver__set_bitmap(filename, tile_id, autotile, animated, priority, bitmap)
      return unless MakerStudio::ENABLED
      # Clear transform state the base set_bitmap leaves untouched, so a recycled
      # sprite never inherits a previous tile's rotation / flip / fade / offset.
      self.angle   = 0   if self.angle != 0
      self.mirror  = false if self.mirror
      self.opacity = 255 if self.opacity != 255
      self.ox      = 0   if self.ox != 0
      self.oy      = 0   if self.oy != 0
    end
  end
end

#-------------------------------------------------------------------------------
# Per-version self-switch namespacing.
#
# Self-switch keys are [map_id, event_id, letter]. Map Versioning reuses one
# map_id for multiple versions whose events differ, so a vanilla key collides
# across versions. We rebase keys to the active version (see
# MakerStudio.versioned_self_switch_key) at the single choke point — the
# Game_SelfSwitches accessors — so EVERY reader/writer (page conditions, command
# 123 Control Self Switch, Game_Event#refresh, etc.) is covered with no other
# changes. Base / unversioned maps keep their original 3-element key, so saves
# and non-versioned maps are byte-identical to before. Pattern A for F12.
#-------------------------------------------------------------------------------
class Game_SelfSwitches
  unless method_defined?(:__mkst_ver__get) || private_method_defined?(:__mkst_ver__get)
    alias_method :__mkst_ver__get, :[]
  end
  def [](key)
    return __mkst_ver__get(key) unless MakerStudio::ENABLED
    __mkst_ver__get(MakerStudio.versioned_self_switch_key(key))
  end

  unless method_defined?(:__mkst_ver__set) || private_method_defined?(:__mkst_ver__set)
    alias_method :__mkst_ver__set, :[]=
  end
  def []=(key, value)
    return __mkst_ver__set(key, value) unless MakerStudio::ENABLED
    __mkst_ver__set(MakerStudio.versioned_self_switch_key(key), value)
  end
end

#===============================================================================
# Triggers
#===============================================================================
# Fresh map setup loaded the base map -> forget any applied marker so the poll
# re-evaluates the selector (and re-reads the manifest in case it changed).
EventHandlers.add(:on_game_map_setup, :maker_studio_versioning,
  proc { |map_id, map, tileset|
    next unless MakerStudio::ENABLED
    MakerStudio.reset_version_state(map_id)
  }
)

#-------------------------------------------------------------------------------
# Save -> Continue refresh: 002_Integration/001_Hooks.rb already aliases
# Game.load_map to reload the BASE map. Chain a second alias so version markers
# are cleared afterward; the per-frame poll then re-applies the correct version
# for the loaded switch / variable state (which is saved in $game_switches /
# $game_variables). Pattern A (alias once guarded, def unconditional) so the
# override survives an mkxp F12 soft-reset (ruby-plugin-integration.md S2/S10).
#-------------------------------------------------------------------------------
module Game
  unless method_defined?(:__mkst_ver__load_map) || private_method_defined?(:__mkst_ver__load_map)
    alias_method :__mkst_ver__load_map, :load_map
    module_function :__mkst_ver__load_map
  end
  def load_map
    __mkst_ver__load_map
    return unless MakerStudio::ENABLED
    MakerStudio.reset_all_version_state
  end
  module_function :load_map
end

#-------------------------------------------------------------------------------
# Swap points. Both run before the map interpreter, so an autorun of the base map
# never starts on a map whose version is already active: the engine loops back to
# the interpreter in the same frame as a transfer, and a new game or Continue goes
# straight to the first update. Pattern A.
#-------------------------------------------------------------------------------
class Scene_Map
  unless method_defined?(:__mkst_ver__scene_update) || private_method_defined?(:__mkst_ver__scene_update)
    alias_method :__mkst_ver__scene_update, :update
  end
  def update(*args)
    MakerStudio.sync_active_version if MakerStudio::ENABLED
    __mkst_ver__scene_update(*args)
  end

  unless method_defined?(:__mkst_ver__transfer_player) || private_method_defined?(:__mkst_ver__transfer_player)
    alias_method :__mkst_ver__transfer_player, :transfer_player
  end
  def transfer_player(*args)
    __mkst_ver__transfer_player(*args)
    MakerStudio.sync_active_version if MakerStudio::ENABLED
  end
end

#-------------------------------------------------------------------------------
# A reload from disk (editor save while the game runs, "Reload Map Data", Continue
# in debug) puts the BASE map into $game_map. Forget the applied version and apply
# it again, or the player is left on the base map's tiles and collisions. Pattern A.
#-------------------------------------------------------------------------------
if defined?(pbRefreshLiveMapData)
  unless defined?(__mkst_ver__pbRefreshLiveMapData)
    alias __mkst_ver__pbRefreshLiveMapData pbRefreshLiveMapData
  end
  def pbRefreshLiveMapData(map_id)
    __mkst_ver__pbRefreshLiveMapData(map_id)
    return unless MakerStudio::ENABLED
    MakerStudio.reset_version_state(map_id)
    MakerStudio.sync_active_version
  end
end
