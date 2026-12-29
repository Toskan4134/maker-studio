###############################################################################
# Maker Studio - Essentials v17.1 - SINGLE-FILE BUILD
#
# Paste as ONE section in the RMXP Script Editor, just ABOVE "Main". Runs on
# the stock RGSS runtime (Game.exe, Ruby 1.8). Ruby-1.8-safe, bundles its own
# JSON parser. The split MakerStudio/ folder is the maintenance source.
#
# Identity read back by the editor (Help -> Check Game Integration). This build
# installs as a pasted script, not a Plugins/ folder, so there is no meta.txt or
# BUILD file to read - these two comment lines ARE the version stamp. Keep the
# exact 'MakerStudio-Build:' / 'MakerStudio-Version:' prefixes; the release
# workflow rewrites the version line.
# MakerStudio-Build: PE17
# MakerStudio-Version: 1.12.2
###############################################################################





###############################################################################
# >>> 000_Settings.rb
###############################################################################
#===============================================================================
# MakerStudio - Settings
#===============================================================================
module MakerStudio
  # Enable/disable the plugin
  ENABLED = true

  # Re-apply the map in place when Maker Studio saves it, while the game is
  # running. Costs one File.file? per second and can only ever fire while the
  # editor is open on this project — it is the editor that writes the sentinel
  # the check looks for. Not gated on $DEBUG: older engines leave it false for
  # a normal Game.exe run, which is exactly when playtesting happens.
  LIVE_RELOAD = true

  # Gate verbose Console.echoln diagnostics (shadow bitmap sizes,
  # extra-autotile loads, etc). Keep off in normal play — on map transfer
  # through connected maps this spams the log.
  DEBUG_LOG = false

  # Layer settings
  NATIVE_LAYERS        = 3   # RPG Maker's native layer count
  MAX_TOTAL_LAYERS     = 16  # Maximum total layers (native + extended)
  DEFAULT_EXT_LAYERS   = 3   # Additional extended layers created by default

  # Tile size constants (must match TilemapRenderer)
  TILE_WIDTH  = 32
  TILE_HEIGHT = 32

  # Visual effect ranges
  # NOTE: Ruby 1.8 (RGSS) hash syntax — `:key => val`, not `key: val`.
  EFFECT_RANGES = {
    :opacity    => { :min => 0,    :max => 255, :default => 255 },
    :rotation   => { :min => 0,    :max => 360, :default => 0   },
    :saturation => { :min => 0,    :max => 200, :default => 100 },
    :hue        => { :min => 0,    :max => 360, :default => 0   },
    :lighting   => { :min => -255, :max => 255, :default => 0   }
  }.freeze

  # Plugin directory path (relative to game root)
  PLUGIN_DIR = "Plugins/MakerStudio"

  # Tauri v2 desktop editor.
  # The editor app is NOT bundled — install it from the download page below, or drop
  # the executable at EDITOR_EXE_PATH for portable use. The launcher checks the portable
  # path first, then the per-OS install location (see 002_Integration/001_Hooks.rb).
  DOWNLOAD_URL    = "https://github.com/Toskan4134/maker-studio/releases/latest"
  EDITOR_EXE_PATH = "Plugins/MakerStudio/003_Editor/maker-studio.exe"

  # Tileset rendering constants (must match TilemapRenderer)
  TILESET_TILES_PER_ROW = 8
  AUTOTILES_COUNT        = 8
  TILES_PER_AUTOTILE     = 48
  TILESET_START_ID       = AUTOTILES_COUNT * TILES_PER_AUTOTILE  # 384
end


###############################################################################
# >>> 001_Core/001_DataStore.rb
###############################################################################
#===============================================================================
# MakerStudio - Data Store (Essentials v17.1)
#
# Maker Studio embeds extended-layer data as a JSON string inside the .rxdata.
# v17.1 runs on the original RGSS runtime (Game.exe, Ruby 1.8.1), which has no
# `json` library and lacks several modern syntax features. So this file:
#   * bundles a small pure-Ruby, 1.8-safe JSON parser (MakerStudio::JSON), and
#   * avoids 1.9+ syntax (symbol-key hashes, &., String#each_char, byte vs char
#     indexing) so the same code also loads on modern Ruby (mkxp ports).
#===============================================================================
module MakerStudio
  #---------------------------------------------------------------------------
  # Minimal JSON parser (objects, arrays, strings, numbers, true/false/null).
  # Hand-rolled and 1.8-safe: uses str[pos, 1] (returns a String in 1.8 AND
  # 1.9+, unlike str[pos] which returns a Fixnum byte in 1.8).
  #---------------------------------------------------------------------------
  module JSON
    def self.parse(str)
      Parser.new(str).parse
    end

    class Parser
      def initialize(str)
        @str = str.to_s
        @len = @str.length
        @pos = 0
      end

      def parse
        skip_ws
        v = parse_value
        skip_ws
        v
      end

      private

      def cur
        @pos < @len ? @str[@pos, 1] : nil
      end

      def skip_ws
        while @pos < @len
          c = @str[@pos, 1]
          break if c != " " && c != "\t" && c != "\n" && c != "\r"
          @pos += 1
        end
      end

      def parse_value
        c = cur
        case c
        when "{" then parse_object
        when "[" then parse_array
        when '"' then parse_string
        when "t" then parse_literal("true", true)
        when "f" then parse_literal("false", false)
        when "n" then parse_literal("null", nil)
        else          parse_number
        end
      end

      def parse_literal(lit, val)
        if @str[@pos, lit.length] == lit
          @pos += lit.length
          return val
        end
        raise "MakerStudio::JSON: expected '#{lit}' at #{@pos}"
      end

      def parse_object
        obj = {}
        @pos += 1 # consume {
        skip_ws
        if cur == "}"
          @pos += 1
          return obj
        end
        loop do
          skip_ws
          key = parse_string
          skip_ws
          raise "MakerStudio::JSON: expected ':' at #{@pos}" if cur != ":"
          @pos += 1
          skip_ws
          obj[key] = parse_value
          skip_ws
          c = cur
          if c == ","
            @pos += 1
            next
          elsif c == "}"
            @pos += 1
            break
          else
            raise "MakerStudio::JSON: expected ',' or '}' at #{@pos}"
          end
        end
        obj
      end

      def parse_array
        arr = []
        @pos += 1 # consume [
        skip_ws
        if cur == "]"
          @pos += 1
          return arr
        end
        loop do
          skip_ws
          arr.push(parse_value)
          skip_ws
          c = cur
          if c == ","
            @pos += 1
            next
          elsif c == "]"
            @pos += 1
            break
          else
            raise "MakerStudio::JSON: expected ',' or ']' at #{@pos}"
          end
        end
        arr
      end

      def parse_string
        raise "MakerStudio::JSON: expected string at #{@pos}" if cur != '"'
        @pos += 1
        result = ""
        while @pos < @len
          c = @str[@pos, 1]
          @pos += 1
          if c == '"'
            return result
          elsif c == "\\"
            e = @str[@pos, 1]
            @pos += 1
            case e
            when '"'  then result << '"'
            when "\\" then result << "\\"
            when "/"  then result << "/"
            when "n"  then result << "\n"
            when "t"  then result << "\t"
            when "r"  then result << "\r"
            when "b"  then result << "\b"
            when "f"  then result << "\f"
            when "u"
              hex = @str[@pos, 4]
              @pos += 4
              begin
                result << [hex.to_i(16)].pack("U")
              rescue
                result << "?"
              end
            else
              result << e.to_s
            end
          else
            result << c
          end
        end
        raise "MakerStudio::JSON: unterminated string"
      end

      def parse_number
        start = @pos
        while @pos < @len
          c = @str[@pos, 1]
          break if !(c =~ /[-+0-9.eE]/)
          @pos += 1
        end
        num = @str[start, @pos - start]
        raise "MakerStudio::JSON: invalid number at #{start}" if num == ""
        (num =~ /[.eE]/) ? num.to_f : num.to_i
      end
    end
  end

  #---------------------------------------------------------------------------
  # Extended layer data store
  #---------------------------------------------------------------------------
  module DataStore
    module_function

    # Resolve the RPG::Map from a Game_Map (has @map) or an RPG::Map directly.
    # Avoids instance_variable_defined? (absent on Ruby 1.8.1).
    def resolve_rpg_map(obj)
      return nil unless obj
      rpg = obj.instance_variable_get(:@map)
      return rpg if rpg
      return obj if !obj.instance_variable_get(:@extended_layers).nil? ||
                    !obj.instance_variable_get(:@tileset_id).nil?
      nil
    end

    # Read @extended_layers straight from the map file on disk.
    #
    # Needed because v17.1 Marshals the ENTIRE $MapFactory into the save file
    # (156_PScreen_Save.rb) and restores it wholesale (155_PScreen_Load.rb) — so
    # a Continue-d game carries the RPG::Map exactly as it was when the player
    # saved, and Game_Map#setup (where the plugin hooks the load) never runs for
    # that map. Any map painted AFTER that save then shows nothing at all.
    # The editor writes to the .rxdata, so disk is the authority.
    def disk_extended_layers(map_id)
      fresh = (load_data(sprintf("Data/Map%03d.rxdata", map_id)) rescue nil)
      fresh ? fresh.instance_variable_get(:@extended_layers) : nil
    end

    # Load + parse the embedded @extended_layers JSON. Prefers the in-memory
    # RPG::Map (no I/O on the normal path) and falls back to disk when it has no
    # Maker Studio data — see disk_extended_layers for why that happens.
    def load_extended_data(map_id, game_map = nil)
      rpg_map = resolve_rpg_map(game_map)
      embedded = rpg_map ? rpg_map.instance_variable_get(:@extended_layers) : nil
      embedded = disk_extended_layers(map_id) if embedded.nil? || embedded.empty?
      return nil unless embedded && !embedded.empty?
      begin
        return MakerStudio::JSON.parse(embedded)
      rescue => e
        echoln("MakerStudio ERROR: failed to parse extended data for map #{map_id}: #{e.message}")
        return nil
      end
    end

    def create_default_extended_data(map_id, map_width, map_height)
      layers = []
      DEFAULT_EXT_LAYERS.times do |i|
        layer_index = NATIVE_LAYERS + i
        layers.push({
          "id"      => layer_index,
          "name"    => "Extended #{layer_index + 1}",
          "visible" => true,
          "opacity" => EFFECT_RANGES[:opacity][:default],
          "tiles"   => {}
        })
      end
      {
        "map_id"     => map_id,
        "map_width"  => map_width,
        "map_height" => map_height,
        "layers"     => layers
      }
    end

    def get_extended_data(map_id, map_width = nil, map_height = nil, game_map = nil)
      data = load_extended_data(map_id, game_map)
      if data.nil?
        map_width  ||= (game_map && game_map.width)  || ($game_map && $game_map.width)  || 20
        map_height ||= (game_map && game_map.height) || ($game_map && $game_map.height) || 15
        data = create_default_extended_data(map_id, map_width, map_height)
      end
      data
    end

    # Expanded autotile lookup (from @expanded_autotiles JSON on tileset objects).
    #---------------------------------------------------------------------------
    # Expanded autotile config, parsed ONCE into { name => entry }.
    #
    # The raw JSON lives on the tileset objects and only changes when the tilesets
    # are reloaded, but passable? / bush? / deepBush? / terrain_tag ask for it on
    # every step of every character. Re-parsing every tileset's config on each of
    # those calls cost ~1.1 ms per lookup (vs 0.002 ms on a plain cell), so walking
    # on a Maker Studio autotile — grass, most visibly — dropped the frame rate.
    #---------------------------------------------------------------------------
    def expanded_autotile_index
      return @expanded_autotile_index if @expanded_autotile_index
      index = {}
      source_index = {}
      ($data_tilesets || []).each_with_index do |ts, tileset_id|
        next unless ts
        raw = ts.instance_variable_get(:@expanded_autotiles)
        next unless raw.is_a?(String) && !raw.empty?
        begin
          parsed = MakerStudio::JSON.parse(raw)
          next unless parsed.is_a?(Array)
          parsed.each do |e|
            next unless e.is_a?(Hash) && e["name"]
            # First tileset wins, matching the old first-match-scan behaviour.
            source = source_index[tileset_id] ||= {}
            source[e["name"]] = e if source && !source[e["name"]]
            index[e["name"]] = e unless index[e["name"]]
          end
        rescue
        end
      end
      @expanded_autotile_source_index = source_index
      @expanded_autotile_index = index
    end

    # Call whenever the tilesets are reloaded (editor hot-reload).
    def clear_expanded_autotile_index
      @expanded_autotile_index = nil
      @expanded_autotile_source_index = nil
    end

    def get_expanded_autotile(autotile_name, tileset_id = nil)
      return nil unless autotile_name && $data_tilesets
      return expanded_autotile_index[autotile_name] if tileset_id.nil?
      expanded_autotile_index
      (@expanded_autotile_source_index[tileset_id.to_i] || {})[autotile_name]
    end
  end
end


###############################################################################
# >>> 001_Core/002_TileEffects.rb
###############################################################################
#===============================================================================
# MakerStudio - Tile Effects
# Applies per-tile visual effects (opacity, rotation, saturation, hue, lighting)
# to sprites in the game renderer.
#===============================================================================
module MakerStudio
  module TileEffects
    # Cache for effect-modified bitmaps to avoid recreating them each frame
    @bitmap_cache = {}
    # Shared zero Tone to avoid Tone.new per sprite per frame
    ZERO_TONE = Tone.new(0, 0, 0, 0)

    module_function

    #---------------------------------------------------------------------------
    # Apply visual effects to a TileSprite based on extended layer tile data
    # tile_data is a hash: { "tile_id", "opacity", "rotation", "saturation", "hue", "lighting" }
    #---------------------------------------------------------------------------
    def apply_to_sprite(sprite, tile_data, tileset_bitmap = nil, autotile_bitmaps = nil)
      return unless tile_data && sprite && !sprite.disposed?
      # Opacity
      sprite.opacity = (tile_data["opacity"] || EFFECT_RANGES[:opacity][:default]).to_i
      # Rotation — negate angle to match editor's clockwise convention
      # (RGSS sprite.angle is clockwise, but we store CCW in the rotation value
      #  to keep the editor's Canvas 2D clockwise display correct)
      # Autotiles are POSITIONAL: the pattern a cell shows is chosen from its
      # neighbours, so rotating or mirroring one breaks the edge it was picked to
      # match. The editor refuses to transform them (render-tile-effects.ts) and
      # its UI won't even offer it, so honouring a stale transform here would
      # render the tile differently in-game than on the map the maker drew.
      is_autotile = autotile_tile?(tile_data)
      angle = is_autotile ? 0 : (tile_data["rotation"] || EFFECT_RANGES[:rotation][:default]).to_i
      sprite.angle = -angle
      # Lighting via Tone
      lighting = (tile_data["lighting"] || EFFECT_RANGES[:lighting][:default]).to_i
      if lighting != 0
        r = [lighting, 0].max
        g = [lighting, 0].max
        b = [lighting, 0].max
        gray = [-lighting, 0].max
        sprite.tone = Tone.new(r, g, b, gray)
      else
        sprite.tone = ZERO_TONE
      end
      # Hue and Saturation require bitmap modification
      hue = (tile_data["hue"] || EFFECT_RANGES[:hue][:default]).to_i
      saturation = (tile_data["saturation"] || EFFECT_RANGES[:saturation][:default]).to_i
      if hue != 0 || saturation != 100
        apply_bitmap_effects(sprite, tile_data, tileset_bitmap, autotile_bitmaps)
      end
      flip_h = !is_autotile && tile_data["flipH"]
      flip_v = !is_autotile && tile_data["flipV"]
      # Horizontal flip (uses RPG Maker's built-in mirror property)
      sprite.mirror = flip_h ? true : false
      # Vertical flip (achieved via negative zoom_y)
      if flip_v
        sprite.zoom_y = -sprite.zoom_y
      end
      # Set center origin when rotation or flipV is active to prevent displacement.
      # The update loop compensates by adding ox*|zoom_x|, oy*|zoom_y| to position.
      needs_center = angle != 0 || flip_v
      sprite.ox = needs_center ? TILE_WIDTH / 2 : 0
      sprite.oy = needs_center ? TILE_HEIGHT / 2 : 0
    end

    # An autotile cell: painted by name (tile_id is 0 on native layers) or an id
    # in the autotile range.
    def autotile_tile?(tile_data)
      return true if tile_data["autotile_name"]
      id = tile_data["tile_id"].to_i
      id > 0 && id < TILESET_START_ID
    end

    #---------------------------------------------------------------------------
    # Reset a sprite to default visual state (no effects)
    #---------------------------------------------------------------------------
    def reset_sprite(sprite)
      return unless sprite && !sprite.disposed?
      sprite.opacity = EFFECT_RANGES[:opacity][:default]
      sprite.angle   = EFFECT_RANGES[:rotation][:default]
      sprite.tone    = ZERO_TONE
    end

    #---------------------------------------------------------------------------
    # Apply bitmap-level effects (hue, saturation) using cached modified bitmaps
    #---------------------------------------------------------------------------
    def apply_bitmap_effects(sprite, tile_data, tileset_bitmap, autotile_bitmaps)
      tile_id = tile_data["tile_id"].to_i
      hue = (tile_data["hue"] || 0).to_i
      saturation = (tile_data["saturation"] || 100).to_i
      ts_id = tile_data["tileset_id"]
      at_name = tile_data["autotile_name"]
      cache_key = "#{tile_id}_ts#{ts_id}_at#{at_name}_h#{hue}_s#{saturation}"
      cached = @bitmap_cache[cache_key]
      if cached && !cached.disposed?
        sprite.bitmap = cached
        return
      end
      # Create a modified bitmap
      src_bitmap = get_source_bitmap(tile_id, tileset_bitmap, autotile_bitmaps, tile_data)
      return unless src_bitmap && !src_bitmap.disposed?
      modified = create_modified_bitmap(src_bitmap, tile_id, hue, saturation, tileset_bitmap)
      return unless modified
      # Cache it (limit cache size)
      @bitmap_cache.delete_if { |_k, v| v.disposed? }
      @bitmap_cache = {} if @bitmap_cache.size > 500
      @bitmap_cache[cache_key] = modified
      sprite.bitmap = modified
    end

    #---------------------------------------------------------------------------
    # Get the source bitmap for a tile ID
    # tileset_bitmaps is a TilesetBitmaps, autotile_bitmaps is an AutotileBitmaps
    # tile_data is the extended layer tile data hash (optional, for cross-tileset)
    #---------------------------------------------------------------------------
    def get_source_bitmap(tile_id, tileset_bitmaps, autotile_bitmaps, tile_data = nil)
      # Extra autotile by name
      if tile_data && tile_data["autotile_name"]
        bmp = MakerStudio.get_extra_autotile(tile_data["autotile_name"])
        return (bmp && !bmp.disposed?) ? bmp : nil
      end
      # Cross-tileset reference
      if tile_data && tile_data["tileset_id"]
        ts = $data_tilesets[tile_data["tileset_id"].to_i]
        return nil unless ts
        bmp = MakerStudio.get_extra_tileset(ts.tileset_name)
        return (bmp && !bmp.disposed?) ? bmp : nil
      end
      # Default behavior (1.8-safe: no &./dig)
      if tile_id >= TILESET_START_ID
        filename = $game_map ? $game_map.tileset_name : nil
        return nil unless filename
        bmp = tileset_bitmaps[filename]
        return (bmp && !bmp.disposed?) ? bmp : nil
      elsif tile_id > 0
        autotile_index = (tile_id / TILES_PER_AUTOTILE) - 1
        names = $game_map ? $game_map.autotile_names : nil
        filename = names ? names[autotile_index] : nil
        return nil unless filename
        bmp = autotile_bitmaps[filename]
        return (bmp && !bmp.disposed?) ? bmp : nil
      end
      return nil
    end

    #---------------------------------------------------------------------------
    # Create a bitmap with hue/saturation modifications
    #---------------------------------------------------------------------------
    def create_modified_bitmap(src_bitmap, tile_id, hue, saturation, tileset_bitmap)
      # Extract the tile region
      bmp = Bitmap.new(TILE_WIDTH, TILE_HEIGHT)
      if tile_id >= TILESET_START_ID
        # Regular tile from tileset
        ts_id = tile_id - TILESET_START_ID
        columns = src_bitmap.instance_variable_get(:@ms_packed_columns) || [src_bitmap.width / TILE_WIDTH, 1].max
        columns = TILESET_TILES_PER_ROW if src_bitmap.instance_variable_get(:@ms_folded_tileset)
        src_x = (ts_id % columns) * TILE_WIDTH
        src_y = (ts_id / columns) * TILE_HEIGHT
        bmp.blt(0, 0, src_bitmap, Rect.new(src_x, src_y, TILE_WIDTH, TILE_HEIGHT))
      else
        # Autotile - blit current src_rect
        return nil # Autotile bitmap effects are complex, skip for now
      end
      # Lighting stays Tone-based in this variant, so bake hue/sat only.
      apply_css_color_filters(bmp, hue, saturation, 0)
      return bmp
    rescue => e
      echoln("MakerStudio ERROR: bitmap effect error: #{e.message}")
      bmp.dispose if bmp
      return nil
    end

    #---------------------------------------------------------------------------
    # Replicate the editor's CSS filter chain on a bitmap, in CSS order:
    #   hue-rotate(deg) -> saturate(pct/100) -> brightness(1 + lighting/255)
    # Uses the W3C feColorMatrix matrices (Rec.709 luma) so in-game matches the
    # editor canvas exactly. Bitmap#hue_change is a true HSV rotation and reads
    # far more saturated than CSS hue-rotate's linear approximation — never use
    # it here. Same math as this integration's OverlayRenderer copy. 1.8-safe.
    #---------------------------------------------------------------------------
    ABSOLUTE_SATURATION_OFFSET = 201

    def absolute_saturation?(value)
      value >= ABSOLUTE_SATURATION_OFFSET && value <= ABSOLUTE_SATURATION_OFFSET + 100
    end

    def apply_absolute_saturation(bmp, value, rect = nil)
      target = value - ABSOLUTE_SATURATION_OFFSET
      xs = rect ? (rect.x...(rect.x + rect.width)) : (0...bmp.width)
      ys = rect ? (rect.y...(rect.y + rect.height)) : (0...bmp.height)
      original = measure_saturation(bmp, xs, ys)
      return if target == original && target > 0 && target < 100

      ys.each do |y|
        xs.each do |x|
          color = bmp.get_pixel(x, y)
          next if color.alpha == 0
          rgb = [color.red, color.green, color.blue]
          low = rgb.min
          high = rgb.max
          chroma = high - low
          next if chroma == 0
          lightness = (low + high) / 2.0
          limit = [low + high, 510 - low - high].min
          adjusted = if target == 0
                       0
                     elsif target == 100
                       limit
                     elsif target < original
                       chroma * target / original.to_f
                     else
                       chroma + (limit - chroma) * (target - original) / (100 - original).to_f
                     end
          scale = adjusted / chroma.to_f
          channels = rgb.map { |channel| (lightness + (channel - lightness) * scale).round }
          bmp.set_pixel(x, y, Color.new(channels[0], channels[1], channels[2], color.alpha))
        end
      end
    end

    def measure_saturation(bmp, xs, ys)
      total = 0.0
      opacity = 0.0
      ys.each do |y|
        xs.each do |x|
          color = bmp.get_pixel(x, y)
          next if color.alpha == 0
          rgb = [color.red, color.green, color.blue]
          low = rgb.min
          high = rgb.max
          limit = [low + high, 510 - low - high].min
          total += color.alpha * (high - low) / limit.to_f if limit > 0
          opacity += color.alpha
        end
      end
      return 0 if total == 0
      return 100 if total == opacity
      [[(100 * total / opacity).round, 1].max, 99].min
    end

    def apply_css_color_filters(bmp, hue_deg, sat_pct, lighting)
      if absolute_saturation?(sat_pct)
        apply_absolute_saturation(bmp, sat_pct)
        sat_pct = 100
      end
      w = bmp.width
      h = bmp.height
      do_hue = (hue_deg % 360) != 0
      do_sat = sat_pct != 100
      do_bri = lighting != 0
      if do_hue
        a = hue_deg * Math::PI / 180.0
        c = Math.cos(a)
        s = Math.sin(a)
        hrr = 0.213 + c * 0.787 - s * 0.213; hrg = 0.715 - c * 0.715 - s * 0.715; hrb = 0.072 - c * 0.072 + s * 0.928
        hgr = 0.213 - c * 0.213 + s * 0.143; hgg = 0.715 + c * 0.285 + s * 0.140; hgb = 0.072 - c * 0.072 - s * 0.283
        hbr = 0.213 - c * 0.213 - s * 0.787; hbg = 0.715 - c * 0.715 + s * 0.715; hbb = 0.072 + c * 0.928 + s * 0.072
      end
      if do_sat
        sv = sat_pct / 100.0
        srr = 0.213 + 0.787 * sv; srg = 0.715 - 0.715 * sv; srb = 0.072 - 0.072 * sv
        sgr = 0.213 - 0.213 * sv; sgg = 0.715 + 0.285 * sv; sgb = 0.072 - 0.072 * sv
        sbr = 0.213 - 0.213 * sv; sbg = 0.715 - 0.715 * sv; sbb = 0.072 + 0.928 * sv
      end
      bri = do_bri ? (1.0 + lighting / 255.0) : 1.0
      # Chromium renders each filter function to an intermediate surface that
      # clamps to [0,255] BETWEEN stages; without these clamps chained
      # hue+saturate reads visibly brighter in-game (verified vs headless
      # Chromium: unclamped drifts up to 42/channel, clamped matches within 1).
      (0...h).each do |y|
        (0...w).each do |x|
          col = bmp.get_pixel(x, y)
          next if col.alpha == 0
          r = col.red.to_f; g = col.green.to_f; b = col.blue.to_f
          if do_hue
            nr = r * hrr + g * hrg + b * hrb
            ng = r * hgr + g * hgg + b * hgb
            nb = r * hbr + g * hbg + b * hbb
            r = nr < 0 ? 0.0 : (nr > 255 ? 255.0 : nr)
            g = ng < 0 ? 0.0 : (ng > 255 ? 255.0 : ng)
            b = nb < 0 ? 0.0 : (nb > 255 ? 255.0 : nb)
          end
          if do_sat
            nr = r * srr + g * srg + b * srb
            ng = r * sgr + g * sgg + b * sgb
            nb = r * sbr + g * sbg + b * sbb
            r = nr < 0 ? 0.0 : (nr > 255 ? 255.0 : nr)
            g = ng < 0 ? 0.0 : (ng > 255 ? 255.0 : ng)
            b = nb < 0 ? 0.0 : (nb > 255 ? 255.0 : nb)
          end
          if do_bri
            r *= bri; g *= bri; b *= bri
          end
          r = 0 if r < 0; r = 255 if r > 255
          g = 0 if g < 0; g = 255 if g > 255
          b = 0 if b < 0; b = 255 if b > 255
          bmp.set_pixel(x, y, Color.new(r.round, g.round, b.round, col.alpha))
        end
      end
    end

    #---------------------------------------------------------------------------
    # Clear the bitmap cache
    #---------------------------------------------------------------------------
    def clear_cache
      @bitmap_cache.each_value { |bmp| bmp.dispose rescue nil }
      @bitmap_cache.clear
    end
  end
end


###############################################################################
# >>> 002_Integration/001_Hooks.rb
###############################################################################
#===============================================================================
# MakerStudio - Hooks & Menu Integration (Essentials v17.1)
#
# v17.1 differences from the v21.1 build handled here:
#   * No MenuHandlers-driven debug menu — the F9 menu (pbDebugMenu) builds a
#     CommandMenuList inline and dispatches via pbDebugMenuActions, so we can't
#     inject a command into it. Instead pbDebugMenu is aliased to offer a
#     top-level chooser whose DEFAULT is the normal debug menu (so just pressing
#     C behaves as before), with "Maker Studio..." as the second entry.
#   * No :on_new_game / :on_game_map_setup triggers — Game_Map#setup is aliased to
#     load extended layers (covers new game, transfer and connected-map loads).
#   * No Game.load_map — Continue/transfer reload .rxdata via Game_Map#setup, and
#     the overlay rebuilds in Events.onSpritesetCreate, so no save hook is needed.
#   * pbMessage / pbShowCommands exist only as Kernel singleton methods on
#     v17.1 (def Kernel.pbMessage), so every call here must be Kernel-qualified.
#===============================================================================

#---------------------------------------------------------------------------
# Locate the installed (or portable) Maker Studio editor (identical to v21.1).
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
    portable = File.expand_path(EDITOR_EXE_PATH)
    return portable if File.exist?(portable)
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
# Launch Maker Studio with the current project path (identical to v21.1).
#---------------------------------------------------------------------------
def pbOpenMakerStudio
  root_path = File.expand_path(Dir.pwd)
  editor = MakerStudio.find_editor_executable
  unless editor
    Kernel.pbMessage(_INTL("Maker Studio is not installed.\nDownload it from:\n{1}", MakerStudio::DOWNLOAD_URL))
    return
  end
  case MakerStudio.host_os
  when :windows
    system("start \"\" \"#{editor.gsub("/", "\\")}\" \"#{root_path.gsub("/", "\\")}\"")
  when :macos
    if editor =~ /\.app\z/   # 1.8-safe (no String#end_with?)
      system("open", "-a", editor, "--args", root_path)
    else
      system(editor, root_path)
    end
  else
    system(editor, root_path)
  end
end

#---------------------------------------------------------------------------
# Refresh in-memory map data so editor changes show without restarting.
#---------------------------------------------------------------------------
def pbRefreshLiveMapData(map_id)
  return unless $game_map && $game_map.map_id == map_id
  fresh_tilesets = (load_data("Data/Tilesets.rxdata") rescue nil)
  $data_tilesets = fresh_tilesets if fresh_tilesets
  fresh_map = (load_data(sprintf("Data/Map%03d.rxdata", map_id)) rescue nil)
  if fresh_map
    ts = $data_tilesets[fresh_map.tileset_id]
    $game_map.instance_variable_set(:@map, fresh_map)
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
    # Rebuild events from the fresh map so new/edited/deleted events
    # appear without a full game restart.
    if fresh_map.events
      new_events = {}
      fresh_map.events.each do |key, rpg_event|
        new_events[key] = Game_Event.new(map_id, rpg_event, $game_map)
      end
      $game_map.instance_variable_set(:@events, new_events)
    end
  end
  MakerStudio.load_extended_layers_for_map(map_id, $game_map)
  MakerStudio.refresh_fog_graphics if MakerStudio.respond_to?(:refresh_fog_graphics)
  # Re-apply per-map panorama / battleback + native-fog suppression after reload.
  if MakerStudio.respond_to?(:apply_map_background_overrides)
    MakerStudio.apply_map_background_overrides($game_map, map_id)
  end
  ov = MakerStudio.current_overlay
  ov.rebuild if ov && !ov.disposed?
  # Rebuild spriteset so character sprites match the refreshed events
  if $scene.respond_to?(:disposeSpritesets) && $scene.respond_to?(:createSpritesets)
    $scene.disposeSpritesets
    $scene.createSpritesets
  end
  # Re-point the native CustomTilemap at the (freshly blanked) map data.
  sp = MakerStudio.instance_variable_get(:@current_spriteset)
  if sp
    tm = (sp.instance_variable_get(:@tilemap) rescue nil)
    begin
      if tm
        tm.tileset = pbGetTileset($game_map.tileset_name)
        tm.priorities = $game_map.priorities
        tm.map_data = $game_map.data
      end
    rescue
    end
  end
end

#---------------------------------------------------------------------------
# Hot-reload current map data (debug helper).
#---------------------------------------------------------------------------
def pbReloadCurrentMapData
  return unless $game_map
  map_id = $game_map.map_id
  MakerStudio.clear_all_caches
  pbRefreshLiveMapData(map_id)
  Kernel.pbMessage(_INTL("Map data reloaded"))
end

#---------------------------------------------------------------------------
# Small Maker Studio debug submenu.
#---------------------------------------------------------------------------
module MakerStudio
  def self.pbMakerStudioMenu
    loop do
      cmds = [_INTL("Open Maker Studio"), _INTL("Reload Map Data"),
              _INTL("Live Reload: {1}", MakerStudio.live_reload_state_text), _INTL("Cancel")]
      c = Kernel.pbShowCommands(nil, cmds, -1)
      case c
      when 0 then pbOpenMakerStudio
      when 1 then pbReloadCurrentMapData
      when 2
        on = MakerStudio.live_reload_toggle
        pbMessage(on ? _INTL("Live reload ON.") : _INTL("Live reload OFF."))
      else        break
      end
    end
  end
end

#---------------------------------------------------------------------------
# Debug menu: alias pbDebugMenu to offer Maker Studio (default = normal menu).
#---------------------------------------------------------------------------
if !defined?($__mkst_pbdebug_aliased) || !$__mkst_pbdebug_aliased
  $__mkst_pbdebug_aliased = true
  alias __mkst__pbDebugMenu pbDebugMenu
  def pbDebugMenu(showall = true)
    if MakerStudio::ENABLED
      c = Kernel.pbShowCommands(nil, [_INTL("Debug Menu"), _INTL("Maker Studio...")], -1, 0)
      if c == 1
        MakerStudio.pbMakerStudioMenu
        return
      end
    end
    __mkst__pbDebugMenu(showall)
  end
end

#---------------------------------------------------------------------------
# Lifecycle: load extended layers whenever a Game_Map is set up (new game,
# transfer, connected-map load). Replaces v21.1's :on_new_game/:on_game_map_setup.
#---------------------------------------------------------------------------
class Game_Map
  unless method_defined?(:__mkst__setup)
    alias_method :__mkst__setup, :setup
    def setup(map_id)
      __mkst__setup(map_id)
      @ms_session = ($ms_session ||= Object.new)
      # Parse the map's extended-layer JSON only if not already cached. setup runs
      # on every transfer AND for each connected map each time it (re)enters the
      # factory; re-parsing the (large) JSON through the Ruby-1.8 char parser every
      # time froze map/connection transitions. Cache is keyed by map_id and the
      # "Reload Map Data" debug command flushes it, so live edits still refresh.
      if MakerStudio::ENABLED && !MakerStudio.get_extended_data_for(map_id)
        MakerStudio.load_extended_layers_for_map(map_id, self)
      end
    end
  end
end

#---------------------------------------------------------------------------
# Continue with a matching magic_number takes the setMapChanged branch in
# PScreen_Load, which does NOT call Game_Map#setup — the whole $MapFactory
# (Game_Map objects with their already-instantiated Game_Events) is restored
# straight from the save. Events added or edited in the editor since that save
# therefore never appeared until a manual hot-reload. Re-reading the map's
# .rxdata here is the same refresh the "Reload Map Data" debug command runs.
#
# setMapChanged also runs on every transfer and connection crossing. Refreshing
# there re-created every Game_Event (NPCs back to their start, temporary erases
# undone), so only a map that did not come from disk this session refreshes:
# Game_Map#setup tags it with $ms_session, and a save round-trip turns that tag
# into a different object.
#
# The class is PokemonMapFactory — the SCRIPT is named MapFactory, the class is
# not. `class MapFactory` would silently define a brand-new empty class and the
# alias would NameError at load. Guarded so a base without it just skips.
#---------------------------------------------------------------------------
if defined?(PokemonMapFactory) && PokemonMapFactory.method_defined?(:setMapChanged)
  class PokemonMapFactory
    unless method_defined?(:__mkst__setMapChanged)
      alias_method :__mkst__setMapChanged, :setMapChanged
      def setMapChanged(prev_map)
        __mkst__setMapChanged(prev_map)
        return unless $MapFactory.equal?(self)
        return unless MakerStudio::ENABLED
        return unless $game_map && defined?(pbRefreshLiveMapData)
        session = ($ms_session ||= Object.new)
        return if $game_map.instance_variable_get(:@ms_session).equal?(session)
        pbRefreshLiveMapData($game_map.map_id)
        $game_map.instance_variable_set(:@ms_session, session)
      end
    end
  end
end

#---------------------------------------------------------------------------
# NOTE: do NOT clear the extended-data cache on Events.onMapChange. Each map's
# data is (re)loaded by the Game_Map#setup alias and keyed by map_id, and
# connected maps are set up before onMapChange fires — clearing here wiped the
# data collision needs on connected maps. Stale entries are harmless (overwritten
# on the next setup of that map); the explicit Reload command flushes everything.
#---------------------------------------------------------------------------


###############################################################################
# >>> 002_Integration/002_OverlayRenderer.rb
###############################################################################
#===============================================================================
# MakerStudio - Overlay Renderer (Essentials v17.1)
#
# v17.1 renders the map through TilemapLoader, which wraps either the classic
# Ruby CustomTilemap (Tilemap_XP) or the hardware SynchronizedTilemap depending
# on $PokemonSystem.tilemap. Both composite the three native layers into shared
# surfaces — there are NO per-tile sprites to manipulate (unlike v21.1's
# TilemapRenderer, which the original integration patches directly).
#
# So this build draws everything Maker Studio adds — extended layers, per-tile
# effects, native-layer "extra" tiles, and shadows — as an INDEPENDENT set of
# Sprites attached to the map's viewport (Spriteset_Map @@viewport1). They are
# positioned every frame from $game_map.display_x/y using the exact same screen
# math v17.1 uses for events/player, so overlay tiles stay glued to the map and
# to characters in every tilemap view mode.
#
# Injection points (all old-style Events — v17.1 has no v19+ EventHandlers):
#   Events.onSpritesetCreate  -> build the overlay in the new viewport
#   Spriteset_Map#update      -> (aliased) drive per-frame overlay update
#   Spriteset_Map#dispose     -> (aliased) tear the overlay down
#
# Tile bitmaps are composed with the engine's TileDrawingHelper (handles RMXP
# autotile assembly + animation), so AutotileExpander/AutotileBitmaps are not
# needed.
#===============================================================================

# v17.1's Game_Map exposes tileset_name but NOT tileset_id (only the RPG::Map it
# wraps does). The renderer/shadow code needs the id to look up tilesets, so add
# a reader that delegates to the wrapped RPG::Map. Modern engines already define
# tileset_id, so only add it when missing.
class Game_Map
  unless method_defined?(:tileset_id)
    def tileset_id
      @map ? @map.tileset_id : 0
    end
  end
end

module MakerStudio
  # ---- module-level caches -------------------------------------------------
  @extended_data_cache  = {}   # map_id => parsed extended data hash
  @tdh_cache            = {}   # tileset_id => TileDrawingHelper (map/cross tilesets)
  @extra_autotile_tdh   = {}   # autotile name => TileDrawingHelper (autotiles=[bmp])
  @tile_strip_cache     = {}   # signature => [strip_bitmap, frame_count]
  @shadow_bitmap_cache  = {}   # key => [bitmap, frame_count, frame_w]
  @tinted_tile_cache    = {}   # sig => 32x32 tinted Bitmap
  @blanked_cells        = {}   # map_id => { "x,y,layer" => original_tile_id }
  # Plain native tiles blanked because they sat ABOVE a native-extra autotile
  # at the same cell (see blank_covered_plain_tiles). Kept separate from
  # @blanked_cells so collision can yield the native tiles redrawn as overlays.
  @covered_plain_cells  = {}   # map_id => { "x,y,layer" => original_tile_id }

  module_function

  # Frames per autotile animation step — same constant the native CustomTilemap
  # uses, so overlay autotiles/shadows stay in lockstep with the map's autotiles.
  # NOTE: v17.1 defines it as CustomTilemap::Animated_Autotiles_Frames (= 15),
  # NOT a top-level constant — referencing the bare name fell back to 5, making
  # autotiles ~3x too fast.
  def anim_step
    if defined?(CustomTilemap) && defined?(CustomTilemap::Animated_Autotiles_Frames)
      CustomTilemap::Animated_Autotiles_Frames
    elsif defined?(Animated_Autotiles_Frames)
      Animated_Autotiles_Frames
    else
      15
    end
  end

  #---------------------------------------------------------------------------
  # Extended data load / lookup (reuses DataStore — engine-agnostic JSON)
  #---------------------------------------------------------------------------
  #---------------------------------------------------------------------------
  # v17.1 Marshals the whole $MapFactory into Game.rxdata (156_PScreen_Save.rb)
  # and restores it wholesale (155_PScreen_Load.rb), so a Continue-d game holds
  # the RPG::Map exactly as it was when the player saved — Game_Map#setup, where
  # this plugin hooks the load, never runs for it. DataStore re-reads the
  # extended-layer JSON from disk, but NATIVE-layer Maker Studio tiles resolve
  # their tile id from the map's Table (rpg.data, see collect_native_extra_cells:
  # `next if base_tid <= 0`), so a Table predating the editing draws *nothing*
  # for them. Re-point the map at the on-disk tile data in that case.
  # Only @data is swapped — events keep their runtime state.
  #---------------------------------------------------------------------------
  def resync_saved_map(map_id, map)
    return false unless map
    rpg = map.instance_variable_get(:@map)
    return false unless rpg
    # Present => this map came through Game_Map#setup, so it is already current.
    raw = rpg.instance_variable_get(:@extended_layers)
    return false unless raw.nil? || raw.empty?
    fresh = (load_data(sprintf("Data/Map%03d.rxdata", map_id)) rescue nil)
    return false unless fresh
    fresh_raw = fresh.instance_variable_get(:@extended_layers)
    return false if fresh_raw.nil? || fresh_raw.empty?
    # Swap the tile data only when the map was NOT resized since the save — a
    # different Table size would desync the player/camera coordinates.
    if fresh.instance_variable_get(:@width)  == rpg.instance_variable_get(:@width) &&
       fresh.instance_variable_get(:@height) == rpg.instance_variable_get(:@height)
      rpg.instance_variable_set(:@data, fresh.instance_variable_get(:@data))
      # Blanking records point at the OLD Table's ids — drop them.
      rpg.instance_variable_set(:@ms_blanked, nil)
      @blanked_cells.delete(map_id)       if @blanked_cells
      @covered_plain_cells.delete(map_id) if @covered_plain_cells
    end
    rpg.instance_variable_set(:@extended_layers, fresh_raw)
    true
  end

  def load_extended_layers_for_map(map_id, map)
    resync_saved_map(map_id, map)
    @extended_data_cache[map_id] = DataStore.get_extended_data(map_id, map.width, map.height, map)
  end

  def get_extended_data_for(map_id)
    @extended_data_cache[map_id]
  end

  def current_extended_data
    return nil unless $game_map
    @extended_data_cache[$game_map.map_id]
  end

  def clear_extended_layers
    @extended_data_cache = {}
    @blanked_cells = {}
    @covered_plain_cells = {}
  end

  # The Overlay bound to the active Spriteset_Map (set on creation). Lets the
  # "Reload Map Data" debug command force a rebuild without hunting the scene.
  def set_current_overlay(ov)
    @current_overlay = ov
  end

  def current_overlay
    @current_overlay
  end

  # Full flush — dispose cached bitmaps. Called on editor-driven reloads.
  def clear_all_caches
    # The tilesets may have been re-saved by the editor — drop the parsed
    # expanded-autotile config so the next lookup re-reads them.
    DataStore.clear_expanded_autotile_index if DataStore.respond_to?(:clear_expanded_autotile_index)
    @shadow_bitmap_cache.each_value do |v|
      bmp = v.is_a?(Array) ? v[0] : v
      bmp.dispose if bmp && !bmp.disposed?
    end
    @tile_strip_cache.each_value do |v|
      bmp = v.is_a?(Array) ? v[0] : v
      bmp.dispose if bmp && !bmp.disposed?
    end
    @tinted_tile_cache.each_value { |bmp| bmp.dispose if bmp && !bmp.disposed? }
    @shadow_bitmap_cache = {}
    @tile_strip_cache    = {}
    @tinted_tile_cache   = {}
    @tdh_cache           = {}
    @extra_autotile_tdh  = {}
    MakerStudio::TileEffects.clear_cache if defined?(MakerStudio::TileEffects)
    dispose_all_fog_sprites if respond_to?(:dispose_all_fog_sprites)
    clear_extended_layers
  end

  #---------------------------------------------------------------------------
  # TileDrawingHelper accessors (cached). One per tileset id; a dedicated one
  # per extra-autotile name (its single autotile bitmap parked at slot index 0).
  #---------------------------------------------------------------------------
  def tdh_for_tileset(ts_id)
    h = @tdh_cache[ts_id]
    return h if h
    ts = $data_tilesets[ts_id]
    return nil unless ts
    begin
      h = TileDrawingHelper.fromTileset(ts)
    rescue => e
      echoln("MakerStudio ERROR: TileDrawingHelper for tileset #{ts_id}: #{e.message}")
      return nil
    end
    @tdh_cache[ts_id] = h
    h
  end

  def tdh_for_extra_autotile(name)
    h = @extra_autotile_tdh[name]
    return h if h && h.autotiles[0] && !h.autotiles[0].disposed?
    begin
      bmp = pbGetAutotile(name)   # AnimatedBitmap#deanimate -> Bitmap (full strip)
    rescue => e
      echoln("MakerStudio ERROR: load extra autotile '#{name}': #{e.message}")
      return nil
    end
    return nil unless bmp && !bmp.disposed?
    # @tileset nil (extra autotiles never use the regular-tile path); autotiles[0] = bmp
    h = TileDrawingHelper.new(nil, [bmp])
    @extra_autotile_tdh[name] = h
    h
  end

  # Frame count of an autotile bitmap: mini (32px tall) = width/32 frames;
  # standard RMXP (3-tile-wide block) = width/96 frames.
  def autotile_frames(bmp)
    return 1 unless bmp && !bmp.disposed?
    if bmp.height <= MakerStudio::TILE_HEIGHT
      return [bmp.width / MakerStudio::TILE_WIDTH, 1].max
    end
    [bmp.width / (3 * MakerStudio::TILE_WIDTH), 1].max
  end

  #---------------------------------------------------------------------------
  # Compose a tile (extended OR native-extra) into a horizontal frame strip
  # bitmap (32*frames wide x 32 tall) and bake hue/saturation into it.
  # Returns [strip_bitmap, frame_count] or nil. Cached by content signature.
  # `base_tile_id` is the tile id stored in the layer/Table (may be 0 for an
  # extra autotile painted via autotile_name).
  #---------------------------------------------------------------------------
  def compose_tile_strip(base_tile_id, tile_data, map)
    tw = MakerStudio::TILE_WIDTH
    th = MakerStudio::TILE_HEIGHT
    hue = (tile_data["hue"] || 0).to_i
    sat = (tile_data["saturation"] || 100).to_i
    lighting = (tile_data["lighting"] || 0).to_i
    # flipV is baked into the strip (see below): RGSS1's Game.exe does not render
    # a negative zoom_y, so it must be part of the bitmap, hence part of the sig.
    flip_v = tile_data["flipV"] ? 1 : 0
    sig = "#{base_tile_id}|#{tile_data['autotile_name']}|#{tile_data['tileset_id']}|" \
          "#{tile_data['autotile_pattern']}|m#{map.tileset_id}|h#{hue}|s#{sat}|L#{lighting}|v#{flip_v}"
    cached = @tile_strip_cache[sig]
    return cached if cached && cached[0] && !cached[0].disposed?

    helper = nil
    blit = nil          # proc { |strip, frame| ... }
    frames = 1

    if tile_data["autotile_name"]
      helper = tdh_for_extra_autotile(tile_data["autotile_name"])
      return nil unless helper
      frames = autotile_frames(helper.autotiles[0])
      pattern = (tile_data["autotile_pattern"] || 0).to_i
      id = 48 + (pattern % 48)
      blit = proc { |strip, f| helper.bltAutotile(strip, f * tw, 0, id, f) }
    elsif tile_data["tileset_id"]
      ts_id = tile_data["tileset_id"].to_i
      helper = tdh_for_tileset(ts_id)
      return nil unless helper
      if base_tile_id >= MakerStudio::TILESET_START_ID
        frames = 1
        blit = proc { |strip, _f| helper.bltRegularTile(strip, 0, 0, base_tile_id) }
      elsif base_tile_id > 0
        slot = base_tile_id / MakerStudio::TILES_PER_AUTOTILE
        frames = autotile_frames(helper.autotiles[slot - 1])
        blit = proc { |strip, f| helper.bltAutotile(strip, f * tw, 0, base_tile_id, f) }
      else
        return nil
      end
    else
      helper = tdh_for_tileset(map.tileset_id)
      return nil unless helper
      if base_tile_id >= MakerStudio::TILESET_START_ID
        frames = 1
        blit = proc { |strip, _f| helper.bltRegularTile(strip, 0, 0, base_tile_id) }
      elsif base_tile_id > 0
        slot = base_tile_id / MakerStudio::TILES_PER_AUTOTILE
        frames = autotile_frames(helper.autotiles[slot - 1])
        blit = proc { |strip, f| helper.bltAutotile(strip, f * tw, 0, base_tile_id, f) }
      else
        return nil
      end
    end

    frames = 1 if frames < 1
    strip = Bitmap.new(tw * frames, th)
    frames.times { |f| blit.call(strip, f) }
    # Bake hue/saturation/lighting to MATCH the editor, which uses CSS canvas
    # filters: hue-rotate(deg), saturate(%), brightness(1 + lighting/255). RGSS
    # hue_change / Rec.601 desaturation / additive tone do NOT match those, so
    # we replicate the exact CSS color matrices per pixel here.
    if MakerStudio::TileEffects.absolute_saturation?(sat)
      frames.times do |f|
        MakerStudio::TileEffects.apply_absolute_saturation(strip, sat, Rect.new(f * tw, 0, tw, th))
      end
      sat = 100
    end
    apply_css_color_filters(strip, hue, sat, lighting) if hue != 0 || sat != 100 || lighting != 0
    # Bake the vertical flip. RGSS1 (v17.1's Game.exe) does NOT render a sprite
    # with negative zoom_y — it drops the sprite entirely — so flipV cannot be a
    # sprite transform here (flipH still can: sprite.mirror is native). Flip each
    # frame in place; the strip is th tall, so one vertical mirror flips them all.
    if flip_v == 1
      flipped = flip_strip_vertically(strip, th)
      strip.dispose
      strip = flipped
    end

    result = [strip, frames]
    @tile_strip_cache[sig] = result
    result
  end

  # Return a vertically-mirrored copy of a strip (width unchanged, th tall).
  def flip_strip_vertically(strip, th)
    out = Bitmap.new(strip.width, strip.height)
    y = 0
    while y < th
      out.blt(0, th - 1 - y, strip, Rect.new(0, y, strip.width, 1))
      y += 1
    end
    out
  end

  #---------------------------------------------------------------------------
  # Replicate the editor's CSS filter chain on a bitmap, in CSS order:
  #   hue-rotate(deg) -> saturate(pct/100) -> brightness(1 + lighting/255)
  # Uses the W3C feColorMatrix matrices (Rec.709 luma) so in-game matches the
  # canvas exactly. Per-pixel; only runs on cache miss.
  #---------------------------------------------------------------------------
  def apply_css_color_filters(bmp, hue_deg, sat_pct, lighting)
    w = bmp.width
    h = bmp.height
    do_hue = (hue_deg % 360) != 0
    do_sat = sat_pct != 100
    do_bri = lighting != 0
    if do_hue
      a = hue_deg * Math::PI / 180.0
      c = Math.cos(a)
      s = Math.sin(a)
      hrr = 0.213 + c * 0.787 - s * 0.213; hrg = 0.715 - c * 0.715 - s * 0.715; hrb = 0.072 - c * 0.072 + s * 0.928
      hgr = 0.213 - c * 0.213 + s * 0.143; hgg = 0.715 + c * 0.285 + s * 0.140; hgb = 0.072 - c * 0.072 - s * 0.283
      hbr = 0.213 - c * 0.213 - s * 0.787; hbg = 0.715 - c * 0.715 + s * 0.715; hbb = 0.072 + c * 0.928 + s * 0.072
    end
    if do_sat
      sv = sat_pct / 100.0
      srr = 0.213 + 0.787 * sv; srg = 0.715 - 0.715 * sv; srb = 0.072 - 0.072 * sv
      sgr = 0.213 - 0.213 * sv; sgg = 0.715 + 0.285 * sv; sgb = 0.072 - 0.072 * sv
      sbr = 0.213 - 0.213 * sv; sbg = 0.715 - 0.715 * sv; sbb = 0.072 + 0.928 * sv
    end
    bri = do_bri ? (1.0 + lighting / 255.0) : 1.0
    # Chromium renders each filter function to an intermediate surface that
    # clamps to [0,255] BETWEEN stages; without these clamps chained
    # hue+saturate reads visibly brighter in-game (verified vs headless
    # Chromium: unclamped drifts up to 42/channel, clamped matches within 1).
    (0...h).each do |y|
      (0...w).each do |x|
        col = bmp.get_pixel(x, y)
        next if col.alpha == 0
        r = col.red.to_f; g = col.green.to_f; b = col.blue.to_f
        if do_hue
          nr = r * hrr + g * hrg + b * hrb
          ng = r * hgr + g * hgg + b * hgb
          nb = r * hbr + g * hbg + b * hbb
          r = nr < 0 ? 0.0 : (nr > 255 ? 255.0 : nr)
          g = ng < 0 ? 0.0 : (ng > 255 ? 255.0 : ng)
          b = nb < 0 ? 0.0 : (nb > 255 ? 255.0 : nb)
        end
        if do_sat
          nr = r * srr + g * srg + b * srb
          ng = r * sgr + g * sgg + b * sgb
          nb = r * sbr + g * sbg + b * sbb
          r = nr < 0 ? 0.0 : (nr > 255 ? 255.0 : nr)
          g = ng < 0 ? 0.0 : (ng > 255 ? 255.0 : ng)
          b = nb < 0 ? 0.0 : (nb > 255 ? 255.0 : nb)
        end
        if do_bri
          r *= bri; g *= bri; b *= bri
        end
        r = 0 if r < 0; r = 255 if r > 255
        g = 0 if g < 0; g = 255 if g > 255
        b = 0 if b < 0; b = 255 if b > 255
        bmp.set_pixel(x, y, Color.new(r.round, g.round, b.round, col.alpha))
      end
    end
  end

  #---------------------------------------------------------------------------
  # Priority lookup mirroring resolve_tile_priority on the v21 build.
  #---------------------------------------------------------------------------
  def resolve_priority(base_tile_id, tile_data, map)
    return tile_data["priority_override"].to_i if tile_data["priority_override"]
    return tile_data["priority"].to_i if tile_data["priority"]
    if tile_data["autotile_name"]
      source_id = tile_data["tileset_id"]
      entry = MakerStudio::DataStore.get_expanded_autotile(tile_data["autotile_name"], source_id)
      return entry["priority"].to_i if entry
      if source_id
        ts = $data_tilesets[source_id.to_i]
        if ts && ts.autotile_names
          idx = ts.autotile_names.index(tile_data["autotile_name"])
          return ts.priorities[(idx + 1) * 48] || 0 if idx
        end
        return 0
      end
      if map.respond_to?(:autotile_names)
        idx = map.autotile_names.index(tile_data["autotile_name"])
        return (map.priorities[(idx + 1) * 48] || 0) if idx
      end
      return 0
    end
    if tile_data["tileset_id"]
      ts = $data_tilesets[tile_data["tileset_id"].to_i]
      return (ts && ts.priorities[base_tile_id]) ? ts.priorities[base_tile_id] : 0
    end
    map.priorities[base_tile_id] || 0
  end

  #---------------------------------------------------------------------------
  # Restore native ids recorded by an earlier render or a loaded save.
  def restore_native_blanks(map)
    rpg = map.instance_variable_get(:@map)
    data = rpg && rpg.data
    return unless data
    record = blank_record(map)
    record.each do |key, tid|
      x, y, layer = key.split(",").map { |part| part.to_i }
      next unless x >= 0 && x < data.xsize && y >= 0 && y < data.ysize
      next unless layer >= 0 && layer < MakerStudio::NATIVE_LAYERS
      data[x, y, layer] = tid if tid && tid > 0 && data[x, y, layer] == 0
    end
    record.clear
  end

  #---------------------------------------------------------------------------
  # Native-layer blanking. Cross-tileset native tiles would otherwise be drawn
  # by the CustomTilemap from the WRONG (map) tileset; effect-only native tiles
  # can't be recoloured in the shared layer bitmap. For both we zero the cell in
  # the in-memory Table (saved data on disk is untouched) and redraw it as an
  # overlay sprite. Extra-autotile native tiles are stored as 0 in the Table
  # already, so they need no blanking. The original tile id is recorded so the
  # Game_Map collision patch (each_native_extra_tile_at) can still resolve it.
  #---------------------------------------------------------------------------
  # Which native cells must be zeroed in the Table so the engine stops drawing
  # the original underneath our overlay copy.
  #
  #  * cross-tileset  -> ALWAYS: the CustomTilemap would draw that tile id from
  #    the MAP's tileset, i.e. a completely unrelated graphic.
  #  * extra autotile -> never: those cells are already stored as 0.
  #  * same tileset   -> only when our copy cannot cover every pixel the original
  #    painted. Colour-only effects (hue/saturation/lighting) keep the exact same
  #    silhouette, so the opaque copy hides the original perfectly and we can
  #    leave it drawn (which preserves its native collision for free). But flip,
  #    rotation and opacity < 255 MOVE or thin the pixels, so on any tile with
  #    transparency the untouched original ghosts through next to the effect —
  #    that has to be blanked and redrawn. Collision for those cells is kept by
  #    each_native_extra_tile_at, which yields their recorded original tile id.
  def needs_blank?(tile_data)
    return false if tile_data["autotile_name"]
    return true unless tile_data["tileset_id"].nil?
    return true unless tile_data["priority_override"].nil?
    return true if tile_data["flipH"] || tile_data["flipV"]
    v = tile_data["rotation"]; return true if v && (v.to_i % 360) != 0
    v = tile_data["opacity"];  return true if v && v.to_i != 255
    false
  end

  def props_has_visual_effects?(props)
    return true if props["flipH"] || props["flipV"]
    v = props["opacity"];    return true if v && v.to_i != 255
    v = props["rotation"];   return true if v && v.to_i != 0
    v = props["hue"];        return true if v && v.to_i != 0
    v = props["saturation"]; return true if v && v.to_i != 100
    v = props["lighting"];   return true if v && v.to_i != 0
    false
  end

  # The record lives on the RPG::Map whose Table it describes. Blanking edits
  # that Table in place and the Table outlives this module's state: the save
  # Marshals $MapFactory with it, and a connected map keeps it across a cache
  # flush. Re-blanking it without its record stored 0 as the "original" id,
  # which hid the tile and dropped its collision for the rest of the session.
  def blank_record(map)
    rpg = map.instance_variable_get(:@map)
    rec = rpg.instance_variable_get(:@ms_blanked)
    unless rec
      rec = {}
      rpg.instance_variable_set(:@ms_blanked, rec)
    end
    @blanked_cells[map.map_id] = rec
  end

  def apply_native_blanks(map)
    ext = @extended_data_cache[map.map_id]
    return unless ext
    native_props = ext["nativeProperties"]
    return unless native_props
    rpg = map.instance_variable_get(:@map)
    return unless rpg && rpg.data
    record = blank_record(map)
    MakerStudio::NATIVE_LAYERS.times do |layer|
      props = native_props[layer]
      next unless props
      props.each do |key, td|
        next unless td && needs_blank?(td)
        comma = key.index(",")
        next unless comma
        x = key[0, comma].to_i
        y = key[comma + 1..-1].to_i
        next if x < 0 || y < 0 || x >= rpg.data.xsize || y >= rpg.data.ysize
        ck = "#{x},#{y},#{layer}"
        record[ck] = rpg.data[x, y, layer] unless record.key?(ck)
        rpg.data[x, y, layer] = 0
      end
    end
  end

  # Blank plain native tiles that sit ABOVE a native-extra overlay (autotile,
  # cross-tileset or effect tile such as a colour tint) at the same
  # cell. Ground native-extra overlays draw at z >= 2 — above the ENTIRE z=0
  # floor bitmap the plain tile is baked into — so without this the autotile
  # covered tiles on higher native layers. Blanked cells are redrawn by
  # collect_covered_plain_cells at ord = their own layer (correct order vs the
  # autotile's ord = its layer). Registered in @covered_plain_cells so collision
  # (ms_each_tile_at) still sees their passage/priority.
  # Cells with props are handled by collect_native_extra_cells.
  def blank_covered_plain_tiles(map)
    ext = @extended_data_cache[map.map_id]
    rpg = map.instance_variable_get(:@map)
    return [] unless ext && rpg && rpg.data
    native_props = ext["nativeProperties"]
    return [] unless native_props
    record = blank_record(map)
    cov = (@covered_plain_cells[map.map_id] = {})
    covered = []
    (MakerStudio::NATIVE_LAYERS - 1).times do |layer|
      props = native_props[layer]
      next unless props
      props.each do |key, td|
        next unless td && (td["autotile_name"] || td["tileset_id"] || props_has_visual_effects?(td))
        comma = key.index(",")
        next unless comma
        x = key[0, comma].to_i
        y = key[comma + 1..-1].to_i
        next if x < 0 || y < 0 || x >= rpg.data.xsize || y >= rpg.data.ysize
        ((layer + 1)...MakerStudio::NATIVE_LAYERS).each do |above|
          ap = native_props[above]
          next if ap && ap[key]   # has props → collect_native_extra_cells redraws it
          tid = rpg.data[x, y, above]
          tid = original_native_tile_id(map.map_id, x, y, above, tid) if tid == 0
          next if tid.nil? || tid == 0
          ck = "#{x},#{y},#{above}"
          next if cov.key?(ck)
          record[ck] = rpg.data[x, y, above] unless record.key?(ck)
          rpg.data[x, y, above] = 0
          cov[ck] = tid
          covered << [x, y, above, tid]
        end
      end
    end
    covered
  end

  # Yield [tid, {}] for plain native tiles blanked by blank_covered_plain_tiles
  # at (x,y), top layer first — collision must keep honouring them even though
  # the Table now reads 0 there.
  def each_covered_plain_tile_at(map_id, x, y)
    rec = @covered_plain_cells[map_id]
    return unless rec
    (MakerStudio::NATIVE_LAYERS - 1).downto(0) do |layer|
      tid = rec["#{x},#{y},#{layer}"]
      yield tid, {} if tid && tid != 0
    end
  end

  # Original Table id for a (possibly blanked) native cell.
  def original_native_tile_id(map_id, x, y, layer, fallback)
    rec = @blanked_cells[map_id]
    ck = "#{x},#{y},#{layer}"
    return rec[ck] if rec && rec.key?(ck)
    fallback
  end

  #---------------------------------------------------------------------------
  # Collision helpers used by 003_GameMapOverride. They take an explicit map_id
  # because collision is queried per Game_Map instance — for connected maps the
  # Game_Map being checked is NOT $game_map, so reading $game_map's data here
  # broke collision on connection maps entirely. Cross-tileset tiles report
  # their recorded original Table id.
  #---------------------------------------------------------------------------
  def each_native_extra_tile_at(map_id, x, y)
    ext = @extended_data_cache[map_id]
    return unless ext
    native_props = ext["nativeProperties"]
    return unless native_props
    key = "#{x},#{y}"
    (MakerStudio::NATIVE_LAYERS - 1).downto(0) do |layer|
      props = native_props[layer]
      next unless props
      td = props[key]
      next unless td
      if td["autotile_name"]
        yield 0, td
      elsif td["tileset_id"]
        tid = original_native_tile_id(map_id, x, y, layer, 0)
        yield tid, td
      else
        # Same-tileset effect cell. Only the ones needs_blank? zeroed have a
        # recorded id — those are invisible to the engine's own scan now, so we
        # must answer for them. Cells left drawn record nothing (tid 0 here) and
        # keep being resolved by the untouched native logic, exactly as before.
        tid = original_native_tile_id(map_id, x, y, layer, 0)
        yield tid, td if tid > 0
      end
    end
  end

  def each_extended_tile_at(map_id, x, y)
    ext = @extended_data_cache[map_id]
    return unless ext
    layers = (ext["layers"] || []).select { |l| l["visible"] }.sort_by { |l| -l["id"] }
    layers.each do |layer|
      td = (layer["tiles"] || {})["#{x},#{y}"]
      next unless td
      tid = td["tile_id"].to_i
      next unless tid > 0 || td["autotile_name"]
      yield tid, td
    end
  end
end

#===============================================================================
# Overlay — owns all Maker Studio sprites for one Spriteset_Map's viewport.
#===============================================================================
module MakerStudio
# One Overlay per Spriteset_Map. v17.1 (Scene_Map#createSpritesets) builds a
# separate Spriteset_Map for EACH map in $MapFactory, so each overlay renders
# ONLY its own spriteset's map — never the whole factory (doing the latter
# created N² sprites across N connected maps: lag + overlapping z).
class Overlay
  # Screen-cell sprite pool: the overlay holds sprites for the cells the camera
  # can see (plus a small ring around them), NOT one sprite per painted tile of
  # the map. A 500x500 map with ten full extended layers therefore costs the same
  # per frame as a 20x20 one. POOL_MARGIN is that ring, so a rotated/scaled tile
  # and a hard camera cut always find a sprite ready.
  POOL_MARGIN = 2
  SHADOW_Z = MakerStudio::MAX_TOTAL_LAYERS + 2

  def initialize(viewport, map, tilemap = nil)
    @viewport = viewport
    @map      = map
    @map_id   = map ? map.map_id : nil
    @tilemap  = tilemap   # spriteset's TilemapLoader — source of day/night tone
    # (y * map_w + x) => [entry, ...], entry = [base_tid, td, ord, eff_priority, layer_opacity]
    @cells    = {}
    @max_slots = 0
    @pool     = []   # @pool[i][j][slot] — screen-sized, sprites created on demand
    @pool_ready = false
    @visible_pool = []
    @gen      = 0    # bumped on rebuild; forces every pooled sprite to rebind
    @shadows  = []   # shadow sprites (one map-sized bitmap each, few)
    @last_visible_shadows = []
    rebuild
  end

  def dispose
    each_pool_sprite { |s| s.dispose rescue nil }
    @pool = []
    @pool_ready = false
    @visible_pool = []
    @shadows.each { |s| s.dispose rescue nil }
    @shadows.clear
    @last_visible_shadows.clear
    # Dispose only THIS map's fog (other maps have their own spriteset/overlay).
    MakerStudio.dispose_fog_sprites(@map_id) if @map_id && MakerStudio.respond_to?(:dispose_fog_sprites)
  end

  # RGSS1 has NO Viewport#disposed? (Sprite/Plane/Bitmap do have it) — the base
  # hits the same gap in pbSetResizeFactor2 and works around it with a
  # `rescue RGSSError` on its Viewport pass. Ask before calling: Spriteset_Map
  # #initialize ends with update, so the very first frame crashed on load.
  def disposed?
    @viewport.nil? || (@viewport.respond_to?(:disposed?) && @viewport.disposed?)
  end

  def each_pool_sprite
    @pool.each do |col|
      next unless col
      col.each do |cell|
        next unless cell
        cell.each { |s| yield s if s && !s.disposed? }
      end
    end
  end

  #---------------------------------------------------------------------------
  # Index THIS overlay's single map: what does each cell hold? No sprites are
  # created here — the pool binds them as the camera reaches each cell.
  #---------------------------------------------------------------------------
  def rebuild
    @shadows.each { |s| s.dispose rescue nil }
    @shadows = []
    @last_visible_shadows = []
    @cells = {}
    @max_slots = 0
    @shadow_bounds = []
    @shadow_sources = {}
    @shadow_ground = {}
    @gen += 1
    # PERF state — force the next #update to run a full position + tone pass.
    @last_dx = @last_dy = @last_frame = nil
    @tr = @tg = @tb = @tgr = nil
    return unless @map && @map.instance_variable_get(:@map)
    unless MakerStudio.get_extended_data_for(@map_id)
      MakerStudio.load_extended_layers_for_map(@map_id, @map)
    end
    MakerStudio.restore_native_blanks(@map)
    MakerStudio.apply_native_blanks(@map)
    covered = MakerStudio.blank_covered_plain_tiles(@map)
    ext = MakerStudio.get_extended_data_for(@map_id)
    return unless ext
    collect_extended_cells(@map, ext)
    collect_native_extra_cells(@map, ext)
    collect_covered_plain_cells(@map, covered)
    build_shadow_sprites(@map, ext)
    index_shadow_ground(ext)
    @cells.each_value { |entries| @max_slots = entries.length if entries.length > @max_slots }
    MakerStudio.create_fog_sprites_for_map(@map_id, @map) if MakerStudio.respond_to?(:create_fog_sprites_for_map)
  end

  def index_shadow_ground(ext)
    return if @shadow_bounds.empty?
    data = @map.instance_variable_get(:@map).data
    props = ext["nativeProperties"] || []
    record = MakerStudio.blank_record(@map)
    @shadow_bounds.each do |left, top, right, bottom|
      ([top, 0].max..[bottom, @map.height - 1].min).each do |y|
        ([left, 0].max..[right, @map.width - 1].min).each do |x|
          idx = y * @map.width + x
          next if @shadow_ground.key?(idx)
          key = "#{x},#{y}"
          cut = shadow_cut_layer(data, props, idx, x, y, key)
          @shadow_ground[idx] = cut
          promote_shadow_tiles(data, props, record, cut, x, y, key)
        end
      end
    end
  end

  def shadow_cut_layer(data, props, idx, x, y, key)
    MakerStudio::NATIVE_LAYERS.times do |layer|
      td = (props[layer] || {})[key] || {}
      tid = MakerStudio.original_native_tile_id(@map_id, x, y, layer, data[x, y, layer])
      next if tid.to_i == 0 && !td["autotile_name"]
      return layer if @shadow_sources[[idx, layer]]
    end
    MakerStudio::NATIVE_LAYERS
  end

  def promote_shadow_tiles(data, props, record, cut, x, y, key)
    entries = @cells[y * @map.width + x] || []
    (cut...MakerStudio::NATIVE_LAYERS).each do |layer|
      td = (props[layer] || {})[key] || {}
      tid = data[x, y, layer].to_i
      next if tid == 0 || MakerStudio.resolve_priority(tid, td, @map) != 0
      unless entries.any? { |entry| entry[2] == layer }
        add_cell_entry(x, y, [tid, td, layer, 0, 255])
      end
      record["#{key},#{layer}"] = tid
      data[x, y, layer] = 0
    end
  end

  def add_cell_entry(mx, my, entry)
    idx = my * @map.width + mx
    (@cells[idx] ||= []) << entry
  end

  #---------------------------------------------------------------------------
  # Extended layer tiles
  #---------------------------------------------------------------------------
  def collect_extended_cells(map, ext)
    layers = (ext["layers"] || []).select { |l| l["visible"] }.sort_by { |l| l["id"] }
    layers.each_with_index do |layer, order|
      layer_opacity = (layer["opacity"] || 255).to_i
      (layer["tiles"] || {}).each do |key, td|
        next unless td
        tid = td["tile_id"].to_i
        next unless tid > 0 || td["autotile_name"]
        comma = key.index(",")
        next unless comma
        mx = key[0, comma].to_i
        my = key[comma + 1..-1].to_i
        ul = MakerStudio::NATIVE_LAYERS + layer["id"].to_i
        eff = MakerStudio.resolve_priority(tid, td, map)
        # ord keeps extended ABOVE native overlay tiles in the ground band
        # (native ord = 0-2; extended = NATIVE_LAYERS+order = 3+).
        add_cell_entry(mx, my, [tid, td, MakerStudio::NATIVE_LAYERS + order, eff, layer_opacity])
      end
    end
  end

  #---------------------------------------------------------------------------
  # Native-layer extra tiles (autotile_name / cross-tileset / effects), drawn
  # on top of the (blanked, where needed) native layers.
  #---------------------------------------------------------------------------
  def collect_native_extra_cells(map, ext)
    native_props = ext["nativeProperties"]
    return unless native_props
    rpg = map.instance_variable_get(:@map)
    return unless rpg && rpg.data
    MakerStudio::NATIVE_LAYERS.times do |layer|
      props = native_props[layer]
      next unless props
      props.each do |key, td|
        next unless td
        # Only redraw cells that actually change the graphic — autotile_name,
        # cross-tileset, or a visual effect. Pure passage/terrain overrides have
        # nothing to draw.
        next unless td["autotile_name"] || td["tileset_id"] || td["priority_override"] ||
                    MakerStudio.props_has_visual_effects?(td)
        comma = key.index(",")
        next unless comma
        mx = key[0, comma].to_i
        my = key[comma + 1..-1].to_i
        # Base tile id to draw: extra autotiles use autotile_name (base 0);
        # cross-tileset cells were blanked so use the recorded original; effect-
        # only cells keep their Table id (not blanked).
        if td["autotile_name"]
          base_tid = 0
        else
          tbl = (mx >= 0 && my >= 0 && mx < rpg.data.xsize && my < rpg.data.ysize) ? rpg.data[mx, my, layer] : 0
          base_tid = MakerStudio.original_native_tile_id(map.map_id, mx, my, layer, tbl)
          next if base_tid <= 0
        end
        eff = MakerStudio.resolve_priority(base_tid, td, map)
        add_cell_entry(mx, my, [base_tid, td, layer, eff, 255])
      end
    end
  end

  #---------------------------------------------------------------------------
  # Plain native tiles blanked because a native-extra autotile sits BELOW them
  # at the same cell (blank_covered_plain_tiles) — redraw at ord = their own
  # layer so they sit ABOVE the autotile overlay (ord = its lower layer),
  # restoring native layer order. The priority comes from the source tileset
  # so overhead tiles keep interleaving with characters.
  #---------------------------------------------------------------------------
  def collect_covered_plain_cells(map, covered)
    covered.each do |x, y, layer, tid|
      eff = MakerStudio.resolve_priority(tid, {}, map)
      add_cell_entry(x, y, [tid, { "tile_id" => tid }, layer, eff, 255])
    end
  end

  #---------------------------------------------------------------------------
  # Bind one pooled sprite to one cell entry. Runs only when that sprite starts
  # showing a different cell (the camera crossed a tile) or after a rebuild.
  #---------------------------------------------------------------------------
  def bind_pool_sprite(spr, entry, map, idx)
    spr.instance_variable_set(:@ms_cell, idx)
    spr.instance_variable_set(:@ms_gen, @gen)
    composed = MakerStudio.compose_tile_strip(entry[0], entry[1], map)
    unless composed
      spr.bitmap = nil
      spr.visible = false
      spr.instance_variable_set(:@ms_frames, 0)
      return
    end
    strip, frames = composed
    spr.bitmap = strip
    # Reset transform state before re-applying effects: this sprite may still
    # carry a previous cell's rotation. (flipV is baked into the strip, not a
    # zoom, because RGSS1 does not render a negative zoom_y — see compose_tile_strip.)
    spr.zoom_x = 1.0
    spr.zoom_y = 1.0
    spr.src_rect.set(0, 0, MakerStudio::TILE_WIDTH, MakerStudio::TILE_HEIGHT)
    spr.instance_variable_set(:@ms_frames, frames)
    spr.instance_variable_set(:@ms_priority, entry[3])
    spr.instance_variable_set(:@ms_order, entry[2])
    # Sprite-level effects (opacity/rotation/flip/lighting). hue/sat are already
    # baked into the strip. IMPORTANT: do NOT assign sprite.tone for non-lighting
    # tiles — the spriteset sets @viewport1.tone = $game_screen.tone (day/night +
    # weather), and our sprites share that viewport, so leaving the default tone
    # lets the screen filter reach them exactly like native tiles.
    apply_tile_effects(spr, entry[1])
    layer_opacity = entry[4]
    spr.opacity = (spr.opacity * layer_opacity / 255.0).round if layer_opacity < 255
    # The ambient (day/night) tone is only re-applied when it CHANGES, so a
    # freshly bound sprite has to pick up the current one here.
    spr.tone = @dn_tone if @dn_tone
    spr.visible = false
  end

  def apply_tile_effects(spr, td)
    spr.opacity = (td["opacity"] || 255).to_i
    angle = (td["rotation"] || 0).to_i
    spr.angle = -angle
    spr.mirror = td["flipH"] ? true : false
    # flipV is NOT a sprite transform here — RGSS1 drops a sprite with negative
    # zoom_y, so it is baked into the strip in compose_tile_strip. Only rotation
    # needs the centre origin (the update loop compensates the offset).
    # NOTE: hue/saturation/lighting are baked into the tile bitmap (CSS-filter
    # match) — do NOT set sprite.tone here, so the ambient/day-night tone the
    # update loop copies from the tilemap is the only tone on the sprite.
    needs_center = angle != 0
    spr.ox = needs_center ? MakerStudio::TILE_WIDTH / 2 : 0
    spr.oy = needs_center ? MakerStudio::TILE_HEIGHT / 2 : 0
  end

  # Build the (empty) pool grid once. Sprites inside it are created on demand.
  def ensure_pool(gw, gh, tw, th)
    return if @pool_ready
    h = (gw / tw) + 1 + (POOL_MARGIN * 2)
    v = (gh / th) + 1 + (POOL_MARGIN * 2)
    h.times do |i|
      col = (@pool[i] ||= [])
      v.times { |j| col[j] ||= [] }
    end
    @pool_ready = true
  end

  #---------------------------------------------------------------------------
  # Shadows — load editor-baked PNG when present, else generate at runtime.
  #---------------------------------------------------------------------------
  def build_shadow_sprites(map, ext)
    shadows = ext["shadowLayers"]
    if !shadows || shadows.empty?
      single = ext["shadowLayer"]
      shadows = single ? [single] : []
    end
    return if shadows.empty?
    tw = MakerStudio::TILE_WIDTH
    th = MakerStudio::TILE_HEIGHT
    shadows.each_with_index do |shadow, idx|
      next unless shadow["visible"]
      config = shadow["config"]
      source_tiles = shadow["sourceTiles"]
      next unless config && source_tiles && !source_tiles.empty?
      next if config["height"].nil? || config["direction"].nil?
      shadow_id = shadow["id"] || idx
      fc_sig = source_tiles.map { |st| MakerStudio.shadow_source_frames(st, map) }.max || 1
      cache_key = "shadow_#{map.map_id}_#{shadow_id}_fc#{fc_sig}"
      cached = MakerStudio.instance_variable_get(:@shadow_bitmap_cache)[cache_key]
      bmp = cached.is_a?(Array) ? cached[0] : cached
      frame_count = cached.is_a?(Array) ? cached[1] : 1
      frame_w = cached.is_a?(Array) ? cached[2] : (bmp ? bmp.width : 0)
      unless bmp && !bmp.disposed?
        baked = load_baked_shadow(map.map_id, shadow_id)
        if baked
          bmp = baked
          frame_count = [(shadow["frameCount"] || 1).to_i, 1].max
          frame_w = (shadow["frameWidth"] || bmp.width).to_i
          frame_w = bmp.width if frame_w <= 0 || frame_w > bmp.width
        else
          result = (MakerStudio.generate_shadow_bitmap(map, config, source_tiles, tw, th) rescue nil)
          next unless result
          bmp, frame_count, frame_w = result
        end
        MakerStudio.instance_variable_get(:@shadow_bitmap_cache)[cache_key] = [bmp, frame_count, frame_w]
      end

      origin = MakerStudio.shadow_map_origin(shadow, config, source_tiles, tw, th)
      next unless origin
      map_origin_px_x, map_origin_px_y = origin
      sprite_map_x = (map_origin_px_x.to_f / tw).floor
      sprite_map_y = (map_origin_px_y.to_f / th).floor
      sprite_ox = sprite_map_x * tw - map_origin_px_x
      sprite_oy = sprite_map_y * th - map_origin_px_y

      spr = Sprite.new(@viewport)
      spr.bitmap = bmp
      spr.src_rect.set(0, 0, frame_w, bmp.height)
      spr.ox = sprite_ox
      spr.oy = sprite_oy
      shadow_opacity = (config["shadowOpacity"] || 51).to_i
      layer_opacity = (shadow["opacity"] || 255).to_i
      spr.opacity = (shadow_opacity * layer_opacity / 255.0).round
      spr.instance_variable_set(:@ms_mx, sprite_map_x)
      spr.instance_variable_set(:@ms_my, sprite_map_y)
      spr.instance_variable_set(:@ms_map_id, map.map_id)
      spr.instance_variable_set(:@ms_frame_w, frame_w)
      spr.instance_variable_set(:@ms_frames, frame_count)
      spr.visible = false
      @shadows << spr
      @shadow_bounds << [sprite_map_x, sprite_map_y,
                        (map_origin_px_x + frame_w - 1).div(tw),
                        (map_origin_px_y + bmp.height - 1).div(th)]
      fallback_layer = (shadow["sourceLayerIndex"] || 0).to_i
      source_tiles.each do |tile|
        layer = (tile["z"] || fallback_layer).to_i
        idx = tile["y"].to_i * map.width + tile["x"].to_i
        @shadow_sources[[idx, layer]] = true
      end
    end
  end

  def load_baked_shadow(map_id, shadow_id)
    Bitmap.new(sprintf("Graphics/Shadows/%03d_%d", map_id, shadow_id))
  rescue
    nil
  end

  #---------------------------------------------------------------------------
  # Per-frame update: bind the pool to the cells the camera is over, position
  # them from the map's display offset, and set z so they interleave correctly
  # with the native tilemap + characters.
  #---------------------------------------------------------------------------
  def update
    return unless @map
    # Fog is global (own viewports, not per-spriteset). Update it once, from the
    # current map's overlay only, so connected-map overlays don't redo the work.
    if @map == $game_map && MakerStudio.respond_to?(:update_fog_sprites)
      MakerStudio.update_fog_sprites
    end

    frame = Graphics.frame_count / MakerStudio.anim_step
    dx = @map.display_x
    dy = @map.display_y
    # Day/night ("ambient") tone: in tilemap modes 1/2 v17.1 tints native tiles
    # via the tilemap's tone (pbDayNightTint(@tilemap) — NOT via the viewport);
    # we mirror it onto our sprites so they darken/brighten with time exactly
    # like native tiles. In mode 0 (SynchronizedTilemap) the engine instead
    # tints @@viewport3 as a screen-wide post-effect — tilemap.tone stays zero,
    # so this mirror is a harmless no-op and the viewport3 effect already covers
    # our sprites. The $game_screen.tone (weather/tint events) applies on top.
    dn_tone = (@tilemap ? (@tilemap.tone rescue nil) : nil)
    tone_changed = dn_tone && (dn_tone.red != @tr || dn_tone.green != @tg ||
                               dn_tone.blue != @tb || dn_tone.gray != @tgr)

    # PERF: if the map hasn't scrolled, the autotile frame hasn't advanced, and
    # the day/night tone is unchanged, nothing about any sprite changes — RGSS
    # keeps them where they are — so skip the whole pass.
    return if dx == @last_dx && dy == @last_dy && frame == @last_frame && !tone_changed
    @last_dx = dx; @last_dy = dy; @last_frame = frame

    # Tone changes only at dawn/dusk. Sprite#tone= is a per-sprite native call, so
    # (re)apply it only when it actually changes — never per frame. Cells bound
    # later pick @dn_tone up in bind_pool_sprite.
    if tone_changed
      @dn_tone = dn_tone
      each_pool_sprite { |s| s.tone = dn_tone }
      @shadows.each { |s| s.tone = dn_tone unless s.disposed? }
      @tr = dn_tone.red; @tg = dn_tone.green; @tb = dn_tone.blue; @tgr = dn_tone.gray
    end

    tw = MakerStudio::TILE_WIDTH
    th = MakerStudio::TILE_HEIGHT
    realx = Game_Map.realResX
    realy = Game_Map.realResY
    gw = Graphics.width
    gh = Graphics.height

    @visible_pool.each { |s| s.visible = false unless s.disposed? }
    @visible_pool = []

    unless @cells.empty?
      ensure_pool(gw, gh, tw, th)
      map_w = @map.width
      map_h = @map.height
      # floor(), not just "/": display_x is a FLOAT while a character is mid-step
      # (v19.1's move_speed_real scales by 40.0 / frame_rate), and a Float cell
      # index never matches @cells' Integer keys — every step would blank out
      # everything Maker Studio draws until the character landed on the tile.
      base_tx = (dx / realx).floor
      base_ty = (dy / realy).floor
      slots = @max_slots
      @pool.each_index do |i|
        mx = base_tx + i - POOL_MARGIN
        next if mx < 0 || mx >= map_w
        sx = (mx * realx - dx + 3) / 4
        col = @pool[i]
        col.each_index do |j|
          my = base_ty + j - POOL_MARGIN
          next if my < 0 || my >= map_h
          idx = my * map_w + mx
          entries = @cells[idx]
          next unless entries
          cell = col[j]
          sy = (my * realy - dy + 3) / 4
          slot = 0
          while slot < slots
            entry = entries[slot]
            break unless entry
            spr = cell[slot]
            unless spr
              spr = Sprite.new(@viewport)
              spr.visible = false
              cell[slot] = spr
            end
            if spr.instance_variable_get(:@ms_cell) != idx ||
               spr.instance_variable_get(:@ms_gen) != @gen
              bind_pool_sprite(spr, entry, @map, idx)
            end
            frames = spr.instance_variable_get(:@ms_frames) || 0
            if frames > 0
              spr.x = sx
              spr.y = sy
              # Centre-origin effects (rotation/flipV) offset the sprite — compensate.
              ox = spr.ox; oy = spr.oy
              if ox != 0 || oy != 0
                spr.x += (ox * spr.zoom_x.abs).round
                spr.y += (oy * spr.zoom_y.abs).round
              end
              pri = spr.instance_variable_get(:@ms_priority) || 0
              ord = spr.instance_variable_get(:@ms_order) || 0
              # z mirrors the native CustomTilemap: priority 0 sits just above the
              # ground layer (z=0); priority>0 uses screen-y so it interleaves with
              # characters.
              if pri == 0
                cut = @shadow_ground[idx]
                spr.z = cut && ord >= cut ? SHADOW_Z + 1 + ord : 2 + ord
              else
                spr.z = sy + pri * th + th + ord
              end
              spr.src_rect.x = (frame % frames) * tw if frames > 1
              spr.visible = true
              @visible_pool << spr
            end
            slot += 1
          end
        end
      end
    end

    @last_visible_shadows.each { |s| s.visible = false unless s.disposed? }
    @last_visible_shadows = []
    @shadows.each do |spr|
      next if spr.disposed?
      mx = spr.instance_variable_get(:@ms_mx)
      my = spr.instance_variable_get(:@ms_my)
      sx = (mx * realx - dx + 3) / 4
      sy = (my * realy - dy + 3) / 4
      fw = spr.instance_variable_get(:@ms_frame_w) || tw
      bh = spr.bitmap ? spr.bitmap.height : th
      next if sx + fw <= -tw || sy + bh <= -th || sx >= gw + tw || sy >= gh + th
      spr.x = sx
      spr.y = sy
      # Shadow sits on the ground (above the floor bitmap z=0, below objects).
      spr.z = SHADOW_Z
      frames = spr.instance_variable_get(:@ms_frames) || 1
      if frames > 1
        # Source autotiles animate forward; shadow strip is stored reversed.
        src = frame % frames
        spr.src_rect.x = ((frames - 1) - src) * fw
      end
      spr.visible = true
      @last_visible_shadows << spr
    end
  end
end
end

#===============================================================================
# Shadow generation (ported from the v21 build — pure RGSS bitmap math, with
# tile blitting routed through the engine's TileDrawingHelper).
#===============================================================================
module MakerStudio
  module_function

  def shadow_source_frames(st, map)
    if st["autotile_name"]
      h = tdh_for_extra_autotile(st["autotile_name"])
      return h ? autotile_frames(h.autotiles[0]) : 1
    end
    tid = st["tileId"].to_i
    if st["tileset_id"]
      h = tdh_for_tileset(st["tileset_id"].to_i)
      return 1 unless h
      if tid > 0 && tid < MakerStudio::TILESET_START_ID
        return autotile_frames(h.autotiles[tid / MakerStudio::TILES_PER_AUTOTILE - 1])
      end
      return 1
    end
    if tid > 0 && tid < MakerStudio::TILESET_START_ID
      h = tdh_for_tileset(map.tileset_id)
      return h ? autotile_frames(h.autotiles[tid / MakerStudio::TILES_PER_AUTOTILE - 1]) : 1
    end
    1
  end

  # Blit one source tile (with optional flip/rotation) into dest at (px,py),
  # at animation `frame`. Mirrors the v21 blit_tile_to_bitmap behaviour.
  def shadow_blit_tile(dest, st, px, py, map, frame)
    flipH = st["flipH"]
    flipV = st["flipV"]
    rot = ((st["rotation"] || 0).to_i) % 360
    if flipH || flipV || rot != 0
      tmp = Bitmap.new(MakerStudio::TILE_WIDTH, MakerStudio::TILE_HEIGHT)
      shadow_blit_tile_raw(tmp, st, 0, 0, map, frame)
      apply_tile_transform_blit(dest, tmp, px, py, flipH, flipV, rot)
      tmp.dispose
      return
    end
    shadow_blit_tile_raw(dest, st, px, py, map, frame)
  end

  def shadow_blit_tile_raw(dest, st, px, py, map, frame)
    tw = MakerStudio::TILE_WIDTH
    th = MakerStudio::TILE_HEIGHT
    tid = st["tileId"].to_i
    if st["autotile_name"]
      h = tdh_for_extra_autotile(st["autotile_name"])
      return unless h
      pattern = (st["autotile_pattern"] || 0).to_i
      fc = autotile_frames(h.autotiles[0])
      f = fc > 0 ? frame % fc : 0
      tmp = Bitmap.new(tw, th)
      h.bltAutotile(tmp, 0, 0, 48 + (pattern % 48), f)
      dest.blt(px, py, tmp, Rect.new(0, 0, tw, th))
      tmp.dispose
      return
    end
    helper = st["tileset_id"] ? tdh_for_tileset(st["tileset_id"].to_i) : tdh_for_tileset(map.tileset_id)
    return unless helper
    tmp = Bitmap.new(tw, th)
    if tid >= MakerStudio::TILESET_START_ID
      helper.bltRegularTile(tmp, 0, 0, tid)
    elsif tid > 0
      fc = autotile_frames(helper.autotiles[tid / MakerStudio::TILES_PER_AUTOTILE - 1])
      f = fc > 0 ? frame % fc : 0
      helper.bltAutotile(tmp, 0, 0, tid, f)
    end
    dest.blt(px, py, tmp, Rect.new(0, 0, tw, th))
    tmp.dispose
  end

  def apply_tile_transform_blit(dest, src, dx, dy, flipH, flipV, rotation)
    sw = src.width; sh = src.height
    rot = rotation % 360
    out_w = (rot == 90 || rot == 270) ? sh : sw
    out_h = (rot == 90 || rot == 270) ? sw : sh
    out_w.times do |i|
      out_h.times do |j|
        case rot
        when 90  then sx = j;          sy = sw - 1 - i
        when 180 then sx = sw - 1 - i; sy = sh - 1 - j
        when 270 then sx = sh - 1 - j; sy = i
        else          sx = i;          sy = j
        end
        c = src.get_pixel(sx, sy)
        next if c.alpha == 0
        x = flipH ? (out_w - 1 - i) : i
        y = flipV ? (out_h - 1 - j) : j
        dest.set_pixel(dx + x, dy + y, c)
      end
    end
  end

  def cached_tinted_tile(sig, tw, th, tint_color)
    cached = @tinted_tile_cache[sig]
    return cached if cached && !cached.disposed?
    bmp = Bitmap.new(tw, th)
    yield bmp
    (0...th).each do |y|
      (0...tw).each do |x|
        c = bmp.get_pixel(x, y)
        bmp.set_pixel(x, y, tint_color) if c.alpha > 0
      end
    end
    @tinted_tile_cache[sig] = bmp
    bmp
  end

  def generate_shadow_bitmap(map, config, source_tiles, tw, th)
    min_x = source_tiles.map { |t| t["x"].to_i }.min
    min_y = source_tiles.map { |t| t["y"].to_i }.min
    max_x = source_tiles.map { |t| t["x"].to_i }.max
    max_y = source_tiles.map { |t| t["y"].to_i }.max
    bw = max_x - min_x + 1
    bh = max_y - min_y + 1
    src_w = bw * tw
    src_h = bh * th

    frame_count = 1
    source_tiles.each do |st|
      fc = shadow_source_frames(st, map)
      frame_count = fc if fc > frame_count
    end

    tint_hex = (config["tintColor"] || "#000000").to_s
    tr = tg = tb = 0
    if tint_hex =~ /^#?([0-9a-fA-F]{6})$/
      n = $1.to_i(16); tr = (n >> 16) & 0xff; tg = (n >> 8) & 0xff; tb = n & 0xff
    end
    tint_color = Color.new(tr, tg, tb, 255)

    src_bmp = Bitmap.new(src_w * frame_count, src_h)
    source_tiles.each do |st|
      tid = st["tileId"].to_i
      next if tid <= 0 && !st["autotile_name"]
      px = (st["x"].to_i - min_x) * tw
      py = (st["y"].to_i - min_y) * th
      frame_count.times do |frame|
        sig = "m#{map.map_id}_t#{tid}_a#{st['autotile_name']}_ts#{st['tileset_id']}_p#{st['autotile_pattern']}_h#{st['flipH'] ? 1 : 0}_v#{st['flipV'] ? 1 : 0}_r#{st['rotation'].to_i}_f#{frame}_c#{tint_hex.downcase}"
        tinted = cached_tinted_tile(sig, tw, th, tint_color) do |bmp|
          shadow_blit_tile(bmp, st, 0, 0, map, frame)
        end
        src_bmp.blt(frame * src_w + px, py, tinted, Rect.new(0, 0, tw, th))
      end
    end

    layout = compute_shadow_layout(config, src_w, src_h, tw, th)
    unless layout
      src_bmp.dispose
      return nil
    end
    drop = layout[:drop]
    placements = layout[:placements]
    drop_slab = build_drop_slab(src_bmp, src_w, src_h, frame_count, drop)
    src_bmp.dispose

    out_w = layout[:out_w]; out_h = layout[:out_h]
    anchor_x = layout[:anchor_x]; anchor_y = layout[:anchor_y]
    shadow_bmp = Bitmap.new(out_w * frame_count, out_h)
    frame_count.times do |frame|
      col_x = frame * out_w
      placements.each { |p| blt_slab_placement(shadow_bmp, col_x, drop_slab, drop, frame, anchor_x, anchor_y, p) }
      connect_shadow_columns(shadow_bmp, col_x, 0, out_w, out_h, tint_color) if placements.size > 1
    end
    drop_slab.dispose
    [shadow_bmp, frame_count, out_w]
  end

  def connect_shadow_columns(bitmap, col_x, col_y, w, h, tint_color)
    w.times do |x|
      bx = col_x + x
      min_y = -1; max_y = -1
      h.times do |y|
        if bitmap.get_pixel(bx, col_y + y).alpha > 0
          min_y = y if min_y < 0
          max_y = y
        end
      end
      next if min_y < 0 || min_y == max_y
      gap = max_y - min_y - 1
      next if gap <= 0
      bitmap.fill_rect(bx, col_y + min_y + 1, 1, gap, tint_color)
    end
  end

  # Top-left of a shadow bitmap in map pixels. The editor saves it as "bounds";
  # recomputing it from the config misplaced extruded shadows, whose drop differs.
  def shadow_map_origin(shadow, config, source_tiles, tw, th)
    b = shadow["bounds"]
    return [b["x"].to_i * tw, b["y"].to_i * th] if b
    xs = source_tiles.map { |t| t["x"].to_i }
    ys = source_tiles.map { |t| t["y"].to_i }
    bh = ys.max - ys.min + 1
    layout = compute_shadow_layout(config, (xs.max - xs.min + 1) * tw, bh * th, tw, th)
    layout && [xs.min * tw - layout[:anchor_x], (ys.min + bh) * th - layout[:anchor_y]]
  end

  def compute_shadow_layout(config, src_w, src_h, tw, th)
    height_val = (config["height"] || 0.6).to_f.abs
    direction = (config["direction"] || 180).to_f
    drop = drop_geometry(direction, height_val, src_w, src_h)
    return nil unless drop
    uox = ((config["offsetX"] || 0).to_f * tw).round
    uoy = ((config["offsetY"] || 0).to_f * th).round
    uox2 = ((config["secondOffsetX"] || 0).to_f * tw).round
    uoy2 = ((config["secondOffsetY"] || 0).to_f * th).round
    placements = [{ :group_x => 0, :group_y => 0, :off_x => uox, :off_y => uoy }]
    placements << { :group_x => 0, :group_y => -src_h, :off_x => uox2, :off_y => uoy2 } if config["threeDShadow"]
    left_max = right_max = above_max = below_max = 0
    placements.each do |p|
      ext = placed_extents(drop, p[:group_x], p[:group_y], p[:off_x], p[:off_y])
      left_max  = ext[:left]  if ext[:left]  > left_max
      right_max = ext[:right] if ext[:right] > right_max
      above_max = ext[:above] if ext[:above] > above_max
      below_max = ext[:below] if ext[:below] > below_max
    end
    pad = 4 * tw
    anchor_x = pad + ((left_max + tw - 1) / tw) * tw
    anchor_y = pad + ((above_max + th - 1) / th) * th
    { :anchor_x => anchor_x, :anchor_y => anchor_y,
      :out_w => anchor_x + right_max + pad, :out_h => anchor_y + below_max + pad,
      :drop => drop, :placements => placements }
  end

  def drop_geometry(direction, height_val, src_w, src_h)
    rad = direction * Math::PI / 180.0
    dir_x = Math.sin(rad)
    dir_y = -Math.cos(rad)
    l = height_val * src_h
    skew_x = (l * dir_x).round
    abs_skew = skew_x.abs
    skew_floor = [4, abs_skew].min
    flat_h = [1, skew_floor, (l * dir_y.abs).round].max
    downward = dir_y > 0
    { :flat_h => flat_h, :skew_x => skew_x, :abs_skew => abs_skew,
      :inner_w => src_w + abs_skew, :downward => downward,
      :slab_anchor_x => (skew_x < 0 ? abs_skew : 0),
      :slab_anchor_y => (downward ? 0 : [0, flat_h - 1].max) }
  end

  def placed_extents(g, group_x, group_y, off_x, off_y)
    tl_x = group_x - g[:slab_anchor_x] + off_x
    tl_y = group_y - g[:slab_anchor_y] + off_y
    br_x = tl_x + g[:inner_w]
    br_y = tl_y + g[:flat_h]
    { :left => [0, -tl_x].max, :right => [0, br_x].max, :above => [0, -tl_y].max, :below => [0, br_y].max }
  end

  def build_drop_slab(src_bmp, src_w, src_h, frame_count, g)
    flat_h = g[:flat_h]; inner_w = g[:inner_w]; skew_x = g[:skew_x]
    abs_skew = g[:abs_skew]; downward = g[:downward]
    wide_flat = Bitmap.new(src_w * frame_count, flat_h)
    temp_bmp = Bitmap.new(src_w * frame_count, flat_h)
    temp_bmp.stretch_blt(Rect.new(0, 0, src_w * frame_count, flat_h), src_bmp, Rect.new(0, 0, src_w * frame_count, src_h))
    if downward
      (0...flat_h).each { |y| wide_flat.blt(0, flat_h - 1 - y, temp_bmp, Rect.new(0, y, src_w * frame_count, 1)) }
    else
      wide_flat.blt(0, 0, temp_bmp, Rect.new(0, 0, src_w * frame_count, flat_h))
    end
    temp_bmp.dispose
    slab_bmp = Bitmap.new(inner_w * frame_count, flat_h)
    denom = [flat_h - 1, 1].max
    slab_anchor_x_local = skew_x < 0 ? abs_skew : 0
    frame_count.times do |frame|
      src_col_x = frame * src_w
      dst_col_x = frame * inner_w
      (0...flat_h).each do |r|
        dist = downward ? r : (flat_h - 1 - r)
        off = (dist.to_f * skew_x / denom).round
        slab_bmp.blt(dst_col_x + slab_anchor_x_local + off, r, wide_flat, Rect.new(src_col_x, r, src_w, 1))
      end
    end
    wide_flat.dispose
    slab_bmp
  end

  def blt_slab_placement(shadow_bmp, col_x, slab_bmp, g, frame, anchor_x, anchor_y, p)
    draw_x = col_x + anchor_x + p[:group_x] - g[:slab_anchor_x] + p[:off_x]
    draw_y = anchor_y + p[:group_y] - g[:slab_anchor_y] + p[:off_y]
    shadow_bmp.blt(draw_x, draw_y, slab_bmp, Rect.new(frame * g[:inner_w], 0, g[:inner_w], g[:flat_h]))
  end
end

#===============================================================================
# Spriteset hooks — attach the overlay on creation, drive + dispose with the
# spriteset. v17.1 fires Events.onSpritesetCreate from Spriteset_Map#initialize
# (via Kernel.pbOnSpritesetCreate).
#===============================================================================
Events.onSpritesetCreate += proc { |_sender, e|
  if MakerStudio::ENABLED
    spriteset, viewport = e
    map = (spriteset.respond_to?(:map) ? spriteset.map : nil) || $game_map
    tilemap = (spriteset.instance_variable_get(:@tilemap) rescue nil)
    if viewport && map
      ov = MakerStudio::Overlay.new(viewport, map, tilemap)
      spriteset.instance_variable_set(:@mkst_overlay, ov)
      # Track only the CURRENT map's overlay/spriteset (for the Reload command).
      if map == $game_map
        MakerStudio.set_current_overlay(ov)
        MakerStudio.instance_variable_set(:@current_spriteset, spriteset)
      end
      # Re-composite native layers now that cells needing overlay treatment were
      # blanked, so the CustomTilemap stops drawing the stand-in tiles.
      begin
        tm = spriteset.instance_variable_get(:@tilemap)
        tm.map_data = map.data if tm
      rescue
      end
    end
  end
}

class Spriteset_Map
  unless method_defined?(:__mkst__update)
    alias_method :__mkst__update, :update
    def update
      __mkst__update
      ov = instance_variable_get(:@mkst_overlay)
      ov.update if ov && !ov.disposed?
    end
  end

  unless method_defined?(:__mkst__dispose)
    alias_method :__mkst__dispose, :dispose
    def dispose
      ov = instance_variable_get(:@mkst_overlay)
      if ov
        ov.dispose
        instance_variable_set(:@mkst_overlay, nil)
      end
      __mkst__dispose
    end
  end
end

if defined?(TilemapLoader)
  class TilemapLoader
    unless method_defined?(:ms_variable_tileset_assign)
      alias ms_variable_tileset_assign tileset=
    end

    def tileset=(source)
      if @ms_tileset_view && !@ms_tileset_view.disposed?
        @ms_tileset_view.dispose
      end
      @ms_tileset_view = nil
      columns = source ? source.width / 32 : 0
      rows = source ? source.height / 32 : 0
      if columns > 0 && columns != 8 && rows > 0
        count = columns * rows
        view = Bitmap.new(256, ((count + 7) / 8) * 32)
        rect = Rect.new(0, 0, 32, 32)
        count.times do |index|
          rect.x = (index % columns) * 32
          rect.y = (index / columns) * 32
          view.blt((index % 8) * 32, (index / 8) * 32, source, rect)
        end
        @ms_tileset_view = view
      end
      self.ms_variable_tileset_assign(@ms_tileset_view || source)
    end
  end
end

if defined?(TileDrawingHelper)
  class TileDrawingHelper
    def bltSmallRegularTile(bitmap, x, y, width, height, id)
      return unless @tileset && !@tileset.disposed? && id >= 384
      columns = @tileset.width / 32
      return if columns < 1
      index = id - 384
      source = Rect.new((index % columns) * 32, (index / columns) * 32, 32, 32)
      bitmap.stretch_blt(Rect.new(x, y, width, height), @tileset, source)
    end
  end
end


###############################################################################
# >>> 002_Integration/003_GameMapOverride.rb
###############################################################################
#===============================================================================
# MakerStudio - Game Map Override (Essentials v17.1)
#
# Patches Game_Map collision + terrain so they account for Maker Studio's
# extended layers and native-layer "extra" tiles (extra autotiles, cross-tileset
# tiles). Each Maker Studio tile is checked BEFORE deferring to the engine's own native
# logic (which still handles plain native tiles, events, surf/ice/ledge, etc.).
#
# v17.1 has NO GameData::TerrainTag — terrain is the integer PBTerrain system, and
# Game_Map#terrain_tag returns an Integer. So this is a full reimplementation of
# the v21.1 override against PBTerrain predicates:
#
#   GameData::TerrainTag           ->  PBTerrain integer + predicate
#   terrain.bridge                 ->  PBTerrain.isBridge?(tag)
#   terrain.can_surf (passable)    ->  PBTerrain.isPassableWater?(tag)
#   terrain.waterfall              ->  PBTerrain.isWaterfall?(tag)
#   terrain.must_walk(_or_run)     ->  PBTerrain.onlyWalk?(tag)   (TallGrass/Ice)
#   terrain.deep_bush              ->  tag == PBTerrain::TallGrass
#   terrain.ignore_passability     ->  (no equivalent on v17.1 — dropped)
#   terrain.id != :None            ->  tag != 0 && tag != PBTerrain::Neutral
#
# The overlay renderer can blank native Table cells, so collision restores their
# original ids before resolving passage and terrain.
#===============================================================================
class Game_Map
  NEUTRAL_TT = (defined?(PBTerrain) ? PBTerrain::Neutral : 13)

  def ms_event_tile_passable(x, y, bit, self_event, strict)
    return nil unless @events
    @events.each_value do |event|
      next if event == self_event || event.x != x || event.y != y || event.through
      region = MakerStudio.region_tile(event)
      tile_id = event.tile_id
      next if !region && tile_id < 0
      tileset, tile_id = region if region
      passages = region ? tileset.passages : @passages
      priorities = region ? tileset.priorities : @priorities
      passage = passages[tile_id] || 0
      terrain_tags = region ? tileset.terrain_tags : @terrain_tags
      if region && self_event == $game_player && !strict
        terrain = terrain_tags[tile_id] || 0
        next if terrain == NEUTRAL_TT
        terrain = terrain_tag(x, y, true) if terrain == 0
        next if $PokemonGlobal && $PokemonGlobal.bridge == 0 && PBTerrain.isBridge?(terrain)
        return true if $PokemonGlobal && $PokemonGlobal.surfing && PBTerrain.isPassableWater?(terrain)
        return false if $PokemonGlobal && $PokemonGlobal.bicycle && PBTerrain.onlyWalk?(terrain)
        if $PokemonGlobal && $PokemonGlobal.bridge > 0 && PBTerrain.isBridge?(terrain)
          return passage & bit == 0 && passage & 0x0f != 0x0f
        end
        return false if passage & bit != 0 || passage & 0x0f == 0x0f
        return true if priorities[tile_id] == 0
        next
      end
      next if terrain_tags[tile_id] == PBTerrain::Neutral
      return false if strict ? (passage & 0x0f != 0) : (passage & bit != 0 || passage & 0x0f == 0x0f)
      return true if priorities[tile_id] == 0
    end
    nil
  end
  private :ms_event_tile_passable

  def ms_each_region_event_tile(x, y)
    return unless @events
    MakerStudio.region_events(@events).each do |event|
      next unless event.x == x && event.y == y
      tile = MakerStudio.region_tile(event)
      yield tile[0], tile[1] if tile
    end
  end
  private :ms_each_region_event_tile

  #---------------------------------------------------------------------------
  # Resolve [passage, priority, terrain] for an extra autotile from tile_data,
  # falling back to expanded_autotiles config, then any tileset that lists the
  # autotile by name. Returns nil if nothing is known.
  #---------------------------------------------------------------------------
  def ms_extra_autotile_data(td)
    resolved = ms_extra_autotile_table_data(td)
    return nil unless resolved
    pri = td["priority_override"]
    tt = td["terrain_tag_override"]
    [resolved[0], pri ? pri.to_i : resolved[1], tt ? tt.to_i : resolved[2]]
  end
  private :ms_extra_autotile_data

  def ms_extra_autotile_table_data(td)
    if td["passage"]
      return [td["passage"].to_i, (td["priority"] || 0).to_i, (td["terrain_tag"] || 0).to_i]
    end
    name = td["autotile_name"]
    return nil unless name
    if td["tileset_id"]
      source_id = td["tileset_id"].to_i
      entry = MakerStudio::DataStore.get_expanded_autotile(name, source_id)
      return [entry["passage"].to_i, entry["priority"].to_i, entry["terrain_tag"].to_i] if entry
      ts = $data_tilesets[source_id]
      return nil unless ts && ts.autotile_names
      idx = ts.autotile_names.index(name)
      return nil unless idx
      base = (idx + 1) * 48
      return [ts.passages[base] || 0, ts.priorities[base] || 0, ts.terrain_tags[base] || 0]
    end
    entry = MakerStudio::DataStore.get_expanded_autotile(name)
    return [entry["passage"].to_i, entry["priority"].to_i, entry["terrain_tag"].to_i] if entry
    # Game_Map (self) carries autotile_names on v17.1; the RPG::Map (@map) does not.
    if autotile_names
      idx = autotile_names.index(name)
      if idx
        base = (idx + 1) * 48
        return [@passages[base] || 0, @priorities[base] || 0, @terrain_tags[base] || 0]
      end
    end
    if $data_tilesets
      $data_tilesets.each do |ts|
        next unless ts && ts.autotile_names
        idx = ts.autotile_names.index(name)
        next unless idx
        base = (idx + 1) * 48
        return [ts.passages[base] || 0, ts.priorities[base] || 0, ts.terrain_tags[base] || 0]
      end
    end
    nil
  end
  private :ms_extra_autotile_table_data

  # Integer terrain tag for a Maker Studio tile.
  def ms_tile_terrain(tid, td)
    return td["terrain_tag_override"].to_i if td["terrain_tag_override"]
    # An editor-set per-tile terrain_tag override wins for any tile type.
    tt = td["terrain_tag"]
    return tt.to_i if tt && tt.to_i != 0
    if td["autotile_name"]
      resolved = ms_extra_autotile_data(td)
      return resolved ? resolved[2] : 0
    elsif td["tileset_id"]
      ts = $data_tilesets[td["tileset_id"].to_i]
      return ts ? (ts.terrain_tags[tid] || 0) : 0
    else
      return @terrain_tags[tid] || 0
    end
  end
  private :ms_tile_terrain

  def ms_tile_passage(tid, td)
    return td["passage"].to_i if td["passage"]
    if td["autotile_name"]
      resolved = ms_extra_autotile_data(td)
      return resolved ? resolved[0] : 0
    elsif td["tileset_id"]
      ts = $data_tilesets[td["tileset_id"].to_i]
      return ts ? (ts.passages[tid] || 0) : 0
    end
    @passages[tid] || 0
  end
  private :ms_tile_passage

  def ms_tile_priority(tid, td)
    return td["priority_override"].to_i if td["priority_override"]
    return td["priority"].to_i if td["priority"]
    if td["autotile_name"]
      resolved = ms_extra_autotile_data(td)
      return resolved ? resolved[1] : 0
    elsif td["tileset_id"]
      ts = $data_tilesets[td["tileset_id"].to_i]
      return ts ? (ts.priorities[tid] || 0) : 0
    end
    @priorities[tid] || 0
  end
  private :ms_tile_priority

  # Yield visible extended tiles, then native tiles top-down on this map.
  def ms_each_tile_at(x, y)
    mid = map_id
    MakerStudio.each_extended_tile_at(mid, x, y) { |tid, td| yield tid, td }
    return unless @map && @map.data
    ext = MakerStudio.get_extended_data_for(mid)
    native_props = ext ? ext["nativeProperties"] : nil
    key = "#{x},#{y}"
    (MakerStudio::NATIVE_LAYERS - 1).downto(0) do |layer|
      tid = @map.data[x, y, layer]
      next if tid.nil?
      if MakerStudio.respond_to?(:original_native_tile_id)
        tid = MakerStudio.original_native_tile_id(mid, x, y, layer, tid)
      end
      td = native_props && native_props[layer] ? native_props[layer][key] : nil
      td = {} unless td
      next if tid == 0 && !td["autotile_name"]
      yield tid, td
    end
  end
  private :ms_each_tile_at

  # Does a native tile here override its tileset's passage? The engine's
  # bush?/deepBush?/counter? read only the tileset, so they miss it.
  def ms_passage_override_cell?(x, y)
    ext = MakerStudio.get_extended_data_for(map_id)
    native_props = ext ? ext["nativeProperties"] : nil
    return false unless native_props
    key = "#{x},#{y}"
    native_props.any? { |layer| layer && layer[key] && layer[key]["passage_override_mask"] }
  end
  private :ms_passage_override_cell?

  #---------------------------------------------------------------------------
  # playerPassable? — terrain-aware (bridge / surf / cycling), mirrors the engine.
  #---------------------------------------------------------------------------
  alias __mkst__playerPassable playerPassable? unless method_defined?(:__mkst__playerPassable)
  def playerPassable?(x, y, d, self_event = nil)
    return __mkst__playerPassable(x, y, d, self_event) unless MakerStudio::ENABLED
    bit = (1 << (d / 2 - 1)) & 0x0f
    ms_each_tile_at(x, y) do |tid, td|
      terrain = ms_tile_terrain(tid, td)
      if terrain != 0 && terrain != NEUTRAL_TT
        if PBTerrain.isBridge?(terrain)
          if $PokemonGlobal && $PokemonGlobal.bridge == 0
            next
          else
            passage = ms_tile_passage(tid, td)
            return (passage & bit == 0 && passage & 0x0f != 0x0f)
          end
        end
        if $PokemonGlobal && $PokemonGlobal.surfing && PBTerrain.isPassableWater?(terrain)
          return true
        end
        if $PokemonGlobal && $PokemonGlobal.bicycle && PBTerrain.onlyWalk?(terrain)
          return false
        end
      end
      passage = ms_tile_passage(tid, td)
      return false if passage & bit != 0 || passage & 0x0f == 0x0f
      return true if ms_tile_priority(tid, td) == 0
    end
    __mkst__playerPassable(x, y, d, self_event)
  end

  #---------------------------------------------------------------------------
  # passable? — for the player defer to playerPassable? (v17.1 does too); for
  # other events do a basic passage/priority check on Maker Studio tiles, then
  # fall back to the engine's native event logic.
  #---------------------------------------------------------------------------
  alias __mkst__passable passable? unless method_defined?(:__mkst__passable)
  def passable?(x, y, d, self_event = nil)
    return __mkst__passable(x, y, d, self_event) unless MakerStudio::ENABLED
    event_result = ms_event_tile_passable(x, y, (1 << (d / 2 - 1)) & 0x0f, self_event, false)
    return event_result unless event_result.nil?
    return playerPassable?(x, y, d, self_event) if self_event == $game_player
    bit = (1 << (d / 2 - 1)) & 0x0f
    ms_each_tile_at(x, y) do |tid, td|
      passage = ms_tile_passage(tid, td)
      return false if passage & bit != 0 || passage & 0x0f == 0x0f
      return true if ms_tile_priority(tid, td) == 0
    end
    __mkst__passable(x, y, d, self_event)
  end

  #---------------------------------------------------------------------------
  # passableStrict?
  #---------------------------------------------------------------------------
  alias __mkst__passableStrict passableStrict? unless method_defined?(:__mkst__passableStrict)
  def passableStrict?(x, y, d, self_event = nil)
    return __mkst__passableStrict(x, y, d, self_event) unless MakerStudio::ENABLED
    event_result = ms_event_tile_passable(x, y, 0, self_event, true)
    return event_result unless event_result.nil?
    ms_each_tile_at(x, y) do |tid, td|
      passage = ms_tile_passage(tid, td)
      return false if passage & 0x0f != 0
      return true if ms_tile_priority(tid, td) == 0
    end
    __mkst__passableStrict(x, y, d, self_event)
  end

  #---------------------------------------------------------------------------
  # terrain_tag — returns an Integer (v17.1 convention). Extended/native-extra
  # tiles take priority; fall back to the engine's native terrain_tag.
  #---------------------------------------------------------------------------
  alias __mkst__terrain_tag terrain_tag unless method_defined?(:__mkst__terrain_tag)
  def terrain_tag(x, y, countBridge = false)
    return __mkst__terrain_tag(x, y, countBridge) unless MakerStudio::ENABLED
    ms_each_region_event_tile(x, y) do |tileset, tile_id|
      terrain = tileset.terrain_tags[tile_id] || 0
      next if terrain == 0 || terrain == NEUTRAL_TT
      next if !countBridge && PBTerrain.isBridge?(terrain) && $PokemonGlobal && $PokemonGlobal.bridge == 0
      return terrain
    end
    ms_each_tile_at(x, y) do |tid, td|
      terrain = ms_tile_terrain(tid, td)
      next if terrain == 0 || terrain == NEUTRAL_TT
      next if !countBridge && PBTerrain.isBridge?(terrain) && $PokemonGlobal && $PokemonGlobal.bridge == 0
      return terrain
    end
    __mkst__terrain_tag(x, y, countBridge)
  end

  #---------------------------------------------------------------------------
  # bush? — passage bit 0x40 (and not a bridge tile while on a bridge).
  #---------------------------------------------------------------------------
  alias __mkst__bush bush? unless method_defined?(:__mkst__bush)
  def bush?(x, y)
    result = __mkst__bush(x, y)
    return result unless MakerStudio::ENABLED
    ms_each_region_event_tile(x, y) do |tileset, tile_id|
      terrain = tileset.terrain_tags[tile_id] || 0
      return false if PBTerrain.isBridge?(terrain) && $PokemonGlobal && $PokemonGlobal.bridge > 0
      return true if (tileset.passages[tile_id] || 0) & 0x40 == 0x40
    end
    return true if result && !ms_passage_override_cell?(x, y)
    ms_each_tile_at(x, y) do |tid, td|
      terrain = ms_tile_terrain(tid, td)
      return false if PBTerrain.isBridge?(terrain) && $PokemonGlobal && $PokemonGlobal.bridge > 0
      return true if ms_tile_passage(tid, td) & 0x40 == 0x40
    end
    false
  end

  #---------------------------------------------------------------------------
  # deepBush? — passage bit 0x40 AND TallGrass terrain.
  #---------------------------------------------------------------------------
  alias __mkst__deepBush deepBush? unless method_defined?(:__mkst__deepBush)
  def deepBush?(x, y)
    result = __mkst__deepBush(x, y)
    return result unless MakerStudio::ENABLED
    ms_each_region_event_tile(x, y) do |tileset, tile_id|
      terrain = tileset.terrain_tags[tile_id] || 0
      return false if PBTerrain.isBridge?(terrain) && $PokemonGlobal && $PokemonGlobal.bridge > 0
      return true if (tileset.passages[tile_id] || 0) & 0x40 == 0x40 && terrain == PBTerrain::TallGrass
    end
    return true if result && !ms_passage_override_cell?(x, y)
    ms_each_tile_at(x, y) do |tid, td|
      terrain = ms_tile_terrain(tid, td)
      return false if PBTerrain.isBridge?(terrain) && $PokemonGlobal && $PokemonGlobal.bridge > 0
      return true if ms_tile_passage(tid, td) & 0x40 == 0x40 && terrain == PBTerrain::TallGrass
    end
    false
  end

  #---------------------------------------------------------------------------
  # counter? — passage bit 0x80.
  #---------------------------------------------------------------------------
  alias __mkst__counter counter? unless method_defined?(:__mkst__counter)
  def counter?(x, y)
    result = __mkst__counter(x, y)
    return result unless MakerStudio::ENABLED
    ms_each_region_event_tile(x, y) do |tileset, tile_id|
      return true if (tileset.passages[tile_id] || 0) & 0x80 == 0x80
    end
    return true if result && !ms_passage_override_cell?(x, y)
    ms_each_tile_at(x, y) do |tid, td|
      return true if ms_tile_passage(tid, td) & 0x80 == 0x80
    end
    false
  end
end


###############################################################################
# >>> 002_Integration/004_FogOverride.rb
###############################################################################
#===============================================================================
# MakerStudio - Graphic Layer Groups (Fog / Panorama / Custom) Override
# Renders the Maker Studio graphic layer groups as Plane sprites:
#   - fogLayers          at Plane z = 3000  (above all tiles/events)
#   - panoramaLayers     at Plane z = -1000 (beneath all tiles)
#   - customLayerGroups  at Plane z = group "priority" (mod-defined)
# Every layer shares the same config: graphic, hue, opacity, blend_type, zoom,
# sx/sy scroll, follow_player, parallax. Groups are clipped to each map's
# boundaries using per-map priority-bucket Viewports so connected maps don't overlap.
#
# Scroll convention: positive sx = layer moves right, positive sy = down.
# Camera follow: follow_player = screen-locked. Otherwise the "parallax"
# factor scales camera tracking: 1 = world-anchored (moves 1:1 with the map,
# classic fog), 0.5 = RMXP native panorama half-speed, 0 = screen-locked.
#
# Sprites are created for ALL maps in the map factory and remain visible for
# all connected maps (not just the current game map). Each map's Viewports clip
# its layers to that map's bounds. Scroll offsets persist across
# map-connection transitions.
#
# Written to stay Ruby 1.8-compatible so the SAME file works in every
# framework build (BES5 / PE17 / LBDS / PE21).
#===============================================================================
module MakerStudio
  FOG_DIR = File.join("Graphics", "Fogs")
  PANORAMA_DIR = File.join("Graphics", "Panoramas")
  FOG_GROUP_Z = 3000
  PANORAMA_GROUP_Z = -1000
  GRAPHIC_GROUP_BELOW_VIEWPORT_Z = -1
  # RGSS1 uses z=0 for the map, then z=50/100 for weather, pictures and screen UI.
  GRAPHIC_GROUP_ABOVE_VIEWPORT_Z = 40

  # Module-level sprite cache — { map_id => [plane_sprite, ...] } (all groups)
  @fog_sprites_cache = {}
  # Per-map viewports for clipping — { map_id => { viewport_z => Viewport } }
  @fog_viewports_cache = {}
  # Per-layer scroll offsets — { "group_key:layer_id" => { :ox => 0, :oy => 0 } }
  @fog_scroll_offsets = {}

  module_function

  # RGSS1 raises on blend types outside 0..2.
  def safe_blend_type(blend)
    (0..2).include?(blend) ? blend : 0
  end

  def group_viewport_z(group_z)
    group_z < 0 ? GRAPHIC_GROUP_BELOW_VIEWPORT_Z : GRAPHIC_GROUP_ABOVE_VIEWPORT_Z
  end

  def group_priority_for(map_id, group_key)
    return FOG_GROUP_Z if group_key == "fog"
    return PANORAMA_GROUP_Z if group_key == "panorama"
    ext_data = @extended_data_cache && @extended_data_cache[map_id]
    groups = ext_data && ext_data["customLayerGroups"]
    if groups
      groups.each do |group|
        next unless group && group["key"] == group_key
        return (group["priority"] || 0).to_i
      end
    end
    FOG_GROUP_Z
  end

  def sync_viewport_screen_effects(vp)
    screen = $game_screen
    return unless screen
    if vp.respond_to?(:tone=) && screen.respond_to?(:tone)
      target = screen.tone
      current = vp.tone if vp.respond_to?(:tone)
      if target && (!current || current.red != target.red || current.green != target.green ||
                    current.blue != target.blue || current.gray != target.gray)
        vp.tone = target.clone
      end
    end
    if vp.respond_to?(:color=) && screen.respond_to?(:flash_color)
      target = screen.flash_color
      current = vp.color if vp.respond_to?(:color)
      if target && (!current || current.red != target.red || current.green != target.green ||
                    current.blue != target.blue || current.alpha != target.alpha)
        vp.color = target.clone
      end
    end
  end

  # RGSS1 (Essentials v17.x) has NO Viewport#disposed? — Sprite/Plane/Bitmap all
  # define it, Viewport does not, and the v17 base hits the same gap in
  # pbSetResizeFactor2 (it guards its Viewport pass with `rescue RGSSError`).
  # Newer RGSS builds and mkxp do define it, so ask before calling.
  def viewport_disposed?(vp)
    vp.nil? || (vp.respond_to?(:disposed?) && vp.disposed?)
  end

  # Per map: layer ids restart at 1 on every map, so a bare "fog:3" made a static
  # fog take the scroll of another loaded map's fog 3 (shifted and wrapped).
  def fog_scroll_key(map_id, group_key, layer_id)
    "#{map_id}:#{group_key}:#{layer_id}"
  end

  # The engine's map factory ($map_factory in Essentials v19+/LBDS,
  # $MapFactory in BES/v16/v17). Nil when no factory is alive.
  def ms_map_factory
    return $map_factory if defined?($map_factory) && $map_factory
    return $MapFactory if defined?($MapFactory) && $MapFactory
    nil
  end

  #---------------------------------------------------------------------------
  # Resolve a map's renderable graphic layer groups from its extended data.
  # Returns an array of [group_key, viewport_z, graphics_dir, layers].
  #---------------------------------------------------------------------------
  def plane_groups_for(ext_data)
    groups = []
    fogs = ext_data["fogLayers"]
    if fogs && !fogs.empty?
      groups.push(["fog", FOG_GROUP_Z, FOG_DIR, fogs])
    end
    panos = ext_data["panoramaLayers"]
    if panos && !panos.empty?
      groups.push(["panorama", PANORAMA_GROUP_Z, PANORAMA_DIR, panos])
    end
    customs = ext_data["customLayerGroups"]
    if customs
      customs.each do |g|
        next unless g
        layers = g["layers"]
        next unless layers && !layers.empty?
        key = g["key"]
        next if key.nil? || key.empty? || key == "fog" || key == "panorama"
        folder = g["folder"]
        # Single path component only — never honour traversal from map data.
        next if folder.nil? || folder.empty?
        next if folder.include?("/") || folder.include?("\\") || folder.include?("..") || folder.include?(":")
        groups.push([key, (g["priority"] || 0).to_i, File.join("Graphics", folder), layers])
      end
    end
    groups
  end

  #---------------------------------------------------------------------------
  # Create the graphic-group sprites for a map from extended data.
  # Skips creation if sprites already exist (preserves scroll offsets across
  # map-connection transitions). Layers are visible for all factory maps.
  #---------------------------------------------------------------------------
  def create_fog_sprites_for_map(map_id, map)
    # Skip if sprites already exist — preserves scroll offsets and avoids
    # expensive bitmap reload on map-connection transitions.
    existing = @fog_sprites_cache[map_id]
    return if existing && !existing.empty?

    ext_data = @extended_data_cache[map_id]
    return unless ext_data
    groups = plane_groups_for(ext_data)
    return if groups.empty?

    sprites = []
    viewports = {}
    groups.each do |group|
      group_key = group[0]
      group_z   = group[1]
      dir       = group[2]
      layers    = group[3]

      # Share one clipping viewport per priority bucket; Plane.z keeps group order.
      # Sized to the SCREEN, not to the map: a Plane fills its whole viewport
      # rect, so a map-sized viewport made every fog/panorama layer draw a
      # map-sized surface (a 500x500 map = 16000x16000 px) every frame, most of
      # it off-camera. update_fog_sprites re-clips it to the visible part of the
      # map each frame and shifts the plane to compensate.
      viewport_z = group_viewport_z(group_z)
      vp = viewports[viewport_z]
      unless vp
        vp = Viewport.new(0, 0, Graphics.width, Graphics.height)
        vp.z = viewport_z
        vp.visible = true
        viewports[viewport_z] = vp
      end

      layers.each do |layer|
        next unless layer["visible"] != false
        config = layer["config"] || {}
        graphic_name = config["graphicName"]
        next if graphic_name.nil? || graphic_name.empty?

        # Load layer bitmap
        path = find_group_graphic(dir, graphic_name)
        next unless path

        begin
          bmp = load_group_bitmap(path, (config["hue"] || 0).to_i)
        rescue
          next
        end

        # Create Plane sprite clipped to the group viewport
        sprite = Plane.new(vp)
        sprite.bitmap = bmp
        sprite.z = group_z
        sprite.opacity = (layer["opacity"] || 255).to_i
        # Legacy maps store 3, which the editor draws as Normal; RGSS1 raises on anything but 0..2.
        blend = (config["blendType"] || 0).to_i
        sprite.blend_type = safe_blend_type(blend)

        zoom = (config["zoom"] || 1.0).to_f
        zoom = 0.1 if zoom < 0.1
        sprite.zoom_x = zoom
        sprite.zoom_y = zoom

        # Store metadata on the sprite for update loop
        layer_id = layer["id"]
        sprite.instance_variable_set(:@fog_id, layer_id)
        sprite.instance_variable_set(:@ms_group, group_key)
        sprite.instance_variable_set(:@fog_sx, (config["sx"] || 0).to_f)
        sprite.instance_variable_set(:@fog_sy, (config["sy"] || 0).to_f)
        sprite.instance_variable_set(:@fog_follow, config["followPlayer"] == true)
        par = config["parallax"]
        sprite.instance_variable_set(:@ms_parallax, par.nil? ? 1.0 : par.to_f)
        sprite.instance_variable_set(:@map_id, map_id)

        # Initialize scroll offset (preserve if already exists for transitions)
        @fog_scroll_offsets[fog_scroll_key(map_id, group_key, layer_id)] ||= { :ox => 0, :oy => 0 }

        sprite.visible = true

        sprites.push(sprite)
      end
    end

    @fog_sprites_cache[map_id] = sprites
    @fog_viewports_cache[map_id] = viewports
  end

  #---------------------------------------------------------------------------
  # Update group sprites (scroll animation + viewport tracking)
  # Shows layers for ALL maps in the factory (not just current).
  # Each map's viewports clip its layers to that map's bounds.
  #---------------------------------------------------------------------------
  def update_fog_sprites
    return if @fog_sprites_cache.empty?
    factory = ms_map_factory
    return unless factory

    # Build set of factory map IDs for visibility toggling
    factory_maps = {}
    factory.maps.each do |map|
      next unless map
      factory_maps[map.map_id] = map
    end

    @fog_sprites_cache.each do |map_id, sprites|
      next if sprites.nil? || sprites.empty?
      map = factory_maps[map_id]
      in_factory = !!map

      # Where this map sits on screen, and how much of it the camera actually
      # sees. The viewport is clipped to that intersection, so each layer paints
      # at most one screenful — never the whole map.
      clip_dx = 0
      clip_dy = 0
      on_screen = false
      if in_factory
        vx = -(map.display_x / 4.0).round
        vy = -(map.display_y / 4.0).round
        cx = [vx, 0].max
        cy = [vy, 0].max
        cw = [vx + (map.width * 32), Graphics.width].min - cx
        ch = [vy + (map.height * 32), Graphics.height].min - cy
        on_screen = cw > 0 && ch > 0
        # Pixels of the map clipped off the left/top edge: the plane's pattern
        # has to shift by the same amount to stay anchored to the map.
        clip_dx = cx - vx
        clip_dy = cy - vy
      end

      vps = @fog_viewports_cache[map_id]
      if vps
        vps.each do |group_key, vp|
          next if viewport_disposed?(vp)
          sync_viewport_screen_effects(vp)
          if on_screen
            vp.rect.set(cx, cy, cw, ch)
            # Apply screen shake so layers wobble with the map. viewport1
            # receives `+= $game_screen.shake` in Spriteset_Map; these
            # viewports are separate so we must re-apply it here ourselves.
            vp.ox = $game_screen ? $game_screen.shake : 0
            vp.visible = true
          else
            vp.visible = false
          end
        end
      end

      sprites.each do |sprite|
        next if sprite.nil? || sprite.disposed?

        # Hide layers for maps that left the factory or are fully off-camera.
        sprite.visible = on_screen
        next unless in_factory

        layer_id = sprite.instance_variable_get(:@fog_id)
        next unless layer_id
        group_key = sprite.instance_variable_get(:@ms_group) || "fog"
        sx = sprite.instance_variable_get(:@fog_sx) || 0
        sy = sprite.instance_variable_get(:@fog_sy) || 0
        follow = sprite.instance_variable_get(:@fog_follow)
        par = sprite.instance_variable_get(:@ms_parallax)

        # Accumulate scroll.
        # Plane.ox positive shifts pattern LEFT, so negate sx/sy so that
        # positive values move the layer RIGHT / DOWN (matching editor).
        # Accumulated for every factory map, on-camera or not, so a layer's scroll
        # phase doesn't depend on which maps happen to be visible.
        scroll = @fog_scroll_offsets[fog_scroll_key(map_id, group_key, layer_id)]
        if scroll
          scroll[:ox] -= sx * 0.1667 if sx != 0
          scroll[:oy] -= sy * 0.1667 if sy != 0
        end
        next unless on_screen

        # Camera-follow with a camera-tracking viewport. The viewport moves
        # with the camera (vx = -display_x/4); Plane.ox is relative to it.
        # Generalised over the parallax factor p (0 = screen-locked, 1 =
        # world-anchored, 0.5 = native RMXP panorama):
        #   Plane.ox = -(display_x/4) * (1 - p) + scroll
        #   p=1 -> ox = scroll                (viewport handles positioning)
        #   p=0 -> ox = -(display_x/4)+scroll (fixed on screen)
        p = follow ? 0.0 : (par.nil? ? 1.0 : par.to_f)
        comp = 1.0 - p
        # clip_dx/clip_dy re-anchor the pattern after the viewport was clipped to
        # the visible part of the map (its origin moved right/down by that much).
        sprite.ox = -(map.display_x / 4.0) * comp + clip_dx + (scroll ? scroll[:ox] : 0)
        sprite.oy = -(map.display_y / 4.0) * comp + clip_dy + (scroll ? scroll[:oy] : 0)
      end
    end
  end

  #---------------------------------------------------------------------------
  # Dispose group sprites and viewports for a map
  #---------------------------------------------------------------------------
  def dispose_fog_sprites(map_id)
    sprites = @fog_sprites_cache.delete(map_id)
    if sprites
      sprites.each do |sprite|
        next if sprite.nil? || sprite.disposed?
        sprite.bitmap.dispose if sprite.bitmap
        sprite.dispose
      end
    end
    vps = @fog_viewports_cache.delete(map_id)
    if vps
      vps.each do |group_key, vp|
        vp.dispose unless viewport_disposed?(vp)
      end
    end
  end

  #---------------------------------------------------------------------------
  # Dispose all group sprites and viewports
  #---------------------------------------------------------------------------
  def dispose_all_fog_sprites
    @fog_sprites_cache.keys.each do |map_id|
      dispose_fog_sprites(map_id)
    end
    @fog_scroll_offsets.clear
  end

  # mkxp-z loads a GIF/WebP as an animated bitmap that only advances once played
  # and refuses edits such as hue_change, so animations keep their own colours.
  def load_group_bitmap(path, hue)
    bmp = Bitmap.new(path)
    if bmp.respond_to?(:animated?) && bmp.animated?
      bmp.looping = true if bmp.respond_to?(:looping=)
      bmp.play
    elsif hue != 0
      bmp.hue_change(hue)
    end
    bmp
  end

  #---------------------------------------------------------------------------
  # Find a group graphic file in `dir` (case-insensitive, multiple extensions)
  #---------------------------------------------------------------------------
  def find_group_graphic(dir, name)
    extensions = [".png", ".bmp", ".gif", ".jpg", ".jpeg", ".webp"]

    # Try exact name with extensions
    extensions.each do |ext|
      path = File.join(dir, name + ext)
      return path if File.exist?(path)
    end

    # Case-insensitive search
    if File.directory?(dir)
      Dir.entries(dir).each do |entry|
        next if entry[0, 1] == "."   # 1.8-safe (no String#start_with?)
        ext = File.extname(entry)
        base = File.basename(entry, ".*")
        if base.downcase == name.downcase && extensions.include?(ext.downcase)
          return File.join(dir, entry)
        end
      end
    end

    return nil
  end

  # Back-compat helper (008_FogCommands and older code look fogs up here).
  def find_fog_graphic(name)
    find_group_graphic(FOG_DIR, name)
  end
end


###############################################################################
# >>> 002_Integration/005_CustomSheetGrid.rb
###############################################################################
#===============================================================================
# MakerStudio - Custom Sheet Grid
# Patches Sprite_Character to support non-standard character sheet layouts.
# Events with @sheet_cols/@sheet_rows in their page graphic (set via
# Maker Studio's CharacterPicker) will use those values instead of the
# hardcoded 4×4 RMXP convention.
#===============================================================================

module MakerStudio
  # Extract sheet grid dimensions from a character's current graphic data.
  # Returns [cols, rows] — defaults to [4, 4] for standard RMXP sheets.
  def self.character_sheet_grid(character)
    if character.is_a?(Game_Event)
      # Game_Event stores the active page in @page (no public attr_reader).
      page = character.instance_variable_get(:@page)
      if page
        graphic = page.graphic
        if graphic
          cols = graphic.instance_variable_get(:@sheet_cols)
          rows = graphic.instance_variable_get(:@sheet_rows)
          return [cols || 4, rows || 4]
        end
      end
    end
    # Player and other characters always use standard 4×4
    return [4, 4]
  end
end

class Game_Character
  if method_defined?(:update_pattern)
    alias __mkst_grid_update_pattern update_pattern unless method_defined?(:__mkst_grid_update_pattern)

    def update_pattern
      previous = @pattern
      result = __mkst_grid_update_pattern
      if @step_anime && @tile_id == 0 && @character_name && !@character_name.empty? &&
         previous && @pattern == (previous + 1) % 4
        cols, _rows = MakerStudio.character_sheet_grid(self)
        @pattern = (previous + 1) % cols if cols > 0 && cols != 4
      end
      result
    end
  end
end

#===============================================================================
# Patch Sprite_Character to use custom grid dimensions
#===============================================================================
class Sprite_Character
  # v17.1's Sprite_Character has no #update_bitmap (that split exists only on
  # newer Essentials). Cell size (@cw/@ch) is computed on graphic change
  # assuming the 4×4 layout (and self.ox with it), and the frame src_rect is
  # set inline in #update — so hook #update and re-derive them for custom grids.
  unless method_defined?(:__mkst__update)
    alias __mkst__update update
  end

  def update
    __mkst__update
    return unless self.bitmap && !self.bitmap.disposed?
    return unless @tile_id == 0   # charset graphics only, never map tiles
    cols, rows = MakerStudio.character_sheet_grid(@character)
    # Only override when the grid differs from 4×4
    if cols != 4 || rows != 4
      @cw = self.bitmap.width / cols
      @ch = self.bitmap.height / rows
      sx = @character.pattern * @cw
      sy = (@character.direction - 2) / 2 * @ch
      self.src_rect.set(sx, sy, @cw, @ch)
      self.ox = @cw / 2   # the base set it from width/4 on graphic change
      self.oy = (@character_name[/offset/]) ? @ch - 16 : @ch
      self.oy -= @character.bob_height
    end
  end
end


###############################################################################
# >>> 002_Integration/006_FogCommands.rb
###############################################################################
#===============================================================================
# MakerStudio - Fog Event Commands + Map Background Overrides
#
# 1. Per-map background overrides (applied right after Game_Map#setup, once the
#    map's extended layers are cached by 002_RendererOverride):
#      - Suppress the native tileset fog when the map carries Maker Studio fog
#        layers, so the engine's single tileset fog does not double-render over
#        the multi-fog planes created in 004_FogOverride.rb.
#      - Apply the per-map panorama / battleback stored in @extended_layers
#        "mapSettings" over the tileset defaults. Maker Studio stores these on
#        the map (and per map-version) instead of the shared tileset.
#
# 2. Fog event commands retargeted to a specific Maker Studio fog layer by id
#    (the editor picks the layer from a list; the id rides in the command
#    parameters). Falls back to the engine's native single-fog behaviour when
#    the map has no Maker Studio fog layer with that id.
#      - command_204 (Change Map Settings, type 0 = Panorama / 1 = Fog): applies
#        EVERY layer property (graphic, hue, opacity, blend, zoom, scroll x/y,
#        follow, parallax). With the command's create flag set it also CREATES
#        the layer when the map has none, so a fog/panorama can appear at
#        runtime on a map that shipped without one — driving one layer over and
#        over, or adding a fresh one per run (parameter 12).
#      - command_205 (Change Fog Color Tone): tones that fog plane, optionally
#        animated over `frames`.
#      - command_206 (Change Fog Opacity): fades that fog plane's opacity,
#        optionally animated over `frames`.
#
# The `frames` transition is stepped once per fog update (update_fog_sprites is
# aliased below to advance in-progress tone/opacity fades each frame).
#
# Written to stay Ruby 1.8-compatible so the SAME file works in every framework
# build (BES5 / PE17 / LBDS / PE21).
#===============================================================================
module MakerStudio
  module_function

  #---------------------------------------------------------------------------
  # Apply per-map panorama / battleback + native-fog suppression onto a
  # Game_Map. Reads the cached extended-layers hash (loaded during setup).
  # Idempotent; safe to call again after a map-version swap or hot-reload.
  #---------------------------------------------------------------------------
  def apply_map_background_overrides(game_map, map_id)
    return unless game_map
    ext = (respond_to?(:get_extended_data_for) ? get_extended_data_for(map_id) : nil)
    ms = ext ? ext["mapSettings"] : nil

    # Battleback. Pokémon Essentials / LBDS read the battle backdrop from
    # $game_map.metadata.battle_background (the map's "BattleBack" PBS field),
    # NOT from the stock @battleback_name ivar (dead code here). Bridge the
    # effective value onto the metadata so it shows in-game: the version's
    # mapSettings override if set, else @battleback_name (stock Game_Map#setup
    # copied it from the tileset, which the base-map "Change Battleback" picker
    # writes). Runs before the ext/ms guards so a base map that only changed its
    # tileset battleback (no @extended_layers) is still bridged. PE tilesets
    # default to "", so untouched maps no-op and never clobber the PBS value.
    bback = (ms && ms["battlebackName"]) || game_map.instance_variable_get(:@battleback_name)
    bback = bback.to_s
    __mkst_bridge_battleback(game_map, bback)
    game_map.instance_variable_set(:@battleback_name, bback) if !bback.empty?

    return unless ext

    # Suppress native tileset fog when Maker Studio fog layers exist here.
    fogs = ext["fogLayers"]
    if fogs && !fogs.empty?
      game_map.instance_variable_set(:@fog_name, "")
      game_map.instance_variable_set(:@fog_opacity, 0)
    end

    # Suppress the native panorama when Maker Studio panorama layers exist —
    # they are rendered as Planes by 004_FogOverride (multi-panorama), so the
    # engine's single panorama would double-render beneath them.
    panos = ext["panoramaLayers"]
    has_ms_panoramas = panos && !panos.empty?
    if has_ms_panoramas
      game_map.instance_variable_set(:@panorama_name, "")
      game_map.instance_variable_set(:@panorama_hue, 0)
    end

    return unless ms

    pano = ms["panoramaName"]
    if pano && !pano.empty? && !has_ms_panoramas
      game_map.instance_variable_set(:@panorama_name, pano)
      game_map.instance_variable_set(:@panorama_hue, (ms["panoramaHue"] || 0).to_i)
    end
  end

  # Ruby 1.8.1 (RGSS1) has no Object#instance_variable_defined?, and "read it
  # and test for nil" is a different question here: nil is a legitimate cached
  # PBS value. 1.8 yields strings from #instance_variables, 1.9+ symbols.
  def __mkst_ivar_defined?(obj, name)
    obj.instance_variables.any? { |v| v.to_s == name.to_s }
  end
  
  # Bridge the effective battleback onto whatever the running engine reads as
  # the map's "BattleBack" metadata, so its own battle scene resolves the WHOLE
  # family from it: `<p>_bg` + `<p>_<env>_base0/_base1` + `<p>_message` in
  # PE19+/LBDS, `battlebg<P>` + `playerbase<P><Env>` in PE17/BES. Three stores,
  # tried in order, because the engines disagree on where map metadata lives:
  #   * Game_Map#metadata          - PE20/21, LBDS
  #   * GameData::MapMetadata      - PE19 (no Game_Map#metadata at all); the
  #                                  record may not exist for this map, so
  #                                  register one rather than drop the value
  #   * pbLoadMetadata array       - PE17/BES ([map_id][MetadataBattleBack])
  # The original value is cached on the first write so clearing the battleback
  # restores it in-session. No-op where none of the three exist (stock RMXP,
  # which reads the @battleback_name ivar set by the caller).
  def __mkst_bridge_battleback(game_map, bback)
    map_id = game_map.respond_to?(:map_id) ? game_map.map_id : nil
    md = nil
    md = (game_map.metadata rescue nil) if game_map.respond_to?(:metadata)
    if md.nil? && map_id && defined?(GameData) && defined?(GameData::MapMetadata)
      md = (GameData::MapMetadata.try_get(map_id) rescue nil)
      if md.nil? && !bback.empty?
        (GameData::MapMetadata.register({:id => map_id, :battle_background => bback}) rescue nil)
        md = (GameData::MapMetadata.try_get(map_id) rescue nil)
      end
    end
    if md && md.respond_to?(:battle_background)
      if !bback.empty?
        unless __mkst_ivar_defined?(md, :@ms_bb_orig)
          md.instance_variable_set(:@ms_bb_orig, md.instance_variable_get(:@battle_background))
        end
        md.instance_variable_set(:@battle_background, bback)
      elsif __mkst_ivar_defined?(md, :@ms_bb_orig)
        md.instance_variable_set(:@battle_background, md.instance_variable_get(:@ms_bb_orig))
        md.send(:remove_instance_variable, :@ms_bb_orig)
      end
      return
    end
    __mkst_bridge_battleback_legacy(map_id, bback)
  end

  # PE17 / BES keep map metadata as a plain array cached in $PokemonTemp, read
  # by pbGetMetadata as meta[map_id][MetadataBattleBack]. Mutating that cached
  # array is what makes pbBackdrop pick the value up - it re-reads it on every
  # battle, and derives the bases from the same backdrop name.
  def __mkst_bridge_battleback_legacy(map_id, bback)
    return unless map_id && defined?(MetadataBattleBack)
    meta = (pbLoadMetadata rescue nil)
    return unless meta.is_a?(Array)
    @ms_bb_orig_legacy = {} if @ms_bb_orig_legacy.nil?
    entry = meta[map_id]
    if !bback.empty?
      if entry.nil?
        entry = []
        meta[map_id] = entry
      end
      unless @ms_bb_orig_legacy.has_key?(map_id)
        @ms_bb_orig_legacy[map_id] = entry[MetadataBattleBack]
      end
      entry[MetadataBattleBack] = bback
    elsif @ms_bb_orig_legacy.has_key?(map_id)
      entry[MetadataBattleBack] = @ms_bb_orig_legacy[map_id] if entry
      @ms_bb_orig_legacy.delete(map_id)
    end
  end

  #---------------------------------------------------------------------------
  # Maker Studio fog sprite accessors. Operate on the @fog_sprites_cache that
  # 004_FogOverride.rb builds (a module ivar shared on this same module object).
  #---------------------------------------------------------------------------
  def find_group_sprite(map_id, group_key, layer_id)
    return nil unless @fog_sprites_cache
    sprites = @fog_sprites_cache[map_id]
    return nil unless sprites
    sprites.each do |sprite|
      next if sprite.nil? || sprite.disposed?
      # The cache holds ALL graphic groups (fog/panorama/custom) — a command
      # must only retarget sprites of the group it addresses.
      group = sprite.instance_variable_get(:@ms_group) || "fog"
      next unless group == group_key
      return sprite if sprite.instance_variable_get(:@fog_id) == layer_id
    end
    nil
  end

  def find_fog_sprite(map_id, fog_id)
    find_group_sprite(map_id, "fog", fog_id)
  end

  # Next free layer id in a group on this map. Only the sprite cache matters:
  # it is the only thing layer lookups search. Ids are handed out in order from
  # 1, so an author can address a layer a command created (1 on the first run,
  # 2 on the second, …) from Change Fog Opacity / Tone.
  def next_group_layer_id(map_id, group_key)
    max = 0
    sprites = @fog_sprites_cache ? @fog_sprites_cache[map_id] : nil
    if sprites
      sprites.each do |sprite|
        next if sprite.nil? || sprite.disposed?
        next unless (sprite.instance_variable_get(:@ms_group) || "fog") == group_key
        id = sprite.instance_variable_get(:@fog_id).to_i
        max = id if id > max
      end
    end
    max + 1
  end

  # Create a graphic-layer sprite at runtime, so a map that ships with no fog /
  # panorama layer can still gain one from a Change Map Settings command. The
  # group's clipping Viewport is created too when the map has none.
  # The layer is NOT written back to the map file: like every other runtime
  # property change here, it lives as long as the map's sprites do and is gone
  # after the map leaves the factory.
  def create_group_layer(map_id, group_key, layer_id)
    return nil unless @fog_sprites_cache && @fog_viewports_cache
    vps = (@fog_viewports_cache[map_id] ||= {})
    group_z = group_priority_for(map_id, group_key)
    viewport_z = group_viewport_z(group_z)
    vp = vps[viewport_z]
    if viewport_disposed?(vp)
      vp = Viewport.new(0, 0, Graphics.width, Graphics.height)
      vp.z = viewport_z
      vp.visible = true
      vps[viewport_z] = vp
    end
    sprite = Plane.new(vp)
    sprite.z = group_z
    sprite.opacity = 255
    sprite.instance_variable_set(:@fog_id, layer_id)
    sprite.instance_variable_set(:@ms_group, group_key)
    sprite.instance_variable_set(:@map_id, map_id)
    sprite.instance_variable_set(:@fog_sx, 0.0)
    sprite.instance_variable_set(:@fog_sy, 0.0)
    sprite.instance_variable_set(:@fog_follow, false)
    sprite.instance_variable_set(:@ms_parallax, 1.0)
    @fog_scroll_offsets[fog_scroll_key(map_id, group_key, layer_id)] ||= { :ox => 0, :oy => 0 }
    (@fog_sprites_cache[map_id] ||= []).push(sprite)
    sprite
  end

  # Coerce a command's tone parameter (an RPG::Tone at runtime, or a [r,g,b,gray]
  # array) into a fresh Tone. Returns nil when it is neither.
  def to_fog_tone(tone)
    if defined?(Tone) && tone.is_a?(Tone)
      Tone.new(tone.red, tone.green, tone.blue, tone.gray)
    elsif tone.is_a?(Array)
      Tone.new(tone[0] || 0, tone[1] || 0, tone[2] || 0, tone[3] || 0)
    else
      nil
    end
  end

  # Fade a fog layer's opacity to `opacity` over `frames` (instant when frames<=0).
  def set_fog_opacity(map_id, fog_id, opacity, frames = 0)
    sprite = find_fog_sprite(map_id, fog_id)
    return false unless sprite
    target = opacity.to_i
    if frames.to_i <= 0
      sprite.opacity = target
      sprite.instance_variable_set(:@ms_op_dur, 0)
    else
      sprite.instance_variable_set(:@ms_op_target, target)
      sprite.instance_variable_set(:@ms_op_dur, frames.to_i)
    end
    true
  end

  # Tone a fog layer to `tone` over `frames` (instant when frames<=0).
  def set_fog_tone(map_id, fog_id, tone, frames = 0)
    sprite = find_fog_sprite(map_id, fog_id)
    return false unless sprite
    return false unless sprite.respond_to?(:tone=)
    target = to_fog_tone(tone)
    return false unless target
    if frames.to_i <= 0
      sprite.tone = Tone.new(target.red, target.green, target.blue, target.gray)
      sprite.instance_variable_set(:@ms_tone_dur, 0)
    else
      sprite.instance_variable_set(:@ms_tone_target, target)
      sprite.instance_variable_set(:@ms_tone_dur, frames.to_i)
    end
    true
  end

  # Reload a fog layer's graphic (and re-apply hue). Empty name clears it.
  def set_fog_graphic(map_id, fog_id, name, hue)
    sprite = find_fog_sprite(map_id, fog_id)
    return false unless sprite
    apply_fog_graphic(sprite, name, hue)
    true
  end

  # Internal: swap a sprite's bitmap to graphic `name` (hue-rotated). Empty name
  # clears the bitmap. No-op (keeps current bitmap) when name is nil. The
  # graphics folder follows the sprite's own group, so a panorama layer resolves
  # against Graphics/Panoramas and not Graphics/Fogs.
  def apply_fog_graphic(sprite, name, hue)
    return if name.nil?
    if name.empty?
      old = sprite.bitmap
      sprite.bitmap = nil
      old.dispose if old && !old.disposed?
      return
    end
    dir = (sprite.instance_variable_get(:@ms_group) == "panorama" ? PANORAMA_DIR : FOG_DIR)
    path = find_group_graphic(dir, name)
    return unless path
    begin
      bmp = load_group_bitmap(path, (hue || 0).to_i)
    rescue
      return
    end
    old = sprite.bitmap
    sprite.bitmap = bmp
    old.dispose if old && !old.disposed?
  end

  # Apply the whole layer property set to a fog / panorama layer (command_204,
  # type 1 / type 0). Any nil argument is left unchanged. Returns false when the
  # map has no such layer and `create` is falsy, so the caller can fall back to
  # the engine's native single-fog / single-panorama behaviour.
  def set_group_properties(map_id, group_key, layer_id, name, hue, blend_type, zoom, sx, sy, follow, opacity = nil, parallax = nil, create = false)
    sprite = find_group_sprite(map_id, group_key, layer_id)
    sprite = create_group_layer(map_id, group_key, layer_id) if sprite.nil? && create
    return false unless sprite
    apply_fog_graphic(sprite, name, hue)
    unless blend_type.nil?
      blend = blend_type.to_i
      sprite.blend_type = safe_blend_type(blend)
    end
    unless zoom.nil?
      z = zoom.to_f
      z = 0.1 if z < 0.1
      sprite.zoom_x = z
      sprite.zoom_y = z
    end
    sprite.opacity = opacity.to_i unless opacity.nil?
    sprite.instance_variable_set(:@fog_sx, sx.to_f) unless sx.nil?
    sprite.instance_variable_set(:@fog_sy, sy.to_f) unless sy.nil?
    sprite.instance_variable_set(:@fog_follow, follow.to_i == 1) unless follow.nil?
    sprite.instance_variable_set(:@ms_parallax, parallax.to_f) unless parallax.nil?
    true
  end

  def set_fog_properties(map_id, fog_id, name, hue, blend_type, zoom, sx, sy, follow, opacity = nil, parallax = nil, create = false)
    set_group_properties(map_id, "fog", fog_id, name, hue, blend_type, zoom, sx, sy, follow, opacity, parallax, create)
  end

  #---------------------------------------------------------------------------
  # Per-frame transition stepping for fog tone / opacity fades. Uses RPG Maker's
  # incremental-average interpolation so a fade reaches its target exactly on
  # the final frame. Called once per fog update (see the update_fog_sprites
  # alias below).
  #---------------------------------------------------------------------------
  def step_fog_transition(sprite)
    return if sprite.nil? || sprite.disposed?

    odur = sprite.instance_variable_get(:@ms_op_dur)
    if odur && odur >= 1
      target = sprite.instance_variable_get(:@ms_op_target) || sprite.opacity
      cur = sprite.opacity
      sprite.opacity = ((cur * (odur - 1) + target) / odur)
      odur -= 1
      sprite.opacity = target if odur == 0
      sprite.instance_variable_set(:@ms_op_dur, odur)
    end

    tdur = sprite.instance_variable_get(:@ms_tone_dur)
    if tdur && tdur >= 1 && sprite.respond_to?(:tone) && sprite.respond_to?(:tone=)
      tgt = sprite.instance_variable_get(:@ms_tone_target)
      if tgt
        cur = sprite.tone
        nr  = (cur.red   * (tdur - 1) + tgt.red)   / tdur
        ng  = (cur.green * (tdur - 1) + tgt.green) / tdur
        nb  = (cur.blue  * (tdur - 1) + tgt.blue)  / tdur
        ngr = (cur.gray  * (tdur - 1) + tgt.gray)  / tdur
        sprite.tone = Tone.new(nr, ng, nb, ngr)
        tdur -= 1
        sprite.tone = Tone.new(tgt.red, tgt.green, tgt.blue, tgt.gray) if tdur == 0
        sprite.instance_variable_set(:@ms_tone_dur, tdur)
      end
    end
  end

  def refresh_fog_graphics
    return unless @fog_sprites_cache
    @fog_sprites_cache.each do |map_id, sprites|
      ext = get_extended_data_for(map_id)
      next unless ext && sprites
      plane_groups_for(ext).each do |group|
        group[3].each do |layer|
          sprite = find_group_sprite(map_id, group[0], layer["id"])
          next unless sprite
          config = layer["config"] || {}
          apply_fog_graphic(sprite, config["graphicName"], config["hue"])
        end
      end
    end
  end

  def update_fog_transitions
    return unless @fog_sprites_cache
    @fog_sprites_cache.each do |map_id, sprites|
      next unless sprites
      sprites.each { |sprite| step_fog_transition(sprite) }
    end
  end
end

#-------------------------------------------------------------------------------
# Advance in-progress fog tone/opacity fades each frame. update_fog_sprites is
# already called once per frame by the renderer; chain the transition stepper
# onto it so `frames`-based fades animate.
#-------------------------------------------------------------------------------
class << MakerStudio
  # Alias ONCE, but (re)define UNCONDITIONALLY so an mkxp F12 soft-reset (which
  # re-runs 004_FogOverride's original update_fog_sprites) can't drop the chain.
  unless method_defined?(:__mkst__update_fog_sprites) || private_method_defined?(:__mkst__update_fog_sprites)
    alias_method :__mkst__update_fog_sprites, :update_fog_sprites
  end
  def update_fog_sprites
    __mkst__update_fog_sprites
    update_fog_transitions
  end
end

#-------------------------------------------------------------------------------
# Re-apply per-map background overrides right after the engine finishes a normal
# Game_Map#setup. setup triggers :on_game_map_setup (002_RendererOverride loads
# the extended layers there), so by the time the alias returns the cache is warm.
#-------------------------------------------------------------------------------
class Game_Map
  unless method_defined?(:__mkst__setup_bg) || private_method_defined?(:__mkst__setup_bg)
    alias_method :__mkst__setup_bg, :setup
  end

  def setup(map_id)
    __mkst__setup_bg(map_id)
    if defined?(MakerStudio) && MakerStudio::ENABLED
      MakerStudio.apply_map_background_overrides(self, map_id)
    end
  end
end

#-------------------------------------------------------------------------------
# Fog event commands retargeted to a Maker Studio fog layer by id.
#-------------------------------------------------------------------------------
if defined?(Interpreter)
class Interpreter
  unless method_defined?(:__mkst__command_204) || private_method_defined?(:__mkst__command_204)
    alias_method :__mkst__command_204, :command_204
  end
  def command_204
    return __mkst__command_204 if @parameters[0] == 1 && @parameters.length == 8
    group = (@parameters[0] == 1 ? "fog" : (@parameters[0] == 0 ? "panorama" : nil))
    if defined?(MakerStudio) && MakerStudio::ENABLED && group && $game_map
      layer_id = @parameters[3]
      create = (@parameters[11] == 1)
      # @parameters[12]: 1 — or nil, on commands saved before the flag existed —
      # keeps driving this command's own layer; 0 adds a fresh one on every run.
      if create && @parameters[12] == 0
        layer_id = MakerStudio.next_group_layer_id($game_map.map_id, group)
      end
      if create || MakerStudio.find_group_sprite($game_map.map_id, group, layer_id)
        MakerStudio.set_group_properties($game_map.map_id, group, layer_id,
          @parameters[1], @parameters[2], @parameters[4], @parameters[5],
          @parameters[6], @parameters[7], @parameters[8],
          @parameters[9], @parameters[10], create)
        return true
      end
    end
    __mkst__command_204
  end

  unless method_defined?(:__mkst__command_205) || private_method_defined?(:__mkst__command_205)
    alias_method :__mkst__command_205, :command_205
  end
  def command_205
    if defined?(MakerStudio) && MakerStudio::ENABLED && $game_map
      fog_id = @parameters[2]
      return true if MakerStudio.set_fog_tone($game_map.map_id, fog_id, @parameters[0], @parameters[1])
    end
    __mkst__command_205
  end

  unless method_defined?(:__mkst__command_206) || private_method_defined?(:__mkst__command_206)
    alias_method :__mkst__command_206, :command_206
  end
  def command_206
    if defined?(MakerStudio) && MakerStudio::ENABLED && $game_map
      fog_id = @parameters[2]
      return true if MakerStudio.set_fog_opacity($game_map.map_id, fog_id, @parameters[0], @parameters[1])
    end
    __mkst__command_206
  end
end
end


###############################################################################
# >>> 002_Integration/007_FrameCommands.rb
###############################################################################
#===============================================================================
# MakerStudio - Frame Commands
# Adds custom Set Move Route actions that step/set which character-sheet frame
# an event (or the player) displays, honouring the per-page @sheet_cols /
# @sheet_rows grid (see 005_CustomSheetGrid.rb).
#
# Column = horizontal frame (drives @pattern). Row = vertical frame (a manual
# override of the direction-derived row, so sheets taller than 4 rows are
# reachable). The editor stores these as ordinary "Script" move sub-commands
# (RMXP code 45) whose text is one of the ms_frame_* calls below, so the route
# round-trips through vanilla .rxdata and needs no move_type_custom rewrite —
# vanilla's `when 45` already evals the call in Game_Character context.
#
# NOTE: these set the frame manually, so the target should have Move Animation
# and Stop Animation turned OFF — otherwise vanilla pattern animation overwrites
# the column each frame.
#===============================================================================

class Game_Character
  # Manual frame override. nil = follow vanilla @pattern / @direction.
  attr_accessor :ms_frame_col   # horizontal frame (column), 0-based
  attr_accessor :ms_frame_row   # vertical frame (row), 0-based

  # Lazily seed col/row from the current visual frame, and return [cols, rows].
  def ms_frame_ensure
    cols, rows = MakerStudio.character_sheet_grid(self)
    cols = 4 if cols.nil? || cols < 1
    rows = 4 if rows.nil? || rows < 1
    @ms_frame_col = (@pattern || 0) % cols if @ms_frame_col.nil?
    @ms_frame_row = (((@direction || 2) - 2) / 2) % rows if @ms_frame_row.nil?
    return cols, rows
  end

  # Push col/row to the engine. @pattern drives the column for Sprite_Character;
  # the row is applied by the Sprite_Character#update patch below.
  def ms_frame_apply
    @pattern = @ms_frame_col
    @original_pattern = @ms_frame_col   # stop vanilla from animating back to original
  end
  private :ms_frame_apply

  # Next horizontal frame; wrap to the start of the next row at the end of a row
  # (and back to the first frame after the last).
  def ms_frame_next
    cols, rows = ms_frame_ensure
    @ms_frame_col += 1
    if @ms_frame_col >= cols
      @ms_frame_col = 0
      @ms_frame_row = (@ms_frame_row + 1) % rows
    end
    ms_frame_apply
  end

  # Previous horizontal frame; wrap to the end of the previous row at the start.
  def ms_frame_prev
    cols, rows = ms_frame_ensure
    @ms_frame_col -= 1
    if @ms_frame_col < 0
      @ms_frame_col = cols - 1
      @ms_frame_row = (@ms_frame_row - 1) % rows
    end
    ms_frame_apply
  end

  # Next/previous horizontal frame, wrapping within the current row only.
  def ms_frame_next_h
    cols, _rows = ms_frame_ensure
    @ms_frame_col = (@ms_frame_col + 1) % cols
    ms_frame_apply
  end

  def ms_frame_prev_h
    cols, _rows = ms_frame_ensure
    @ms_frame_col = (@ms_frame_col - 1) % cols
    ms_frame_apply
  end

  # Next/previous vertical frame, wrapping within the column only.
  def ms_frame_next_v
    _cols, rows = ms_frame_ensure
    @ms_frame_row = (@ms_frame_row + 1) % rows
    ms_frame_apply
  end

  def ms_frame_prev_v
    _cols, rows = ms_frame_ensure
    @ms_frame_row = (@ms_frame_row - 1) % rows
    ms_frame_apply
  end

  # Set the frame directly. col / row are 0-based; pass nil to leave that axis
  # unchanged. Values wrap modulo the grid size.
  def ms_frame_set(col = nil, row = nil)
    cols, rows = ms_frame_ensure
    @ms_frame_col = ((col % cols) + cols) % cols unless col.nil?
    @ms_frame_row = ((row % rows) + rows) % rows unless row.nil?
    ms_frame_apply
  end
end

#===============================================================================
# Patch Sprite_Character so a manual vertical frame (@ms_frame_row) overrides the
# direction-derived row. The column is left to vanilla (driven by @pattern, which
# ms_frame_apply keeps in sync), so this only rewrites the src_rect's y.
#===============================================================================
#===============================================================================
# A Parallel Process / Autorun page that holds a Set Move Route re-runs that
# command every cycle, and force_move_route restarts the route from index 0 AND
# clears @wait_count. A route like "ms_frame_next -> Wait 7" therefore never gets
# past its first command: the Wait looks ignored and the animation runs at full
# speed. RMXP hands the interpreter's SAME RPG::MoveRoute object each time, so an
# identity check tells "the page re-issued the route it already gave me" apart
# from "a different route replaces this one" — the first is ignored while the
# route is still in flight, the second behaves exactly as before.
#===============================================================================
class Game_Character
  unless method_defined?(:__mkst_fc_force_move_route)
    alias __mkst_fc_force_move_route force_move_route
  end

  def force_move_route(move_route)
    if @move_route_forcing && @move_route.equal?(move_route) &&
       @move_route && @move_route.list && @move_route.list.size > 1
      return
    end
    __mkst_fc_force_move_route(move_route)
  end
end

class Sprite_Character
  unless method_defined?(:__mkst_fc_update)
    alias __mkst_fc_update update
  end

  def update
    __mkst_fc_update
    ch = @character
    return unless ch && ch.respond_to?(:ms_frame_row)
    row = ch.ms_frame_row
    return if row.nil?
    return unless ch.tile_id == 0           # only character-sheet sprites
    return unless self.bitmap && !self.bitmap.disposed?
    cell_w = self.src_rect.width
    cell_h = (@ch && @ch > 0) ? @ch : self.src_rect.height
    self.src_rect.set(self.src_rect.x, row * cell_h, cell_w, cell_h)
  end
end


###############################################################################
# >>> 002_Integration/008_MinimapOverride.rb
###############################################################################
#===============================================================================
# MakerStudio - Minimap Override
#
# The debug map-preview screens render maps through the engine-global
# createMinimap:
#   * DEBUG > "Editores de archivos PBS" > "Editar map_connections.txt"
#     (the map-connections editor, MapSprite / createMinimap)
#   * DEBUG > "Opciones de campo..." > "Saltar a mapa"
#     (the warp-to-map picker, MapLister#refresh -> createMinimap)
#
# Stock createMinimap only blits the 3 NATIVE layers from the map's OWN tileset
# at 4px/tile. It ignores everything Maker Studio adds, so the preview shows the
# "raw" map: no extended layers, no per-tile properties (rotation / flip /
# opacity / hue / saturation / lighting), no cross-tileset tiles, and no extra
# (named) autotiles.
#
# This override composites the FULL Maker Studio map at the SAME 4px/tile scale
# the connection editor depends on (it maps mouse clicks back to tiles via /4
# and lays maps out at width*4), so the preview matches what the player sees.
#
# Cross-engine: it relies only on primitives present in every supported engine
# (v21.1 / LBDS / BES / v17.1): the native TileDrawingHelper for tile/autotile assembly
# (handles mega tilesets where the engine does), DataStore for the embedded
# extended-layer JSON, and the shared MakerStudio constants. The two places the
# engines genuinely diverge are picked at runtime:
#   * extra autotiles by name — v21 expands via TilemapRenderer::AutotileExpander
#     (BES has no such class), BES wraps a lone autotile bitmap in a
#     TileDrawingHelper (whose #initialize tolerates a nil tileset; v21's does
#     not), and
#   * the output bitmap class — BitmapWrapper (a Bitmap subclass) on BES, plain
#     Bitmap elsewhere.
#
# On ANY failure (or when the plugin is disabled) it returns nil so the caller
# falls back to the stock createMinimap — the preview is never worse than before.
#===============================================================================
module MakerStudio
  # px per tile — MUST stay 4 to match the connection editor's hit-testing and
  # map layout math.
  MINIMAP_TILE_SCALE = 4

  module_function

  #---------------------------------------------------------------------------
  # Build the full minimap Bitmap for `mapid`. Returns nil on any failure.
  #---------------------------------------------------------------------------
  def build_minimap(mapid)
    return nil unless defined?(TileDrawingHelper)
    map = load_data(sprintf("Data/Map%03d.rxdata", mapid)) rescue nil
    return nil unless map && map.respond_to?(:data) && map.data
    tilesets = (defined?($data_tilesets) && $data_tilesets) ? $data_tilesets :
                                              (load_data("Data/Tilesets.rxdata") rescue nil)
    return nil unless tilesets
    tileset = tilesets[map.tileset_id]
    return nil unless tileset

    scale = MINIMAP_TILE_SCALE
    out = minimap_new_bitmap(map.width * scale, map.height * scale)

    # Map's own-tileset helper (also handles its 7 autotiles). Built once; the
    # cache is keyed by tileset id so cross-tileset references reuse helpers too.
    tdh_cache = {}
    map_helper = minimap_tdh(map.tileset_id, tilesets, tdh_cache)
    if !map_helper
      out.dispose rescue nil
      return nil
    end

    # Extended-layer data (embedded JSON). Missing data -> draw native only.
    ext = (DataStore.get_extended_data(mapid, map.width, map.height, map) rescue nil)
    native_props = ext && ext["nativeProperties"]
    ext_layers = []
    if ext && ext["layers"]
      ext_layers = ext["layers"].select { |l| l && l["visible"] }.
                                sort_by { |l| l["id"].to_i }   # ascending = bottom -> top
    end

    # Scratch bitmaps + caches reused across every cell.
    tmp        = Bitmap.new(TILE_WIDTH, TILE_HEIGHT)  # one tile, pre-effects
    exp_cache  = {}   # autotile name => expanded bitmap (v21 path)
    bes_cache  = {}   # autotile name => TileDrawingHelper (BES path)
    to_dispose = []   # fresh expanded bitmaps we own and must free
    fx_cache   = {}   # [source, effects] key => baked 32x32 bitmap (owned; disposed below)

    # Native per-tile props are uncommon; when none exist, skip the per-cell
    # "x,y" key string + hash lookups entirely (they allocate w*h strings).
    has_native_props = false
    if native_props
      NATIVE_LAYERS.times do |z|
        p = native_props[z]
        has_native_props = true if p && !p.empty?
      end
    end

    # Three passes so the z-order matches the in-game renderer: native ground
    # first, then shadows (z=1, on the ground but under objects), then extended
    # layers + objects on top. Each cell only writes its own 4px square, so a
    # per-cell native/extended order would equal the global order EXCEPT for
    # shadows, which span many cells — hence the split.
    # --- Pass 1: native layers 0..2 (bottom to top) ---
    map.height.times do |y|
      map.width.times do |x|
        px = x * scale
        py = y * scale
        key = has_native_props ? "#{x},#{y}" : nil
        NATIVE_LAYERS.times do |z|
          tid = map.data[x, y, z] || 0
          props = key && native_props[z] && native_props[z][key]
          if props.nil?
            # Plain native tile — fast path identical to stock createMinimap.
            map_helper.bltSmallTile(out, px, py, scale, scale, tid, 0) if tid > 0
          else
            minimap_paint(out, px, py, scale, map, tilesets, map_helper,
                          tdh_cache, exp_cache, bes_cache, to_dispose, tmp,
                          tid, props, 255, fx_cache)
          end
        end
      end
    end

    # --- Pass 2: shadow layers (editor-baked PNGs) ---
    minimap_draw_shadows(out, map, ext, scale) if ext

    # --- Pass 3: extended layers. Sparse: iterate each layer's painted-tile
    # hash instead of scanning the whole w*h grid per layer (extended layers
    # are usually a few hundred tiles on a many-thousand-cell map). Layer-major
    # order is per-cell identical to the old cell-major scan because every draw
    # only touches its own 4px square. ---
    ext_layers.each do |layer|
      tiles = layer["tiles"]
      next unless tiles && !tiles.empty?
      lop = (layer["opacity"] || 255).to_i
      tiles.each do |key, td|
        next unless td
        tid = td["tile_id"].to_i
        next unless tid > 0 || td["autotile_name"]
        x, y = key.split(",")
        x = x.to_i
        y = y ? y.to_i : -1
        next if x < 0 || y < 0 || x >= map.width || y >= map.height
        minimap_paint(out, x * scale, y * scale, scale, map, tilesets, map_helper,
                      tdh_cache, exp_cache, bes_cache, to_dispose, tmp,
                      tid, td, lop, fx_cache)
      end
    end

    tmp.dispose rescue nil
    fx_cache.each_value { |b| b.dispose rescue nil }
    to_dispose.each { |b| b.dispose rescue nil }
    minimap_border(out)
    out
  rescue => e
    # v17.1 defines module Console but NOT Console.echo_error — a defined?(Console)
    # guard would still crash inside this rescue. Kernel#echoln is always there.
    echoln("MakerStudio: build_minimap failed: #{e.message}")
    (out.dispose rescue nil) if out
    nil
  end

  #---------------------------------------------------------------------------
  # Paint one tile (native-with-properties or extended) into the output cell,
  # applying cross-tileset / extra-autotile resolution and per-tile effects.
  #
  # The color filters and the transform are per-pixel Ruby loops (~1k
  # get/set_pixel each), so running them per OCCURRENCE froze the debug map
  # previews on maps with many effect tiles. Each unique (source, effects)
  # combo now bakes ONCE into fx_cache and repeats are a plain stretch_blt.
  # Opacity stays outside the key (applied at blit time).
  #---------------------------------------------------------------------------
  def minimap_paint(out, px, py, scale, map, tilesets, map_helper,
                    tdh_cache, exp_cache, bes_cache, to_dispose, tmp, tid, td, layer_opacity, fx_cache)
    name  = td && td["autotile_name"]
    ts_id = td && td["tileset_id"]

    # Effective opacity = layer opacity * per-tile opacity.
    opacity = layer_opacity
    opacity = (opacity * td["opacity"].to_i / 255.0).round if td && td["opacity"]
    opacity = 0 if opacity < 0
    opacity = 255 if opacity > 255
    return if opacity <= 0

    hue = (td && td["hue"])        ? td["hue"].to_i        : 0
    sat = (td && td["saturation"]) ? td["saturation"].to_i : 100
    lig = (td && td["lighting"])   ? td["lighting"].to_i   : 0
    has_color = (hue % 360 != 0) || (sat != 100) || (lig != 0)

    flipH = td && td["flipH"]
    flipV = td && td["flipV"]
    rot   = minimap_snap90(td ? (td["rotation"].to_i) : 0)
    has_xform = flipH || flipV || rot != 0

    # Fast path: plain own-tileset tile, full opacity, no effects.
    if !name && !ts_id && !has_color && !has_xform && opacity >= 255
      map_helper.bltSmallTile(out, px, py, scale, scale, tid, 0) if tid > 0
      return
    end

    ck = [name, ts_id, tid, name ? (td["autotile_pattern"] || 0).to_i : 0,
          hue, sat, lig, flipH ? 1 : 0, flipV ? 1 : 0, rot]
    baked = fx_cache[ck]
    if !baked
      tmp.clear
      return unless minimap_blit_base(tmp, name, ts_id, tid, td, map, tilesets,
                                      map_helper, tdh_cache, exp_cache, bes_cache, to_dispose)

      minimap_color_filters(tmp, hue, sat, lig) if has_color

      if has_xform
        baked = minimap_transform(tmp, flipH, flipV, rot)
      else
        baked = Bitmap.new(tmp.width, tmp.height)
        baked.blt(0, 0, tmp, Rect.new(0, 0, tmp.width, tmp.height))
      end
      # Pathological maps (thousands of distinct effect combos) could balloon
      # the cache: drop everything and rebuild rather than track LRU order.
      if fx_cache.size >= 512
        fx_cache.each_value { |b| b.dispose rescue nil }
        fx_cache.clear
      end
      fx_cache[ck] = baked
    end

    out.stretch_blt(Rect.new(px, py, scale, scale), baked,
                    Rect.new(0, 0, baked.width, baked.height), opacity)
  end

  #---------------------------------------------------------------------------
  # Draw one untransformed tile into the 32x32 scratch bitmap. Returns false
  # when the tile could not be resolved (missing asset) so the caller skips it.
  #---------------------------------------------------------------------------
  def minimap_blit_base(tmp, name, ts_id, tid, td, map, tilesets,
                        map_helper, tdh_cache, exp_cache, bes_cache, to_dispose)
    if name
      return minimap_blit_extra_autotile(tmp, name, (td["autotile_pattern"] || 0).to_i,
                                         exp_cache, bes_cache, to_dispose)
    end
    if ts_id
      helper = minimap_tdh(ts_id.to_i, tilesets, tdh_cache)
      return false unless helper
      return false if tid <= 0
      helper.bltTile(tmp, 0, 0, tid, 0)
      return true
    end
    return false if tid <= 0
    map_helper.bltTile(tmp, 0, 0, tid, 0)
    true
  end

  #---------------------------------------------------------------------------
  # Extra (named) autotile -> 32x32 scratch. Engine-adaptive: v21 expands the
  # raw strip through AutotileExpander; BES wraps the raw strip in a nil-tileset
  # TileDrawingHelper and uses its autotile assembler.
  #---------------------------------------------------------------------------
  def minimap_blit_extra_autotile(tmp, name, pattern, exp_cache, bes_cache, to_dispose)
    pattern %= TILES_PER_AUTOTILE
    if defined?(TilemapRenderer::AutotileExpander)
      exp = exp_cache[name]
      unless exp
        raw = get_extra_autotile(name)
        return false unless raw && !raw.disposed?
        exp = TilemapRenderer::AutotileExpander.expand(raw)
        return false unless exp && !exp.disposed?
        exp_cache[name] = exp
        to_dispose << exp unless exp.equal?(raw)   # expand returns input for 32px-tall minis
      end
      tmp.blt(0, 0, exp, minimap_autotile_src_rect(exp, pattern))
      return true
    end
    # BES path
    helper = bes_cache[name]
    unless helper
      bmp = pbGetAutotile(name) rescue nil
      return false unless bmp && !bmp.disposed?
      helper = TileDrawingHelper.new(nil, [bmp])
      bes_cache[name] = helper
    end
    helper.bltAutotile(tmp, 0, 0, TILES_PER_AUTOTILE + pattern, 0)
    true
  end

  #---------------------------------------------------------------------------
  # Source rect for an expanded-autotile pattern (mirrors the in-game renderer's
  # autotile_src_rect; minimap always uses frame 0).
  #---------------------------------------------------------------------------
  def minimap_autotile_src_rect(expanded, pattern)
    tpa = TILES_PER_AUTOTILE
    tw  = TILE_WIDTH
    th  = TILE_HEIGHT
    return Rect.new(0, 0, tw, th) if expanded.height <= th  # single-row mini autotile
    wraps   = expanded.height < (tpa * th)
    high_id = pattern >= (tpa / 2)
    sx = 0
    sy = pattern * th
    if wraps && high_id
      sx = tw
      sy -= th * (tpa / 2)
    end
    sy = 0 if sy + th > expanded.height
    Rect.new(sx, sy, tw, th)
  end

  #---------------------------------------------------------------------------
  # Cached TileDrawingHelper for a tileset id (own + cross-tileset tiles).
  #---------------------------------------------------------------------------
  def minimap_tdh(ts_id, tilesets, cache)
    h = cache[ts_id]
    return h if h
    ts = tilesets[ts_id]
    return nil unless ts
    h = (TileDrawingHelper.fromTileset(ts) rescue nil)
    cache[ts_id] = h if h
    h
  end

  #---------------------------------------------------------------------------
  # Snap an arbitrary rotation to the nearest right angle. At 4px/tile the
  # difference between exact and snapped rotation is imperceptible, and per-pixel
  # right-angle rotation keeps the preview cheap.
  #---------------------------------------------------------------------------
  def minimap_snap90(rotation)
    r = rotation % 360
    r += 360 if r < 0
    (((r + 45) / 90).floor * 90) % 360
  end

  #---------------------------------------------------------------------------
  # Right-angle rotate (0/90/180/270) then flip, into a fresh 32x32 bitmap.
  # Order matches the in-game shadow/transform bake (rotate, then flip).
  #---------------------------------------------------------------------------
  def minimap_transform(src, flipH, flipV, rotation)
    sw  = src.width
    sh  = src.height
    rot = minimap_snap90(rotation)
    dest = Bitmap.new(sw, sh)   # square tile: dimensions unchanged by rotation
    sw.times do |i|
      sh.times do |j|
        case rot
        when 90  then sx = j;          sy = sw - 1 - i
        when 180 then sx = sw - 1 - i; sy = sh - 1 - j
        when 270 then sx = sh - 1 - j; sy = i
        else          sx = i;          sy = j
        end
        next if sx < 0 || sy < 0 || sx >= sw || sy >= sh
        c = src.get_pixel(sx, sy)
        next if c.alpha == 0
        ox = flipH ? (sw - 1 - i) : i
        oy = flipV ? (sh - 1 - j) : j
        dest.set_pixel(ox, oy, c)
      end
    end
    dest
  end

  #---------------------------------------------------------------------------
  # Bake hue / saturation / lighting onto a bitmap in place, replicating the
  # editor's CSS filter chain (hue-rotate -> saturate -> brightness) with the
  # W3C feColorMatrix matrices so the preview matches the editor exactly.
  #---------------------------------------------------------------------------
  def minimap_color_filters(bmp, hue_deg, sat_pct, lighting)
    if MakerStudio::TileEffects.absolute_saturation?(sat_pct)
      MakerStudio::TileEffects.apply_absolute_saturation(bmp, sat_pct)
      sat_pct = 100
    end
    w = bmp.width
    h = bmp.height
    do_hue = (hue_deg % 360) != 0
    do_sat = sat_pct != 100
    do_bri = lighting != 0
    if do_hue
      a = hue_deg * Math::PI / 180.0
      c = Math.cos(a)
      s = Math.sin(a)
      hrr = 0.213 + c * 0.787 - s * 0.213; hrg = 0.715 - c * 0.715 - s * 0.715; hrb = 0.072 - c * 0.072 + s * 0.928
      hgr = 0.213 - c * 0.213 + s * 0.143; hgg = 0.715 + c * 0.285 + s * 0.140; hgb = 0.072 - c * 0.072 - s * 0.283
      hbr = 0.213 - c * 0.213 - s * 0.787; hbg = 0.715 - c * 0.715 + s * 0.715; hbb = 0.072 + c * 0.928 + s * 0.072
    end
    if do_sat
      sv = sat_pct / 100.0
      srr = 0.213 + 0.787 * sv; srg = 0.715 - 0.715 * sv; srb = 0.072 - 0.072 * sv
      sgr = 0.213 - 0.213 * sv; sgg = 0.715 + 0.285 * sv; sgb = 0.072 - 0.072 * sv
      sbr = 0.213 - 0.213 * sv; sbg = 0.715 - 0.715 * sv; sbb = 0.072 + 0.928 * sv
    end
    bri = do_bri ? (1.0 + lighting / 255.0) : 1.0
    # Chromium renders each filter function to an intermediate surface that
    # clamps to [0,255] BETWEEN stages; without these clamps chained
    # hue+saturate reads visibly brighter in-game (verified vs headless
    # Chromium: unclamped drifts up to 42/channel, clamped matches within 1).
    (0...h).each do |y|
      (0...w).each do |x|
        col = bmp.get_pixel(x, y)
        next if col.alpha == 0
        r = col.red.to_f; g = col.green.to_f; b = col.blue.to_f
        if do_hue
          nr = r * hrr + g * hrg + b * hrb
          ng = r * hgr + g * hgg + b * hgb
          nb = r * hbr + g * hbg + b * hbb
          r = nr < 0 ? 0.0 : (nr > 255 ? 255.0 : nr)
          g = ng < 0 ? 0.0 : (ng > 255 ? 255.0 : ng)
          b = nb < 0 ? 0.0 : (nb > 255 ? 255.0 : nb)
        end
        if do_sat
          nr = r * srr + g * srg + b * srb
          ng = r * sgr + g * sgg + b * sgb
          nb = r * sbr + g * sbg + b * sbb
          r = nr < 0 ? 0.0 : (nr > 255 ? 255.0 : nr)
          g = ng < 0 ? 0.0 : (ng > 255 ? 255.0 : ng)
          b = nb < 0 ? 0.0 : (nb > 255 ? 255.0 : nb)
        end
        if do_bri
          r *= bri; g *= bri; b *= bri
        end
        r = 0 if r < 0; r = 255 if r > 255
        g = 0 if g < 0; g = 255 if g > 255
        b = 0 if b < 0; b = 255 if b > 255
        bmp.set_pixel(x, y, Color.new(r.round, g.round, b.round, col.alpha))
      end
    end
  end

  #---------------------------------------------------------------------------
  # Draw shadow layers from their editor-baked PNGs (Graphics/Shadows/<map>_<id>).
  # Positioned with the SAME layout anchor math the in-game renderer uses for the
  # baked-PNG fast path, then scaled to the 4px grid with the shadow's opacity.
  # Runtime-generated shadows (no baked PNG) are skipped — generating the
  # silhouette here would need the live TilemapRenderer's tileset/autotile pool.
  #---------------------------------------------------------------------------
  def minimap_draw_shadows(out, map, ext, scale)
    shadows = ext["shadowLayers"]
    if !shadows || shadows.empty?
      single = ext["shadowLayer"]
      shadows = single ? [single] : []
    end
    return if shadows.empty?
    tw = TILE_WIDTH
    th = TILE_HEIGHT
    f = scale.to_f / tw   # full-res pixel -> minimap pixel
    shadows.each_with_index do |shadow, idx|
      next unless shadow && shadow["visible"]
      config = shadow["config"]
      source_tiles = shadow["sourceTiles"]
      next unless config && source_tiles && !source_tiles.empty?
      next if config["height"].nil? || config["direction"].nil?   # legacy config
      shadow_id = shadow["id"] || idx
      bmp = (Bitmap.new(sprintf("Graphics/Shadows/%03d_%d", map.map_id, shadow_id)) rescue nil)
      next unless bmp && !bmp.disposed?
      begin
        b = shadow["bounds"]
        next unless b
        frame_w = (shadow["frameWidth"] || bmp.width).to_i
        frame_w = bmp.width if frame_w <= 0 || frame_w > bmp.width
        origin_x = b["x"].to_i * tw
        origin_y = b["y"].to_i * th
        op = ((config["shadowOpacity"] || 51).to_i * (shadow["opacity"] || 255).to_i / 255.0).round
        op = 0 if op < 0
        op = 255 if op > 255
        if op > 0
          dest = Rect.new((origin_x * f).round, (origin_y * f).round,
                          [(frame_w * f).round, 1].max, [(bmp.height * f).round, 1].max)
          out.stretch_blt(dest, bmp, Rect.new(0, 0, frame_w, bmp.height), op)
        end
      ensure
        bmp.dispose rescue nil   # baked PNG is freshly loaded; we own it
      end
    end
  end

  #---------------------------------------------------------------------------
  # 1px black frame around the minimap (matches stock createMinimap).
  #---------------------------------------------------------------------------
  def minimap_border(out)
    black = Color.new(0, 0, 0)
    out.fill_rect(0, 0, out.width, 1, black)
    out.fill_rect(0, out.height - 1, out.width, 1, black)
    out.fill_rect(0, 0, 1, out.height, black)
    out.fill_rect(out.width - 1, 0, 1, out.height, black)
  end

  #---------------------------------------------------------------------------
  # Allocate the output bitmap with the engine's preferred class. BES needs
  # BitmapWrapper (a refcounted Bitmap subclass) for >max-texture-size maps,
  # exactly like its own createMinimap.
  #---------------------------------------------------------------------------
  def minimap_new_bitmap(w, h)
    defined?(BitmapWrapper) ? BitmapWrapper.new(w, h) : Bitmap.new(w, h)
  end
end

#===============================================================================
# Override the engine-global createMinimap. Falls back to the stock version
# (aliased once) when disabled or on any failure.
#===============================================================================
class Object
  # Alias the original ONCE. Re-defining createMinimap unconditionally (outside
  # the guard) survives an mkxp F12 soft-reset: the engine re-runs its own
  # createMinimap (restoring stock), then this file re-installs the override
  # while __mkst_orig_createMinimap keeps pointing at the genuine original.
  if (private_method_defined?(:createMinimap) || method_defined?(:createMinimap)) &&
     !(private_method_defined?(:__mkst_orig_createMinimap) || method_defined?(:__mkst_orig_createMinimap))
    alias_method :__mkst_orig_createMinimap, :createMinimap
  end

  def createMinimap(mapid)
    if defined?(MakerStudio) && MakerStudio::ENABLED
      result = MakerStudio.build_minimap(mapid)
      return result if result && !result.disposed?
    end
    # respond_to?(:sym, true) would be cleaner but is not Ruby-1.8-safe (RGSS),
    # and the alias is a PRIVATE method so 1-arg respond_to? returns false —
    # query Object's method table directly (checks ancestors).
    if Object.private_method_defined?(:__mkst_orig_createMinimap) ||
       Object.method_defined?(:__mkst_orig_createMinimap)
      return __mkst_orig_createMinimap(mapid)
    end
    # No stock implementation to fall back to (shouldn't happen).
    MakerStudio.build_minimap(mapid) || Bitmap.new(32, 32)
  end
end


###############################################################################
# >>> 002_Integration/009_LiveReload.rb
###############################################################################
#===============================================================================
# MakerStudio - Live map reload
#
# The editor drops a sentinel file after every successful map save. While
# playtesting in debug, the running game notices it and re-applies the map in
# place — the same reload the "Reload Map Data" debug command performs, minus
# the confirmation message — so an edit is visible without leaving the map.
#
# Cost is one File.mtime per second, and only in $DEBUG: the file is stat'ed,
# never read, until its timestamp actually moves.
#===============================================================================

module MakerStudio
  # Written by the editor: "<map_id> <epoch_millis>".
  LIVE_RELOAD_FILE = ".maker-studio/.live-reload"

  @live_reload_next_frame = 0
  @live_reload_seen = nil

  # Session override set from the debug menu; nil = follow the setting.
  @live_reload_override = nil

  def self.live_reload_enabled?
    return false unless defined?(ENABLED) && ENABLED
    return @live_reload_override unless @live_reload_override.nil?
    # Deliberately not $DEBUG: RGSS leaves it false for a plain Game.exe run on
    # the older engines, which is where playtesting actually happens. The
    # LIVE_RELOAD setting is the switch; a build without it stays on.
    return LIVE_RELOAD if defined?(LIVE_RELOAD)
    true
  end

  # Flip it for this session only — the setting still decides the next launch.
  # Returns the new state.
  def self.live_reload_toggle
    @live_reload_override = !live_reload_enabled?
    # A reload queued while it was off is not news; start from what is on disk.
    @live_reload_seen = nil unless @live_reload_override
    @live_reload_override
  end

  def self.live_reload_state_text
    live_reload_enabled? ? "ON" : "OFF"
  end

  # Polled from Scene_Map#update. Returns true when a reload was applied.
  def self.check_live_reload
    return false unless live_reload_enabled?
    return false if Graphics.frame_count < @live_reload_next_frame
    # One check a second, whatever the frame rate the build runs at.
    rate = (Graphics.frame_rate rescue 40)
    rate = 40 if !rate.is_a?(Integer) || rate <= 0
    @live_reload_next_frame = Graphics.frame_count + rate

    return false unless File.file?(LIVE_RELOAD_FILE)
    stamp = (File.mtime(LIVE_RELOAD_FILE).to_f rescue nil)
    return false if stamp.nil? || stamp == @live_reload_seen

    first_sighting = @live_reload_seen.nil?
    @live_reload_seen = stamp
    # A sentinel written before this session started describes a save already on
    # disk — the map was loaded from it. Nothing to re-apply.
    return false if first_sighting

    # 0 means "whatever map is loaded": a tileset, database or map-tree edit
    # is not tied to one map, so it applies wherever the player is standing.
    map_id = (File.read(LIVE_RELOAD_FILE).to_s.split(" ").first.to_i rescue 0)
    return false unless $game_map
    return false unless map_id == 0 || map_id == $game_map.map_id
    map_id = $game_map.map_id

    clear_all_caches if respond_to?(:clear_all_caches)
    MakerStudio::TileEffects.clear_cache if defined?(MakerStudio::TileEffects)
    pbRefreshLiveMapData(map_id)
    true
  end
end

#-------------------------------------------------------------------------------
# Poll at the top of the frame, the same safe point map versioning swaps at:
# before the interpreter, the player and the map update. Pattern A (alias once,
# def unconditionally so an mkxp soft-reset re-applies the override).
#-------------------------------------------------------------------------------
class Scene_Map
  unless method_defined?(:__mkst_live__update) || private_method_defined?(:__mkst_live__update)
    alias_method :__mkst_live__update, :update
  end
  def update(*args)
    MakerStudio.check_live_reload
    __mkst_live__update(*args)
  end
end


###############################################################################
# >>> 002_Integration/010_WaitForMove.rb
###############################################################################
#===============================================================================
# MakerStudio - Wait for Move's Completion, scoped to this event
#
# Stock command 210 takes no parameters and sets @move_route_waiting, which the
# interpreter clears only once NO character on the map is forcing a move route.
# Two events running their own routes therefore wait for each other: an event
# that just wants to wait for what it started stalls until every other route on
# the map has finished.
#
# Maker Studio optionally stores a target in @parameters[0]:
#
#   absent / -2 (WAIT_TARGET_ANY)  every character — RPG Maker's own behaviour,
#                                  and the default
#             0                    the move routes THIS event set, whoever they
#                                  moved (its own movement is not the point: an
#                                  event that sends the player somewhere is
#                                  standing still itself)
#             N                    the route this event set on event N
#
# -3 was a separate "routes this event set" option before it merged into 0, and
# -1 (the player) was selectable; both are still accepted so older maps behave.
#
# A map saved with a target still runs without this plugin: RMXP ignores the
# extra parameter and waits for everyone, which is the old behaviour.
#
# Returning false from a command handler is the engine's own "not yet" idiom
# (command_101 does it while a message is up): @index is left alone, so the same
# command runs again next frame.
#===============================================================================

module MakerStudio
  WAIT_TARGET_ANY = -2
  WAIT_TARGET_THIS_EVENT = 0
end

class Interpreter
  # Characters this interpreter has sent on a forced route since its last wait.
  def ms_forced_route_targets
    @ms_forced_route_targets ||= []
  end

  def ms_character_by_id(id)
    return $game_player if id == -1
    return nil if id.nil? || id <= 0
    return nil unless $game_map && $game_map.events
    $game_map.events[id]
  end

  # Is anything this event sent moving still moving? `only` narrows it to one id.
  def ms_own_routes_moving?(only = nil)
    ms_forced_route_targets.each do |id|
      next if only && id != only
      character = ms_character_by_id(id)
      return true if character && character.move_route_forcing
    end
    false
  end

  unless method_defined?(:__mkst_wait__command_209) || private_method_defined?(:__mkst_wait__command_209)
    alias_method :__mkst_wait__command_209, :command_209
  end
  def command_209(*args)
    result = __mkst_wait__command_209(*args)
    target = @parameters[0]
    ms_forced_route_targets << ((target == 0) ? @event_id : target) if target.is_a?(Integer)
    result
  end

  def command_210
    return true if $game_temp.in_battle

    target = @parameters[0]
    unless target.is_a?(Integer) && target != MakerStudio::WAIT_TARGET_ANY
      @move_route_waiting = true
      return true
    end

    target = MakerStudio::WAIT_TARGET_THIS_EVENT if target == -3
    if target == MakerStudio::WAIT_TARGET_THIS_EVENT
      return false if ms_own_routes_moving?
      ms_forced_route_targets.clear
      return true
    end

    return false if ms_own_routes_moving?(target)
    ms_forced_route_targets.delete(target)
    true
  end
end


###############################################################################
# >>> 002_Integration/011_EventExtensions.rb
###############################################################################
#===============================================================================
# MakerStudio - Event Editor Extensions
# Runtime support for Maker Studio-only event page fields that have no
# native RGSS equivalent (switch negate, Block, Always on Bottom, and the
# @ms_condition_tree advanced-conditions blob). See the PE21 build's header
# for the full rationale; this file is the same logic against the Essentials
# 17.1 core.
#
# Game_Event#refresh is an alias (NOT a full copy) that temporarily patches
# each page's condition objects so the base's own page-picking loop respects
# negate / condition-tree. This composes with ANY other script that also
# aliases refresh (Events Utilities, custom event systems, etc.) — the previous
# refresh runs inside ours with patched conditions, so its page-picking AND its
# post-processing (comment parsing, etc.) all execute against the right page.
#
# The patching is needed because negate flips the comparison INSIDE the loop's
# `next if` — an alias that just called the original would pick the wrong page
# whenever a page uses negate. Instead we rewrite each condition's switch_valid
# / switch_id / self_switch_ch in-place so the original loop's own logic yields
# the MS-correct result, then restore in `ensure`.
# condition tree's variable branch reads $game_variables directly.
#
# RGSS1 (Ruby 1.8): no leading-dot line continuations here.
#===============================================================================
class RPG::Event::Page::Condition
  attr_accessor :switch1_negate      # true: page requires Switch 1 OFF instead of ON
  attr_accessor :switch2_negate      # true: page requires Switch 2 OFF instead of ON
  attr_accessor :self_switch_negate  # true: page requires Self Switch OFF instead of ON
end

class RPG::Event::Page
  attr_accessor :block   # true: page is always impassable, ignoring tile passage/Through
end

class Game_Character
  def block
    @block.nil? ? false : @block
  end
  attr_writer :block
end

class Game_Event
  # Recursively evaluates one @ms_condition_tree node. Mirrors evalNode in the
  # editor's sim-conditions.ts — keep both in sync.
  def eval_condition_node(node)
    case node["kind"]
    when "switch"
      switchIsOn?(node["id"]) != !!node["negate"]
    when "variable"
      lt = $game_variables[node["id"]] < node["value"]
      node["negate"] ? lt : !lt
    when "self_switch"
      key = [@map_id, @event.id, node["ch"]]
      ($game_self_switches[key] == true) != !!node["negate"]
    when "group"
      children = node["children"] || []
      node["op"] == "or" ? children.any? { |c| eval_condition_node(c) } : children.all? { |c| eval_condition_node(c) }
    else
      true
    end
  end

  MS_SKIP_SWITCH = 0   # switch ID 0 is never used in RMXP -> always off

  unless method_defined?(:__mkst_evtext_refresh)
    alias_method :__mkst_evtext_refresh, :refresh
  end

  def refresh
    patches = []   # [condition, attr, old_val]

    unless @erased
      @event.pages.each do |page|
        c = page.condition

        # switch1 negate
        if c.switch1_valid && c.instance_variable_get(:@switch1_negate)
          if switchIsOn?(c.switch1_id)
            patches << [c, :switch1_id, c.switch1_id]
            c.switch1_id = MS_SKIP_SWITCH
          else
            patches << [c, :switch1_valid, c.switch1_valid]
            c.switch1_valid = false
          end
        end

        # switch2 negate
        if c.switch2_valid && c.instance_variable_get(:@switch2_negate)
          if switchIsOn?(c.switch2_id)
            patches << [c, :switch2_id, c.switch2_id]
            c.switch2_id = MS_SKIP_SWITCH
          else
            patches << [c, :switch2_valid, c.switch2_valid]
            c.switch2_valid = false
          end
        end

        # self_switch negate
        if c.self_switch_valid && c.instance_variable_get(:@self_switch_negate)
          key = [@map_id, @event.id, c.self_switch_ch]
          if $game_self_switches[key] == true
            patches << [c, :self_switch_valid, c.self_switch_valid]
            c.self_switch_valid = true
            patches << [c, :self_switch_ch, c.self_switch_ch]
            c.self_switch_ch = "Z"
          else
            patches << [c, :self_switch_valid, c.self_switch_valid]
            c.self_switch_valid = false
          end
        end

        # condition tree: if it fails, force the page to be skipped
        tree = c.instance_variable_get(:@ms_condition_tree)
        if tree && !eval_condition_node(tree)
          unless c.switch1_valid && c.switch1_id == MS_SKIP_SWITCH
            patches << [c, :switch1_valid, c.switch1_valid]
            c.switch1_valid = true
            patches << [c, :switch1_id, c.switch1_id]
            c.switch1_id = MS_SKIP_SWITCH
          end
        end
      end
    end

    __mkst_evtext_refresh   # base + any chained alias (Events Utilities, ...)

    # MS-only page fields the base refresh doesn't set
    @block = @page ? !!@page.instance_variable_get(:@block) : false

  ensure
    patches.each { |c, attr, val| c.send("#{attr}=", val) }
  end
end

class Game_Map
  unless method_defined?(:__mkst_evtext__passable?)
    alias_method :__mkst_evtext__passable?, :passable?
  end

  # Essentials 17.1 has no at_coordinate?, so match the core's position check.
  def passable?(x, y, d, self_event = nil)
    return false if !valid?(x, y)
    events.each_value do |event|
      next if event == self_event
      next if !(event.x == x && event.y == y)
      return false if event.block
    end
    __mkst_evtext__passable?(x, y, d, self_event)
  end
end

#===============================================================================
# Always on Bottom — mirror of always_on_top (z = ALWAYS_ON_BOTTOM_Z, above
# the ground band 0/2 and the map's shadows 1). always_on_top wins when both
# are set.
#===============================================================================
module MakerStudio
  ALWAYS_ON_BOTTOM_Z = 3 unless defined?(ALWAYS_ON_BOTTOM_Z)
end

class Game_Event
  def ms_always_on_bottom?
    return false if @always_on_top || @page.nil?
    @page.instance_variable_get(:@always_on_bottom) ? true : false
  end

  unless method_defined?(:__mkst_evtext__screen_z)
    alias_method :__mkst_evtext__screen_z, :screen_z
  end
  def screen_z(*args)
    return MakerStudio::ALWAYS_ON_BOTTOM_Z if ms_always_on_bottom?
    __mkst_evtext__screen_z(*args)
  end
end


###############################################################################
# >>> 002_Integration/012_GraphicRegion.rb
###############################################################################
#===============================================================================
# MakerStudio - Graphic Region (partial graphics)
#
# Lets a graphic use only PART of its image file — the tiles picked off a
# tileset in Maker Studio's graphic picker. That is the point of the feature:
# giving an event a tile out of a tileset, which RPG Maker can only do through
# @tile_id (map tilesets, current map only).
#
# Nothing here knows about tiles. The region is a plain pixel rect; the editor
# is what constrains it to whole tiles, so this file stays one blt.
#
# The region is four numbers (x, y, w, h) in source-image pixels. w or h of 0
# means "whole image", which is what every graphic authored without Maker Studio
# reads as — so this plugin changes nothing until a region is actually set.
#
# Where the numbers live, and why they are invisible to vanilla RGSS:
#
#   event page graphic  @src_x/@src_y/@src_w/@src_h on RPG::Event::Page::Graphic
#                       (extra ivars, the same trick 007_CustomSheetGrid uses)
#   move route 41       @parameters[4..7]  (RMXP reads 0..3)
#   Show Picture 231    @parameters[10..13] (RMXP reads 0..9)
#
# A map saved with regions therefore still runs without this plugin: the extra
# ivars and parameters are ignored and the whole image is drawn.
#
# The region REPLACES the image everywhere downstream — the sheet grid from
# 007_CustomSheetGrid divides the region, not the file — so one tile with a 1x1
# sheet grid is a static sprite, and a 3x4 block of tiles still animates. The
# editor sets that grid from the tile selection, so both come out right.
#===============================================================================

module MakerStudio
  # Rebuilt each frame: plugins write @character_name directly, so no hook sees every change.
  def self.region_events(events)
    if @region_events_frame != Graphics.frame_count
      @region_events_frame = Graphics.frame_count
      @region_events = {}
    end
    @region_events[[events.object_id, events.size]] ||= events.values.select { |event| region_tile(event) }
  end

  def self.region_tile(event)
    name = event && (event.instance_variable_get(:@ms_region_name) || event.instance_variable_get(:@character_name))
    return nil unless name.to_s[0, 12] == "../Tilesets/"
    rect = character_src_rect(event)
    return nil unless rect && rect[2] == 32 && rect[3] == 32
    x, y = rect
    name = name.sub("../Tilesets/", "")
    # Live reload and map versioning swap $data_tilesets for fresh objects;
    # a cache of the old ones would keep pre-reload passages.
    unless @region_tilesets_source.equal?($data_tilesets)
      @region_tilesets = {}
      @ms_region_tileset_columns = {}
      @region_tilesets_source = $data_tilesets
    end
    event_map = event.instance_variable_get(:@map)
    tileset = event_map if event_map && event_map.tileset_name == name
    unless tileset || @region_tilesets.has_key?(name)
      tileset = $data_tilesets.find { |candidate| candidate && candidate.tileset_name == name }
      @region_tilesets[name] = tileset
    end
    tileset ||= @region_tilesets[name]
    return nil unless tileset
    columns = @ms_region_tileset_columns[name]
    if !columns
      bitmap = RPG::Cache.tileset(name) if defined?(RPG::Cache) && RPG::Cache.respond_to?(:tileset)
      columns = @ms_region_tileset_columns[name] = bitmap ? [bitmap.width / 32, 1].max : 8
      bitmap.dispose if bitmap
    end
    return nil if x / 32 >= columns
    [tileset, 384 + (y / 32) * columns + x / 32]
  end

  # [x, y, w, h] or nil. A region set by a move route (41) wins over the page's,
  # so a route can re-cut the same sheet; Game_Event#refresh drops it below.
  def self.character_src_rect(character)
    return nil if character.nil?
    r = character.instance_variable_get(:@ms_src_rect)
    return r if r
    return nil unless character.is_a?(Game_Event)
    page = character.instance_variable_get(:@page)
    graphic = page && page.graphic
    return nil unless graphic
    src_rect_ivars(graphic)
  end

  # The four ivars off any object, or nil when they say "whole image".
  def self.src_rect_ivars(obj)
    w = obj.instance_variable_get(:@src_w).to_i
    h = obj.instance_variable_get(:@src_h).to_i
    return nil if w <= 0 || h <= 0
    [obj.instance_variable_get(:@src_x).to_i, obj.instance_variable_get(:@src_y).to_i, w, h]
  end

  # Four command parameters, or nil. Missing/short parameter arrays (a map
  # written by RMXP itself) read as "whole image".
  def self.src_rect_params(params, at)
    return nil if params.nil?
    w = params[at + 2].to_i
    h = params[at + 3].to_i
    return nil if w <= 0 || h <= 0
    [params[at].to_i, params[at + 1].to_i, w, h]
  end

  # A fresh Bitmap holding just the region. Clamped to the source, so a region
  # left over from a larger version of the file still draws something.
  def self.cropped_bitmap(src, rect)
    x, y, w, h = rect
    x = 0 if x < 0
    y = 0 if y < 0
    x = src.width - 1 if x >= src.width
    y = src.height - 1 if y >= src.height
    w = src.width - x if w > src.width - x
    h = src.height - y if h > src.height - y
    w = 1 if w < 1
    h = 1 if h < 1
    out = Bitmap.new(w, h)
    out.blt(0, 0, src, Rect.new(x, y, w, h))
    out
  end
end

class Game_Character
  if method_defined?(:passableEx?)
    alias __mkst__region_passableEx passableEx? unless method_defined?(:__mkst__region_passableEx)

    def passableEx?(x, y, d, strict = false)
      hidden = []
      map = respond_to?(:map) ? self.map : $game_map
      new_x = x + (d == 6 ? 1 : d == 4 ? -1 : 0)
      new_y = y + (d == 2 ? 1 : d == 8 ? -1 : 0)
      # A script loaded after this one may replace Game_Map#passable?, dropping
      # Block and tile-graphic passage.
      unless @through
        bit = (1 << ((10 - d) / 2 - 1)) & 0x0f
        return false if map.events.values.any? { |e| e != self && e.x == new_x && e.y == new_y && e.block }
        return false if map.send(:ms_event_tile_passable, new_x, new_y, bit, self, strict) == false
      end
      events = map.events.values.select do |event|
        !event.through && event.x == new_x && event.y == new_y && MakerStudio.region_tile(event)
      end
      events << self if MakerStudio.region_tile(self) && !events.include?(self)
      events.each do |event|
        name = event.character_name
        region_name = event.instance_variable_get(:@ms_region_name)
        hidden << [event, name, region_name]
        event.instance_variable_set(:@ms_region_name, name) unless region_name
        event.instance_variable_set(:@character_name, "")
      end
      __mkst__region_passableEx(x, y, d, strict)
    ensure
      hidden.each do |event, name, region_name|
        event.instance_variable_set(:@character_name, name)
        event.instance_variable_set(:@ms_region_name, region_name)
      end
    end
  end
end

#===============================================================================
# Characters (event page graphics + move route "Change Graphic").
#
# The region is applied by replacing @charbitmap — the SOURCE the base class
# reads every frame — not self.bitmap. PE21's update_bitmap reassigns
# self.bitmap = @charbitmap.bitmap on every update; fighting that by overwriting
# self.bitmap AFTER update leaves one frame where @cw/@ch (still full-file
# dimensions) made update_charset_frame point src_rect at the wrong cell, so the
# whole tileset flashed through. Once @charbitmap IS the crop, the base's own
# update_bitmap / update_charset_frame / src_rect logic produces the right
# result every frame with zero fighting. The hook still runs every update, but
# only does work when the crop actually changes.
#===============================================================================
class Sprite_Character
  unless method_defined?(:__mkst__region_update)
    alias __mkst__region_update update
  end

  unless method_defined?(:__mkst__region_bitmap_set)
    alias __mkst__region_bitmap_set bitmap=
  end

  # A mega surface cannot reach Sprite#bitmap=, so bind its selected region
  # first. ms_region_refresh adopts this crop after the base update.
  def bitmap=(bmp)
    rect = MakerStudio.character_src_rect(@character)
    old_crop = nil
    if bmp && rect && bmp.respond_to?(:mega?) && bmp.mega?
      key = "#{bmp.object_id}|#{rect.join(',')}"
      unless key == @ms_pending_crop_key
        old_crop = @ms_pending_crop_bitmap
        @ms_pending_crop_bitmap = MakerStudio.cropped_bitmap(bmp, rect)
        @ms_pending_crop_key = key
      end
      @ms_pending_crop_source = bmp
      @ms_pending_crop_rect = rect
      bmp = @ms_pending_crop_bitmap
    end
    result = __mkst__region_bitmap_set(bmp)
    old_crop.dispose if old_crop && !old_crop.equal?(bmp) && !old_crop.disposed?
    result
  end

  def update
    __mkst__region_update
    ms_region_refresh
  end

  def ms_region_refresh
    char = @character
    return if char.nil?
    return if char.respond_to?(:tile_id) && char.tile_id.to_i >= 384

    # refresh_graphic replaced @charbitmap under us (name/hue changed) —
    # our saved original and crop are stale, start fresh.
    if @ms_crop_bitmap && !@charbitmap.equal?(@ms_crop_bitmap)
      old_crop = @ms_crop_bitmap
      @ms_original_charbitmap = nil
      @ms_crop_bitmap = nil
      @ms_region_key = nil
      old_crop.dispose if old_crop && !old_crop.equal?(self.bitmap) && !old_crop.disposed?
    end

    rect = MakerStudio.character_src_rect(char)

    # No crop: restore the original charbitmap if we had replaced it.
    if rect.nil?
      if @ms_original_charbitmap
        @charbitmap = @ms_original_charbitmap
        @charbitmapAnimated = @ms_original_animated
        @ms_original_charbitmap = nil
        @ms_crop_bitmap.dispose if @ms_crop_bitmap
        @ms_crop_bitmap = nil
        @ms_region_key = nil
        @character_name = nil   # force refresh_graphic to reload
      end
      return
    end

    return if @charbitmap.nil?

    # Source bitmap to crop from: the original (pre-crop) if we saved one,
    # else the current @charbitmap (first crop of this graphic).
    source = @ms_original_charbitmap || @charbitmap
    source_bmp = source.respond_to?(:bitmap) ? source.bitmap : source
    return if source_bmp.nil? || source_bmp.disposed?

    key = "#{source_bmp.object_id}|#{rect.join(',')}"
    return if key == @ms_region_key

    @ms_region_key = key

    # Save original on first crop of this graphic.
    unless @ms_original_charbitmap
      @ms_original_charbitmap = @charbitmap
      @ms_original_animated = @charbitmapAnimated
    end

    old_crop = @ms_crop_bitmap
    if @ms_pending_crop_source.equal?(source_bmp) && @ms_pending_crop_rect == rect &&
       @ms_pending_crop_bitmap
      @ms_crop_bitmap = @ms_pending_crop_bitmap
      @ms_pending_crop_bitmap = nil
      @ms_pending_crop_key = nil
      @ms_pending_crop_source = nil
      @ms_pending_crop_rect = nil
    else
      @ms_crop_bitmap = MakerStudio.cropped_bitmap(source_bmp, rect)
    end

    # Replace @charbitmap so the base's own update_bitmap, update_charset_frame
    # and src_rect logic all operate on the crop every frame.
    @charbitmap = @ms_crop_bitmap
    @charbitmapAnimated = false
    self.bitmap = @ms_crop_bitmap
    old_crop.dispose if old_crop && !old_crop.equal?(@ms_crop_bitmap) && !old_crop.disposed?

    cols, rows = MakerStudio.character_sheet_grid(char)
    cols = 1 if cols < 1
    rows = 1 if rows < 1
    @cw = @ms_crop_bitmap.width / cols
    @ch = @ms_crop_bitmap.height / rows
    @cw = 1 if @cw < 1
    @ch = 1 if @ch < 1
    self.ox = @cw / 2
    char.sprite_size = [@cw, @ch] if char.respond_to?(:sprite_size=)

    # update_charset_frame already ran this frame with the old @cw/@ch; redo
    # src_rect so the first frame after a crop change is correct.
    row = (char.direction - 2) / 2
    row = rows - 1 if row > rows - 1
    row = 0 if row < 0
    col = char.pattern.to_i
    col = cols - 1 if col > cols - 1
    col = 0 if col < 0
    self.src_rect.set(col * @cw, row * @ch, @cw, @ch)
  end
end

#===============================================================================
# Move route "Change Graphic" (code 41): read the region out of the command
# before the engine runs it. Peeking beats re-implementing the command — the
# base keeps full control of name/hue/direction/pattern.
#===============================================================================
class Game_Character
  if method_defined?(:update_move_route) || private_method_defined?(:update_move_route)
    unless method_defined?(:__mkst__region_update_move_route) ||
           private_method_defined?(:__mkst__region_update_move_route)
      alias __mkst__region_update_move_route update_move_route
    end

    def update_move_route
      route = @move_route
      if route && @move_route_index && @move_route_index < route.list.size
        command = route.list[@move_route_index]
        if command && command.code == 41
          # Always written, so switching to an uncropped graphic clears the
          # region the page (or an earlier command) had set.
          @ms_src_rect = MakerStudio.src_rect_params(command.parameters, 4)
        end
      end
      __mkst__region_update_move_route
    end
  end
end

# A page change re-reads the graphic from the page, so a region a move route
# left behind must not outlive it.
class Game_Event
  unless method_defined?(:__mkst__region_refresh)
    alias __mkst__region_refresh refresh
  end

  def refresh
    @ms_src_rect = nil
    __mkst__region_refresh
  end

  # The engine only triggers same-cell touch events with an empty name; a region
  # tile is a tile event, so its own passage decides, as for @tile_id events.
  if method_defined?(:over_trigger?)
    alias __mkst_region_over_trigger over_trigger? unless method_defined?(:__mkst_region_over_trigger)
    def over_trigger?
      return __mkst_region_over_trigger unless MakerStudio.region_tile(self)
      name = @character_name
      region_name = @ms_region_name
      # The engine tests this cell's passage here; region_tile still needs the name.
      @ms_region_name = name unless region_name
      @character_name = ""
      __mkst_region_over_trigger
    ensure
      if name
        @character_name = name
        @ms_region_name = region_name
      end
    end
  end

  if method_defined?(:screen_z)
    alias __mkst_region_screen_z screen_z unless method_defined?(:__mkst_region_screen_z)
    def screen_z(*args)
      return 999 if @always_on_top
      return MakerStudio::ALWAYS_ON_BOTTOM_Z if respond_to?(:ms_always_on_bottom?) && ms_always_on_bottom?
      tile = MakerStudio.region_tile(self)
      # A tile below the rows its tileset tables cover has no priority, and the engine raises on it.
      tile ||= [self.map, @tile_id] if @tile_id > 0 && self.map.priorities[@tile_id].nil?
      return __mkst_region_screen_z(*args) unless tile
      tileset, tile_id = tile
      priority = tileset.priorities[tile_id] || 0
      # Floor sits under every character and the shadow sprites plugins draw at screen_z - 1.
      return MakerStudio::ALWAYS_ON_BOTTOM_Z if priority == 0
      (@real_y - self.map.display_y + 3) / 4 + 32 + priority * 32
    end
  end

  if method_defined?(:bush_depth)
    alias __mkst_region_bush_depth bush_depth unless method_defined?(:__mkst_region_bush_depth)
    def bush_depth
      return 0 if MakerStudio.region_tile(self)
      __mkst_region_bush_depth
    end
  end
end

#===============================================================================
# Show Picture (231). The region rides past RMXP's ten parameters and is stashed
# on the Game_Picture; Sprite_Picture cuts the bitmap the same way characters
# are cut, so origin, zoom and rotation all measure from the region.
#===============================================================================
if defined?(Interpreter) && (Interpreter.method_defined?(:command_231) ||
                             Interpreter.private_method_defined?(:command_231))
class Interpreter
  unless method_defined?(:__mkst__region_command_231) ||
         private_method_defined?(:__mkst__region_command_231)
    alias __mkst__region_command_231 command_231
  end

  def command_231
    result = __mkst__region_command_231
    begin
      number = @parameters[0] + (@event_id > 0 ? 50 : 0)
      picture = $game_screen && $game_screen.pictures[number]
      if picture
        picture.instance_variable_set(:@ms_src_rect,
          MakerStudio.src_rect_params(@parameters, 10))
      end
    rescue StandardError
      # A base with its own picture bookkeeping just gets the whole image.
    end
    result
  end
end
end

if defined?(Sprite_Picture) && Sprite_Picture.method_defined?(:update)
class Sprite_Picture
  unless method_defined?(:__mkst__region_update)
    alias __mkst__region_update update
  end

  def update
    __mkst__region_update
    ms_region_refresh
  end

  def ms_region_refresh
    return if @picture.nil?
    rect = @picture.instance_variable_get(:@ms_src_rect)
    if rect.nil?
      @ms_region_key = nil
      @ms_region_source = nil
      @ms_region_bitmap = nil
      return
    end
    current = self.bitmap
    return if current.nil? || current.disposed?
    source = current.equal?(@ms_region_bitmap) ? @ms_region_source : current
    return if source.nil? || source.disposed?

    key = "#{source.object_id}|#{rect.join(',')}"
    if key != @ms_region_key
      @ms_region_key = key
      @ms_region_source = source
      stale = @ms_region_bitmap
      @ms_region_bitmap = MakerStudio.cropped_bitmap(source, rect)
      self.bitmap = @ms_region_bitmap
      stale.dispose if stale && !stale.disposed?
    elsif !current.equal?(@ms_region_bitmap)
      self.bitmap = @ms_region_bitmap
    else
      return
    end

    # The base centred on the whole image; the region is the image now.
    if @picture.origin == 0
      self.ox = 0
      self.oy = 0
    else
      self.ox = @ms_region_bitmap.width / 2
      self.oy = @ms_region_bitmap.height / 2
    end
  end
end
end

# PE's tile-event cache addresses the source sheet before sprite binding.
ms_tile_cache = nil
if defined?(BitmapCache) && BitmapCache.respond_to?(:tileEx)
  ms_tile_cache = BitmapCache
elsif defined?(RPG::Cache) && RPG::Cache.respond_to?(:tileEx)
  ms_tile_cache = RPG::Cache
end
if ms_tile_cache && defined?(BitmapWrapper)
  class << ms_tile_cache
    unless method_defined?(:ms_classic_tile_ex)
      alias ms_classic_tile_ex tileEx
    end

    def tileEx(filename, tile_id, hue, *dimensions)
      return ms_classic_tile_ex(filename, tile_id, hue, *dimensions) { |name| yield(name) } if tile_id < 384
      width = dimensions[0] || 1
      height = dimensions[1] || 1
      key = dimensions.empty? ? [filename, tile_id, hue] : [filename, tile_id, hue, width, height]
      bitmap = fromCache(key)
      if bitmap
        bitmap.addRef
        return bitmap
      end
      source = yield(filename)
      begin
        columns = [source.width / 32, 1].max
        index = tile_id - 384
        x = (index % columns) * 32
        y = (index / columns - height + 1) * 32
        bitmap = BitmapWrapper.new(width * 32, height * 32)
        bitmap.blt(0, 0, source, Rect.new(x, y, width * 32, height * 32))
      ensure
        source.dispose
      end
      bitmap.hue_change(hue) if hue != 0
      @cache[key] = bitmap
    end
  end
end
