#===============================================================================
# MakerStudio - Game Map Override
# Patches Game_Map collision and terrain methods to include extended layers.
# The each_extended_tile_at helper is defined in 002_RendererOverride.rb
# and iterates all cached maps' extended data.
#
# Now also checks native layer properties for extra autotiles and cross-tileset
# tiles. Scan order is top-down: extended layers, then native layers [2,1,0].
# A priority-0 tile settles passability after its passage check.
#
# Cross-tileset tiles: use that tileset's passages/priorities/terrain_tags.
# Extra autotiles: use per-tile passage/priority/terrain_tag from tile_data,
#   falling back to tileset lookup by autotile name, then expanded_autotiles.
#
# Terrain-based passability mirrors native playerPassable? logic exactly:
#   - bridge terrain: skip if not on bridge; use passage check if on bridge
#   - can_surf (Water/etc.): passable if $PokemonGlobal.surfing, blocked otherwise
#   - must_walk / must_walk_or_run (TallGrass/Ice): blocks cycling
#   - deep_bush terrain (TallGrass): deepBush? returns true automatically
#
# passable? note: for the player, native passable? delegates to playerPassable?
# (which is also patched). To avoid double-checking extended layers, passable?
# skips the extended loop when self_event == $game_player.
#===============================================================================
module MakerStudio
  # Terrain id of a placed tile: the user's per-tile override, else the tileset table's.
  def self.terrain_id(terrain_tags, tile_id, tile_data)
    override = tile_data && tile_data["terrain_tag_override"]
    override ? override.to_i : terrain_tags[tile_id]
  end
end

class Game_Map
  def ms_event_tile_passable(x, y, bit, self_event, strict)
    return nil unless @events
    @events.each_value do |event|
      next if event == self_event || !event.at_coordinate?(x, y) || event.through
      tile_id = event.tile_id
      region = MakerStudio.region_tile(event)
      next if !region && (strict ? tile_id < 0 : tile_id <= 0)
      tileset, tile_id = region if region
      passages = region ? tileset.passages : @passages
      priorities = region ? tileset.priorities : @priorities
      terrain_tags = region ? tileset.terrain_tags : @terrain_tags
      terrain = GameData::TerrainTag.try_get(terrain_tags[tile_id])
      passage = passages[tile_id] || 0
      if region && !strict && self_event == $game_player
        terrain = terrain.id == :None ? GameData::TerrainTag.try_get(terrain_tag(x, y, true)) : terrain
        next if terrain.bridge && $PokemonGlobal.bridge == 0
        return true if $PokemonGlobal.surfing && terrain.can_surf && !terrain.waterfall
        return false if $PokemonGlobal.bicycle && (terrain.must_walk || terrain.must_walk_or_run)
        return (passage & bit == 0 && passage & 0x0f != 0x0f) if terrain.bridge && $PokemonGlobal.bridge > 0
      end
      next if !strict && terrain.ignore_passability
      return false if strict ? (passage & 0x0f != 0) : (passage & bit != 0 || passage & 0x0f == 0x0f)
      return true if priorities[tile_id] == 0
    end
    nil
  end
  private :ms_event_tile_passable

  def ms_each_region_event_tile(x, y)
    return unless @events
    MakerStudio.region_events(@events).each do |event|
      next unless event.at_coordinate?(x, y)
      tile = MakerStudio.region_tile(event)
      yield tile[0], tile[1] if tile
    end
  end
  private :ms_each_region_event_tile

  #---------------------------------------------------------------------------
  # Resolve passage/priority/terrain for an extra autotile from tile_data.
  # Falls back to expanded_autotiles, then any tileset that includes this
  # autotile in its autotile_names array.
  # Returns [passage, priority, terrain_tag] or nil if unknown.
  #---------------------------------------------------------------------------
  def resolve_extra_autotile_data(tile_data)
    resolved = ms_extra_autotile_table_data(tile_data)
    return nil unless resolved
    pri = tile_data["priority_override"]
    tt = tile_data["terrain_tag_override"]
    [resolved[0], pri ? pri.to_i : resolved[1], tt ? tt.to_i : resolved[2]]
  end
  private :resolve_extra_autotile_data

  def ms_extra_autotile_table_data(tile_data)
    passage = tile_data["passage"]
    if passage
      return [passage.to_i, (tile_data["priority"] || 0).to_i, (tile_data["terrain_tag"] || 0).to_i]
    end
    # Fallback: check if this autotile appears in any tileset
    auto_name = tile_data["autotile_name"]
    return nil unless auto_name
    if tile_data["tileset_id"]
      source_id = tile_data["tileset_id"].to_i
      entry = MakerStudio::DataStore.get_expanded_autotile(auto_name, source_id)
      return [entry["passage"].to_i, entry["priority"].to_i, entry["terrain_tag"].to_i] if entry
      ts = $data_tilesets[source_id]
      return nil unless ts && ts.autotile_names
      idx = ts.autotile_names.index(auto_name)
      return nil unless idx
      base = (idx + 1) * 48
      return [ts.passages[base] || 0, ts.priorities[base] || 0, ts.terrain_tags[base] || 0]
    end
    # Check expanded_autotiles config first
    entry = MakerStudio::DataStore.get_expanded_autotile(auto_name)
    if entry
      return [entry["passage"].to_i, entry["priority"].to_i, entry["terrain_tag"].to_i]
    end
    # Check current map's tileset native autotile slots, then all tilesets
    if @map && @map.respond_to?(:autotile_names) && @map.autotile_names
      idx = @map.autotile_names.index(auto_name)
      if idx
        base = (idx + 1) * 48
        return [@passages[base] || 0, @priorities[base] || 0, @terrain_tags[base] || 0]
      end
    end
    if $data_tilesets
      $data_tilesets.each do |ts|
        next unless ts && ts.autotile_names
        idx = ts.autotile_names.index(auto_name)
        next unless idx
        base = (idx + 1) * 48
        return [ts.passages[base] || 0, ts.priorities[base] || 0, ts.terrain_tags[base] || 0]
      end
    end
    return nil
  end
  private :ms_extra_autotile_table_data

  #---------------------------------------------------------------------------
  # Get the terrain for an extended tile.
  # For extra autotiles: checks tile_data["terrain_tag"] directly first
  # (set via editor GamePropertiesPopup), then falls back to tileset lookup.
  # Returns a GameData::TerrainTag or nil if completely unknown.
  #---------------------------------------------------------------------------
  def extended_tile_terrain(tile_id, tile_data)
    return nil unless tile_data
    if tile_data["autotile_name"]
      # Direct check: editor-set terrain_tag (independent of passage)
      tt = tile_data["terrain_tag_override"] || tile_data["terrain_tag"]
      return GameData::TerrainTag.try_get(tt.to_i) if tt && tt.to_i != 0
      # Fall back to tileset / expanded_autotiles lookup
      resolved = resolve_extra_autotile_data(tile_data)
      return GameData::TerrainTag.try_get(resolved[2]) if resolved
      return nil
    elsif tile_data["tileset_id"]
      ts = $data_tilesets[tile_data["tileset_id"].to_i]
      return ts ? GameData::TerrainTag.try_get(MakerStudio.terrain_id(ts.terrain_tags, tile_id, tile_data)) : nil
    else
      return GameData::TerrainTag.try_get(MakerStudio.terrain_id(@terrain_tags, tile_id, tile_data))
    end
  end

  #---------------------------------------------------------------------------
  # Resolve passage for a tile, checking per-tile override first.
  # Per-tile passage is set at paint time when tile has rotation/flip,
  # so passage direction bits match the tile's visual orientation.
  #---------------------------------------------------------------------------
  def resolve_tile_passage(tid, td, default_passages)
    return td["passage"].to_i if td && td["passage"]
    if td && td["tileset_id"]
      ts = $data_tilesets[td["tileset_id"].to_i]
      return ts ? (ts.passages[tid] || 0) : 0
    end
    return default_passages[tid] || 0
  end
  private :resolve_tile_passage

  #---------------------------------------------------------------------------
  # Does this cell carry a CROSS-TILESET tile on a native layer?
  #
  # Such a tile keeps the FOREIGN tileset's tile id in the map Table, so every
  # engine method that indexes the MAP's own tileset with that id (bush?,
  # deepBush?, counter?) answers about a completely unrelated tile that happens
  # to share the number — e.g. tile 391 is a shop shelf in "Mart interior" but
  # tall grass (passage 0x40) in "Outside", so standing behind the shelf made the
  # player render as if he were in grass (bush depth), fading out his lower half.
  # Those methods must therefore ignore the engine's answer here and resolve the
  # cell against the tileset the tile actually came from.
  #---------------------------------------------------------------------------
  def ms_cross_tileset_cell?(x, y)
    found = false
    MakerStudio.each_native_extra_tile_at(x, y) do |_tile_id, tile_data|
      found = true if tile_data && tile_data["tileset_id"]
    end
    found
  end
  private :ms_cross_tileset_cell?

  # Does a native tile here override its tileset's passage? The engine's
  # bush?/deepBush?/counter? read only the tileset, so they miss it.
  def ms_passage_override_cell?(x, y)
    ext_data = MakerStudio.get_extended_data_for(@map_id)
    native_props = ext_data ? ext_data["nativeProperties"] : nil
    return false unless native_props
    key = "#{x},#{y}"
    native_props.any? { |layer| layer && layer[key] && layer[key]["passage_override_mask"] }
  end
  private :ms_passage_override_cell?

  def resolve_tile_priority(tid, td, default_priorities)
    return td["priority_override"].to_i if td && td["priority_override"]
    return td["priority"].to_i if td && td["priority"]
    if td && td["tileset_id"]
      ts = $data_tilesets[td["tileset_id"].to_i]
      return ts ? (ts.priorities[tid] || 0) : 0
    end
    return default_priorities[tid] || 0
  end
  private :resolve_tile_priority

  #---------------------------------------------------------------------------
  # Resolve terrain_tag for a tile, respecting cross-tileset references.
  # Editor-set tile_data["terrain_tag"] wins, then cross-tileset's table,
  # then map's default terrain_tags. Returns 0 when no source is available.
  #---------------------------------------------------------------------------
  def resolve_tile_terrain_tag(tid, td, default_terrain_tags)
    return td["terrain_tag_override"].to_i if td && td["terrain_tag_override"]
    return td["terrain_tag"].to_i if td && td["terrain_tag"]
    if td && td["tileset_id"]
      ts = $data_tilesets[td["tileset_id"].to_i]
      return ts ? (ts.terrain_tags[tid] || 0) : 0
    end
    return default_terrain_tags ? (default_terrain_tags[tid] || 0) : 0
  end
  private :resolve_tile_terrain_tag

  #---------------------------------------------------------------------------
  # passable?
  #
  # For the player (self_event == $game_player), native passable? delegates to
  # playerPassable? (line: "return playerPassable? if self_event == $game_player").
  # Our patched playerPassable? already handles extended layers. Skip the
  # extended loop here to avoid double-checking and conflicting results.
  #
  # For non-player events, run the original extended passage checks.
  #---------------------------------------------------------------------------
  alias __mkst__passable passable? unless method_defined?(:__mkst__passable)
  def passable?(x, y, dir, self_event = nil)
    return __mkst__passable(x, y, dir, self_event) unless MakerStudio::ENABLED
    event_result = ms_event_tile_passable(x, y, (1 << ((dir / 2) - 1)) & 0x0f, self_event, false)
    return event_result unless event_result.nil?
    # Player delegates to patched playerPassable? (which also handles native extras)
    return playerPassable?(x, y, dir, self_event) if self_event == $game_player
    bit = (1 << ((dir / 2) - 1)) & 0x0f
    # Extended layer tiles
    MakerStudio.each_extended_tile_at(x, y) do |tile_id, tile_data|
      # Extra autotiles: explicit passage data only for non-player events
      if tile_data && tile_data["autotile_name"]
        resolved = resolve_extra_autotile_data(tile_data)
        if resolved
          passage, priority, terrain_tag = resolved
          terrain = GameData::TerrainTag.try_get(terrain_tag)
          next if terrain&.ignore_passability
          return false if passage & bit != 0 || passage & 0x0f == 0x0f
          return true if priority == 0
          next
        end
        next
      end
      # Cross-tileset: use referenced tileset's passage data
      if tile_data && tile_data["tileset_id"]
        ts = $data_tilesets[tile_data["tileset_id"].to_i]
        next unless ts
        terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(ts.terrain_tags, tile_id, tile_data))
        next if terrain&.ignore_passability
        passage = tile_data["passage"] ? tile_data["passage"].to_i : (ts.passages[tile_id] || 0)
        return false if passage & bit != 0 || passage & 0x0f == 0x0f
        return true if resolve_tile_priority(tile_id, tile_data, ts.priorities) == 0
        next
      end
      # Default: map's passage data
      terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(@terrain_tags, tile_id, tile_data))
      next if terrain&.ignore_passability
      passage = tile_data["passage"] ? tile_data["passage"].to_i : (@passages[tile_id] || 0)
      return false if passage & bit != 0 || passage & 0x0f == 0x0f
      return true if resolve_tile_priority(tile_id, tile_data, @priorities) == 0
    end
    # Fallback: native layers with per-layer tileset awareness
    return native_layer_passable(x, y, dir, self_event)
  end

  #---------------------------------------------------------------------------
  # playerPassable?
  #
  # Mirrors every terrain-based check in native playerPassable? for extended
  # layer tiles. Order matches native exactly:
  #   1. bridge  → skip if not on bridge; use passage check if on bridge
  #   2. can_surf (and not waterfall) → allow if surfing, block otherwise
  #   3. bicycle + must_walk / must_walk_or_run → block
  #   4. ignore_passability → skip tile
  #   5. Regular passage bits
  #---------------------------------------------------------------------------
  alias __mkst__playerPassable playerPassable? unless method_defined?(:__mkst__playerPassable)
  def playerPassable?(x, y, dir, self_event = nil)
    return __mkst__playerPassable(x, y, dir, self_event) unless MakerStudio::ENABLED
    bit = (1 << ((dir / 2) - 1)) & 0x0f
    # Extended layer tiles
    MakerStudio.each_extended_tile_at(x, y) do |tile_id, tile_data|
      if tile_data && tile_data["autotile_name"]
        terrain = extended_tile_terrain(tile_id, tile_data)
        if terrain && terrain.id != :None
          # 1. Bridge: skip if not on bridge; passage-check if on bridge
          if terrain.bridge
            if $PokemonGlobal.bridge == 0
              next
            else
              resolved = resolve_extra_autotile_data(tile_data)
              passage_val = resolved ? resolved[0] : 0
              return (passage_val & bit == 0 && passage_val & 0x0f != 0x0f)
            end
          end
          # 2. Surf: allow if surfing (matches native: can_surf && !waterfall)
          if terrain.can_surf && !terrain.waterfall
            return $PokemonGlobal.surfing
          end
          # 3. Cycling restrictions
          if $PokemonGlobal.bicycle && (terrain.must_walk || terrain.must_walk_or_run)
            return false
          end
          # 4. ignore_passability
          next if terrain.ignore_passability
        end
        # 5. Explicit passage data
        resolved = resolve_extra_autotile_data(tile_data)
        if resolved
          passage, priority, terrain_tag = resolved
          terrain2 = GameData::TerrainTag.try_get(terrain_tag)
          next if terrain2&.ignore_passability
          return false if passage & bit != 0 || passage & 0x0f == 0x0f
          return true if priority == 0
          next
        end
        next
      end
      if tile_data && tile_data["tileset_id"]
        ts = $data_tilesets[tile_data["tileset_id"].to_i]
        next unless ts
        terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(ts.terrain_tags, tile_id, tile_data))
        if terrain && terrain.id != :None
          # Bridge
          if terrain.bridge
            if $PokemonGlobal.bridge == 0
              next
            else
              passage = tile_data["passage"] ? tile_data["passage"].to_i : (ts.passages[tile_id] || 0)
              return (passage & bit == 0 && passage & 0x0f != 0x0f)
            end
          end
          # Surf
          if terrain.can_surf && !terrain.waterfall
            return $PokemonGlobal.surfing
          end
          # Cycling
          if $PokemonGlobal.bicycle && (terrain.must_walk || terrain.must_walk_or_run)
            return false
          end
          next if terrain.ignore_passability
        end
        passage = tile_data["passage"] ? tile_data["passage"].to_i : (ts.passages[tile_id] || 0)
        return false if passage & bit != 0 || passage & 0x0f == 0x0f
        return true if resolve_tile_priority(tile_id, tile_data, ts.priorities) == 0
        next
      end
      terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(@terrain_tags, tile_id, tile_data))
      if terrain && terrain.id != :None
        if terrain.bridge
          next if $PokemonGlobal.bridge == 0
          passage = tile_data["passage"] ? tile_data["passage"].to_i : (@passages[tile_id] || 0)
          return (passage & bit == 0 && passage & 0x0f != 0x0f) if $PokemonGlobal.bridge > 0
        end
        if terrain.can_surf && !terrain.waterfall
          return $PokemonGlobal.surfing
        end
        if $PokemonGlobal.bicycle && (terrain.must_walk || terrain.must_walk_or_run)
          return false
        end
        next if terrain.ignore_passability
      end
      passage = tile_data["passage"] ? tile_data["passage"].to_i : (@passages[tile_id] || 0)
      return false if passage & bit != 0 || passage & 0x0f == 0x0f
      return true if resolve_tile_priority(tile_id, tile_data, @priorities) == 0
    end
    # Fallback: native layers with terrain checks + per-layer tileset awareness
    return native_layer_player_passable(x, y, dir)
  end

  #---------------------------------------------------------------------------
  # passableStrict?
  #---------------------------------------------------------------------------
  alias __mkst__passableStrict passableStrict? unless method_defined?(:__mkst__passableStrict)
  def passableStrict?(x, y, dir, self_event = nil)
    return __mkst__passableStrict(x, y, dir, self_event) unless MakerStudio::ENABLED
    event_result = ms_event_tile_passable(x, y, 0, self_event, true)
    return event_result unless event_result.nil?
    # Extended layer tiles
    MakerStudio.each_extended_tile_at(x, y) do |tile_id, tile_data|
      if tile_data && tile_data["autotile_name"]
        resolved = resolve_extra_autotile_data(tile_data)
        if resolved
          passage, priority, terrain_tag = resolved
          terrain = GameData::TerrainTag.try_get(terrain_tag)
          next if terrain&.ignore_passability
          return false if passage & 0x0f != 0
          return true if priority == 0
          next
        end
        next
      end
      if tile_data && tile_data["tileset_id"]
        ts = $data_tilesets[tile_data["tileset_id"].to_i]
        next unless ts
        terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(ts.terrain_tags, tile_id, tile_data))
        next if terrain&.ignore_passability
        passage = tile_data["passage"] ? tile_data["passage"].to_i : (ts.passages[tile_id] || 0)
        return false if passage & 0x0f != 0
        return true if resolve_tile_priority(tile_id, tile_data, ts.priorities) == 0
        next
      end
      next if GameData::TerrainTag.try_get(MakerStudio.terrain_id(@terrain_tags, tile_id, tile_data)).ignore_passability
      passage = tile_data["passage"] ? tile_data["passage"].to_i : (@passages[tile_id] || 0)
      return false if passage & 0x0f != 0
      return true if resolve_tile_priority(tile_id, tile_data, @priorities) == 0
    end
    # Fallback: native layers with per-layer tileset awareness
    return native_layer_passable_strict(x, y, self_event)
  end

  #---------------------------------------------------------------------------
  # terrain_tag
  #
  # Extended layers render on top of native layers, so their terrain should
  # take priority. Check extended layers FIRST; fall back to native if no
  # extended tile has non-None terrain at (x,y).
  #
  # For extra autotiles: check tile_data["terrain_tag"] directly first
  # (editor-set value, independent of passage), then tileset/expanded lookup.
  #---------------------------------------------------------------------------
  alias __mkst__terrain_tag terrain_tag unless method_defined?(:__mkst__terrain_tag)
  def terrain_tag(x, y, countBridge = false)
    return __mkst__terrain_tag(x, y, countBridge) unless MakerStudio::ENABLED
    ms_each_region_event_tile(x, y) do |tileset, tile_id|
      terrain = GameData::TerrainTag.try_get(tileset.terrain_tags[tile_id])
      next if terrain.id == :None || terrain.ignore_passability
      next if !countBridge && terrain.bridge && $PokemonGlobal.bridge == 0
      return terrain
    end
    # Extended layer tiles
    MakerStudio.each_extended_tile_at(x, y) do |tile_id, tile_data|
      if tile_data && tile_data["autotile_name"]
        # Direct tile_data["terrain_tag"] check (editor-set, independent of passage)
        tt = tile_data["terrain_tag_override"] || tile_data["terrain_tag"]
        if tt && tt.to_i != 0
          terrain = GameData::TerrainTag.try_get(tt.to_i)
          next if terrain.id == :None || terrain.ignore_passability
          next if !countBridge && terrain.bridge && $PokemonGlobal.bridge == 0
          return terrain
        end
        # Tileset / expanded_autotiles lookup
        resolved = resolve_extra_autotile_data(tile_data)
        if resolved
          terrain = GameData::TerrainTag.try_get(resolved[2])
          next if terrain.id == :None || terrain.ignore_passability
          next if !countBridge && terrain.bridge && $PokemonGlobal.bridge == 0
          return terrain
        end
        next
      end
      terrain_tags = @terrain_tags
      next unless terrain_tags
      if tile_data && tile_data["tileset_id"]
        ts = $data_tilesets[tile_data["tileset_id"].to_i]
        next unless ts
        terrain_tags = ts.terrain_tags
      end
      terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(terrain_tags, tile_id, tile_data))
      next if terrain.id == :None || terrain.ignore_passability
      next if !countBridge && terrain.bridge && $PokemonGlobal.bridge == 0
      return terrain
    end
    # Fall back to native terrain — check each layer with correct tileset
    return native_layer_terrain_tag(x, y, countBridge)
  end

  #---------------------------------------------------------------------------
  # Resolve terrain_tag for native layers, respecting cross-tileset tiles.
  # Iterates layers top-to-bottom, returns first non-None terrain.
  #---------------------------------------------------------------------------
  def native_layer_terrain_tag(x, y, countBridge = false)
    return GameData::TerrainTag.try_get(0) unless @terrain_tags && @map && @map.data
    ext_data = MakerStudio.get_extended_data_for(@map_id)
    native_props = ext_data ? ext_data["nativeProperties"] : nil
    key = "#{x},#{y}"
    [2, 1, 0].each do |layer|
      tid = @map.data[x, y, layer]
      next if tid.nil?
      td = native_props ? (native_props[layer] || {})[key] : nil
      # Extra autotile stored as tile_id=0 — resolve inline at ITS layer so its
      # terrain can't beat (or be beaten by) tiles on the wrong layer.
      if td && td["autotile_name"]
        tt = td["terrain_tag_override"] || td["terrain_tag"]
        if tt && tt.to_i != 0
          terrain = GameData::TerrainTag.try_get(tt.to_i)
          next if terrain.id == :None || terrain.ignore_passability
          next if !countBridge && terrain.bridge && $PokemonGlobal.bridge == 0
          return terrain
        end
        resolved = resolve_extra_autotile_data(td)
        if resolved
          terrain = GameData::TerrainTag.try_get(resolved[2])
          next if terrain.id == :None || terrain.ignore_passability
          next if !countBridge && terrain.bridge && $PokemonGlobal.bridge == 0
          return terrain
        end
        next
      end
      next if tid == 0
      if td && td["tileset_id"]
        ts = $data_tilesets[td["tileset_id"].to_i]
        next unless ts
        terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(ts.terrain_tags, tid, td))
      else
        terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(@terrain_tags, tid, td))
      end
      next if terrain.id == :None || terrain.ignore_passability
      next if !countBridge && terrain.bridge && $PokemonGlobal.bridge == 0
      return terrain
    end
    return GameData::TerrainTag.try_get(0)
  end
  private :native_layer_terrain_tag

  #---------------------------------------------------------------------------
  # bridge_tile_id_at (LBDS 1.3.2+)
  #
  # The engine takes an event's bridge level and its depth over the deck from
  # this method, which reads native layers only — an NPC on a bridge painted on
  # an extended layer sorted under the planks.
  #---------------------------------------------------------------------------
  if method_defined?(:bridge_tile_id_at)
    alias __mkst__bridge_tile_id_at bridge_tile_id_at unless method_defined?(:__mkst__bridge_tile_id_at)
    def bridge_tile_id_at(x, y)
      native = __mkst__bridge_tile_id_at(x, y)
      return native if native || !MakerStudio::ENABLED || !valid?(x, y)
      idx = y * width + x
      MakerStudio.ext_layers_index_for(@map_id, width).reverse_each do |layer|
        td = layer[:tiles][idx]
        next unless td
        tid = td["tile_id"].to_i
        # Callers index this map's priority/passage tables with the id; an extra autotile has none.
        return tid if tid > 0 && extended_tile_terrain(tid, td)&.bridge
      end
      nil
    end
  end

  #---------------------------------------------------------------------------
  # bush?
  #---------------------------------------------------------------------------
  alias __mkst__bush bush? unless method_defined?(:__mkst__bush)
  def bush?(x, y)
    result = __mkst__bush(x, y)
    return result unless MakerStudio::ENABLED
    ms_each_region_event_tile(x, y) do |tileset, tile_id|
      terrain = GameData::TerrainTag.try_get(tileset.terrain_tags[tile_id])
      return false if terrain.bridge && $PokemonGlobal.bridge > 0
      return true if (tileset.passages[tile_id] || 0) & 0x40 == 0x40
    end
    # The engine answered from the map Table read against the MAP's own tileset —
    # meaningless on a cross-tileset cell (see ms_cross_tileset_cell?), so re-resolve.
    return result if result == true && !ms_cross_tileset_cell?(x, y) && !ms_passage_override_cell?(x, y)
    # Extended layer tiles
    MakerStudio.each_extended_tile_at(x, y) do |tile_id, tile_data|
      if tile_data && tile_data["autotile_name"]
        resolved = resolve_extra_autotile_data(tile_data)
        if resolved
          passage, priority, terrain_tag = resolved
          terrain = GameData::TerrainTag.try_get(terrain_tag)
          return false if terrain&.bridge && $PokemonGlobal.bridge > 0
          return true if passage & 0x40 == 0x40
        end
        next
      end
      passage = resolve_tile_passage(tile_id, tile_data, @passages)
      terrain = GameData::TerrainTag.try_get(resolve_tile_terrain_tag(tile_id, tile_data, @terrain_tags))
      return false if terrain&.bridge && $PokemonGlobal.bridge > 0
      return true if passage & 0x40 == 0x40
    end
    # Native layer extra tiles
    MakerStudio.each_native_extra_tile_at(x, y) do |tile_id, tile_data|
      if tile_data && tile_data["autotile_name"]
        resolved = resolve_extra_autotile_data(tile_data)
        if resolved
          passage, priority, terrain_tag = resolved
          terrain = GameData::TerrainTag.try_get(terrain_tag)
          return false if terrain&.bridge && $PokemonGlobal.bridge > 0
          return true if passage & 0x40 == 0x40
        end
        next
      end
      passage = resolve_tile_passage(tile_id, tile_data, @passages)
      terrain = GameData::TerrainTag.try_get(resolve_tile_terrain_tag(tile_id, tile_data, @terrain_tags))
      return false if terrain&.bridge && $PokemonGlobal.bridge > 0
      return true if passage & 0x40 == 0x40
    end
    # Fallback: check native layers with correct tileset per layer
    return native_layer_bush(x, y)
  end

  def native_layer_bush(x, y)
    ext_data = MakerStudio.get_extended_data_for(@map_id)
    native_props = ext_data ? ext_data["nativeProperties"] : nil
    [2, 1, 0].each do |layer|
      tid = @map.data[x, y, layer]
      next if tid.nil? || tid == 0   # tid is nil for out-of-bounds (x,y) — e.g. Debug Passability scans border tiles
      key = "#{x},#{y}"
      td = native_props ? (native_props[layer] || {})[key] : nil
      passage = resolve_tile_passage(tid, td, @passages)
      if td && td["tileset_id"]
        ts = $data_tilesets[td["tileset_id"].to_i]
        terrain = ts ? GameData::TerrainTag.try_get(MakerStudio.terrain_id(ts.terrain_tags, tid, td)) : nil
      else
        terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(@terrain_tags, tid, td))
      end
      return false if terrain&.bridge && $PokemonGlobal.bridge > 0
      return true if passage & 0x40 == 0x40
    end
    return false
  end
  private :native_layer_bush

  #---------------------------------------------------------------------------
  # deepBush?
  # TallGrass (deep_bush) terrain on extended tiles counts as deep bush
  # without requiring explicit passage 0x40.
  #---------------------------------------------------------------------------
  alias __mkst__deepBush deepBush? unless method_defined?(:__mkst__deepBush)
  def deepBush?(x, y)
    result = __mkst__deepBush(x, y)
    return result unless MakerStudio::ENABLED
    ms_each_region_event_tile(x, y) do |tileset, tile_id|
      terrain = GameData::TerrainTag.try_get(tileset.terrain_tags[tile_id])
      return false if terrain.bridge && $PokemonGlobal.bridge > 0
      return true if terrain.deep_bush && (tileset.passages[tile_id] || 0) & 0x40 == 0x40
    end
    # The engine answered from the map Table read against the MAP's own tileset —
    # meaningless on a cross-tileset cell (see ms_cross_tileset_cell?), so re-resolve.
    return result if result == true && !ms_cross_tileset_cell?(x, y) && !ms_passage_override_cell?(x, y)
    # Extended layer tiles
    MakerStudio.each_extended_tile_at(x, y) do |tile_id, tile_data|
      if tile_data && tile_data["autotile_name"]
        terrain = extended_tile_terrain(tile_id, tile_data)
        if terrain && terrain.id != :None
          return false if terrain.bridge && $PokemonGlobal.bridge > 0
          # deep_bush terrain (TallGrass) → deep bush without needing passage 0x40
          return true if terrain.deep_bush
        else
          resolved = resolve_extra_autotile_data(tile_data)
          if resolved
            passage, _priority, terrain_tag = resolved
            terrain2 = GameData::TerrainTag.try_get(terrain_tag)
            return false if terrain2&.bridge && $PokemonGlobal.bridge > 0
            return true if terrain2&.deep_bush && passage & 0x40 == 0x40
          end
        end
        next
      end
      passage = resolve_tile_passage(tile_id, tile_data, @passages)
      terrain = GameData::TerrainTag.try_get(resolve_tile_terrain_tag(tile_id, tile_data, @terrain_tags))
      return false if terrain.bridge && $PokemonGlobal.bridge > 0
      return true if terrain.deep_bush && passage & 0x40 == 0x40
    end
    # Native layer extra tiles
    MakerStudio.each_native_extra_tile_at(x, y) do |tile_id, tile_data|
      if tile_data && tile_data["autotile_name"]
        terrain = extended_tile_terrain(tile_id, tile_data)
        if terrain && terrain.id != :None
          return false if terrain.bridge && $PokemonGlobal.bridge > 0
          return true if terrain.deep_bush
        else
          resolved = resolve_extra_autotile_data(tile_data)
          if resolved
            passage, _priority, terrain_tag = resolved
            terrain2 = GameData::TerrainTag.try_get(terrain_tag)
            return false if terrain2&.bridge && $PokemonGlobal.bridge > 0
            return true if terrain2&.deep_bush && passage & 0x40 == 0x40
          end
        end
        next
      end
      passage = resolve_tile_passage(tile_id, tile_data, @passages)
      terrain = GameData::TerrainTag.try_get(resolve_tile_terrain_tag(tile_id, tile_data, @terrain_tags))
      return false if terrain.bridge && $PokemonGlobal.bridge > 0
      return true if terrain.deep_bush && passage & 0x40 == 0x40
    end
    # Fallback: check native layers with correct tileset per layer
    return native_layer_deep_bush(x, y)
  end

  def native_layer_deep_bush(x, y)
    ext_data = MakerStudio.get_extended_data_for(@map_id)
    native_props = ext_data ? ext_data["nativeProperties"] : nil
    [2, 1, 0].each do |layer|
      tid = @map.data[x, y, layer]
      next if tid.nil? || tid == 0   # tid is nil for out-of-bounds (x,y) — e.g. Debug Passability scans border tiles
      key = "#{x},#{y}"
      td = native_props ? (native_props[layer] || {})[key] : nil
      passage = resolve_tile_passage(tid, td, @passages)
      if td && td["tileset_id"]
        ts = $data_tilesets[td["tileset_id"].to_i]
        next unless ts
        terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(ts.terrain_tags, tid, td))
      else
        terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(@terrain_tags, tid, td))
      end
      return false if terrain.bridge && $PokemonGlobal.bridge > 0
      return true if terrain.deep_bush && passage & 0x40 == 0x40
    end
    return false
  end
  private :native_layer_deep_bush
  #---------------------------------------------------------------------------
  alias __mkst__counter counter? unless method_defined?(:__mkst__counter)
  def counter?(x, y)
    result = __mkst__counter(x, y)
    return result unless MakerStudio::ENABLED
    ms_each_region_event_tile(x, y) do |tileset, tile_id|
      return true if (tileset.passages[tile_id] || 0) & 0x80 == 0x80
    end
    # The engine answered from the map Table read against the MAP's own tileset —
    # meaningless on a cross-tileset cell (see ms_cross_tileset_cell?), so re-resolve.
    return result if result == true && !ms_cross_tileset_cell?(x, y) && !ms_passage_override_cell?(x, y)
    # Extended layer tiles
    MakerStudio.each_extended_tile_at(x, y) do |tile_id, tile_data|
      if tile_data && tile_data["autotile_name"]
        resolved = resolve_extra_autotile_data(tile_data)
        if resolved
          return true if resolved[0] & 0x80 == 0x80
        end
        next
      end
      passage = resolve_tile_passage(tile_id, tile_data, @passages)
      return true if passage & 0x80 == 0x80
    end
    # Native layer extra tiles
    MakerStudio.each_native_extra_tile_at(x, y) do |tile_id, tile_data|
      if tile_data && tile_data["autotile_name"]
        resolved = resolve_extra_autotile_data(tile_data)
        if resolved
          return true if resolved[0] & 0x80 == 0x80
        end
        next
      end
      passage = resolve_tile_passage(tile_id, tile_data, @passages)
      return true if passage & 0x80 == 0x80
    end
    # Fallback: check native layers with correct tileset per layer
    return native_layer_counter(x, y)
  end

  def native_layer_counter(x, y)
    ext_data = MakerStudio.get_extended_data_for(@map_id)
    native_props = ext_data ? ext_data["nativeProperties"] : nil
    [2, 1, 0].each do |layer|
      tid = @map.data[x, y, layer]
      next if tid.nil? || tid == 0   # tid is nil for out-of-bounds (x,y) — e.g. Debug Passability scans border tiles
      key = "#{x},#{y}"
      td = native_props ? (native_props[layer] || {})[key] : nil
      passage = resolve_tile_passage(tid, td, @passages)
      return true if passage & 0x80 == 0x80
    end
    return false
  end
  private :native_layer_counter

  #---------------------------------------------------------------------------
  # Native layer passable? fallback — respects per-layer cross-tileset passages.
  # Replicates native passable? logic: iterate [2,1,0], terrain rules (water,
  # ice, ledges), then passages. Water tiles usually carry blocking passage bits
  # and native lets events cross them only through the can_surf_freely rule, so
  # dropping it froze swimmer trainers' line of sight.
  #---------------------------------------------------------------------------
  def native_layer_passable(x, y, dir, self_event = nil)
    ext_data = MakerStudio.get_extended_data_for(@map_id)
    native_props = ext_data ? ext_data["nativeProperties"] : nil
    bit = (1 << ((dir / 2) - 1)) & 0x0f
    key = "#{x},#{y}"
    new_x = x + [0, -1, 0, 1, -1, 0, 1, -1, 0, 1, 0][dir]
    new_y = y + [0, 1, 1, 1, 0, 0, 0, -1, -1, -1, 0][dir]
    return false if !valid?(new_x, new_y)
    [2, 1, 0].each do |layer|
      tid = @map.data[x, y, layer]
      next if tid.nil?   # tid is nil for out-of-bounds (x,y) — e.g. Debug Passability scans border tiles
      tid = MakerStudio.original_native_tile_id(@map_id, x, y, layer, tid) if MakerStudio.respond_to?(:original_native_tile_id)
      td = native_props ? (native_props[layer] || {})[key] : nil
      terrain = ms_native_terrain(tid, td)
      if self_event && terrain&.can_surf_freely
        [2, 1, 0].each do |j|
          facing = ms_native_terrain_at(new_x, new_y, j, native_props)
          return facing.can_surf_freely if facing && facing.id != :None && !facing.ignore_passability
        end
        return false
      elsif terrain&.ice
        return false
      elsif self_event && self_event.x == x && self_event.y == y
        [2, 1, 0].each do |j|
          facing = ms_native_terrain_at(new_x, new_y, j, native_props)
          next unless facing
          return false if facing.ledge
          break if facing.id != :None && !facing.ignore_passability
        end
      end
      # Extra autotile stored as tile_id=0 — resolve inline at ITS layer so a
      # ground extra autotile can't short-circuit tiles on higher layers.
      if td && td["autotile_name"]
        resolved = resolve_extra_autotile_data(td)
        if resolved
          passage, priority, terrain_tag = resolved
          terrain = GameData::TerrainTag.try_get(terrain_tag)
          next if terrain&.ignore_passability
          return false if passage & bit != 0 || passage & 0x0f == 0x0f
          return true if priority == 0
        end
        next
      end
      next if tid == 0
      passage = resolve_tile_passage(tid, td, @passages)
      return false if passage & bit != 0
      return false if passage & 0x0f == 0x0f
      return true if resolve_tile_priority(tid, td, @priorities) == 0
    end
    return true
  end
  private :native_layer_passable

  # nil for an empty cell.
  def ms_native_terrain(tid, td)
    if td && td["autotile_name"]
      resolved = resolve_extra_autotile_data(td)
      return resolved && GameData::TerrainTag.try_get(resolved[2])
    end
    return nil if tid == 0
    GameData::TerrainTag.try_get(resolve_tile_terrain_tag(tid, td, @terrain_tags))
  end
  private :ms_native_terrain

  def ms_native_terrain_at(x, y, layer, native_props)
    tid = @map.data[x, y, layer]
    return nil if tid.nil?
    tid = MakerStudio.original_native_tile_id(@map_id, x, y, layer, tid) if MakerStudio.respond_to?(:original_native_tile_id)
    ms_native_terrain(tid, native_props ? (native_props[layer] || {})["#{x},#{y}"] : nil)
  end
  private :ms_native_terrain_at

  #---------------------------------------------------------------------------
  # Native layer playerPassable? fallback — terrain-aware, per-layer tileset.
  # Mirrors native playerPassable?: bridge, surf, bicycle, ignore_passability,
  # then passage bits.
  #---------------------------------------------------------------------------
  def native_layer_player_passable(x, y, dir)
    ext_data = MakerStudio.get_extended_data_for(@map_id)
    native_props = ext_data ? ext_data["nativeProperties"] : nil
    bit = (1 << ((dir / 2) - 1)) & 0x0f
    key = "#{x},#{y}"
    [2, 1, 0].each do |layer|
      tid = @map.data[x, y, layer]
      next if tid.nil?   # tid is nil for out-of-bounds (x,y) — e.g. Debug Passability scans border tiles
      tid = MakerStudio.original_native_tile_id(@map_id, x, y, layer, tid) if MakerStudio.respond_to?(:original_native_tile_id)
      td = native_props ? (native_props[layer] || {})[key] : nil
      # Extra autotile stored as tile_id=0 — resolve inline at ITS layer so a
      # ground extra autotile can't short-circuit tiles on higher layers.
      if td && td["autotile_name"]
        terrain = extended_tile_terrain(tid, td)
        if terrain && terrain.id != :None
          if terrain.bridge
            if $PokemonGlobal.bridge == 0
              next
            else
              resolved = resolve_extra_autotile_data(td)
              passage_val = resolved ? resolved[0] : 0
              return (passage_val & bit == 0 && passage_val & 0x0f != 0x0f)
            end
          end
          if terrain.can_surf && !terrain.waterfall
            return $PokemonGlobal.surfing
          end
          if $PokemonGlobal.bicycle && (terrain.must_walk || terrain.must_walk_or_run)
            return false
          end
          next if terrain.ignore_passability
        end
        resolved = resolve_extra_autotile_data(td)
        if resolved
          passage, priority, terrain_tag = resolved
          terrain2 = GameData::TerrainTag.try_get(terrain_tag)
          next if terrain2&.ignore_passability
          return false if passage & bit != 0 || passage & 0x0f == 0x0f
          return true if priority == 0
        end
        next
      end
      next if tid == 0
      if td && td["tileset_id"]
        ts = $data_tilesets[td["tileset_id"].to_i]
        next unless ts
        terrain_tags = ts.terrain_tags
      else
        terrain_tags = @terrain_tags
      end
      terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(terrain_tags, tid, td))
      if terrain && terrain.id != :None
        if terrain.bridge
          if $PokemonGlobal.bridge == 0
            next
          else
            passage = resolve_tile_passage(tid, td, @passages)
            return (passage & bit == 0 && passage & 0x0f != 0x0f)
          end
        end
        if terrain.can_surf && !terrain.waterfall
          return $PokemonGlobal.surfing
        end
        if $PokemonGlobal.bicycle && (terrain.must_walk || terrain.must_walk_or_run)
          return false
        end
        next if terrain.ignore_passability
      end
      passage = resolve_tile_passage(tid, td, @passages)
      return false if passage & bit != 0 || passage & 0x0f == 0x0f
      return true if resolve_tile_priority(tid, td, @priorities) == 0
    end
    return true
  end
  private :native_layer_player_passable

  #---------------------------------------------------------------------------
  # Native layer passableStrict? fallback — per-layer tileset.
  #---------------------------------------------------------------------------
  def native_layer_passable_strict(x, y, self_event = nil)
    ext_data = MakerStudio.get_extended_data_for(@map_id)
    native_props = ext_data ? ext_data["nativeProperties"] : nil
    key = "#{x},#{y}"
    [2, 1, 0].each do |layer|
      tid = @map.data[x, y, layer]
      next if tid.nil?   # tid is nil for out-of-bounds (x,y) — e.g. Debug Passability scans border tiles
      tid = MakerStudio.original_native_tile_id(@map_id, x, y, layer, tid) if MakerStudio.respond_to?(:original_native_tile_id)
      td = native_props ? (native_props[layer] || {})[key] : nil
      # Extra autotile stored as tile_id=0 — resolve inline at ITS layer so a
      # ground extra autotile can't short-circuit tiles on higher layers.
      if td && td["autotile_name"]
        resolved = resolve_extra_autotile_data(td)
        if resolved
          passage, priority, terrain_tag = resolved
          terrain = GameData::TerrainTag.try_get(terrain_tag)
          next if terrain&.ignore_passability
          return false if passage & 0x0f != 0
          return true if priority == 0
        end
        next
      end
      next if tid == 0
      passage = resolve_tile_passage(tid, td, @passages)
      return false if passage & 0x0f != 0
      return true if resolve_tile_priority(tid, td, @priorities) == 0
    end
    return true
  end
  private :native_layer_passable_strict
end

#===============================================================================
# Monkey-patch Debug_Passability to include extended layers in collision checks.
# Mirrors ALL terrain logic from Game_Map#playerPassable? so the debug overlay
# correctly shows water tiles as open when surfing (and closed when not).
# passability_needs_update? already tracks $PokemonGlobal.surfing, so the
# overlay auto-refreshes on surf state changes without extra work here.
#
# Guard: Debug_Passability is an LBDS class — vanilla v21.1 and some v21.1
# bases (v21.1 Hotfixes / Grand Order) DON'T define it. Reopening a missing
# class + aliasing playerPassable? raises NameError and aborts plugin load
# (LBDS pluginErrorMsg then crashes formatting it). Skip the patch when absent.
#===============================================================================
if defined?(Debug_Passability)
class Debug_Passability
  alias __mkst__dp_playerPassable playerPassable? unless method_defined?(:__mkst__dp_playerPassable)
  def playerPassable?(x, y, d, self_event = nil)
    return __mkst__dp_playerPassable(x, y, d, self_event) unless MakerStudio::ENABLED
    bit = (1 << ((d / 2) - 1)) & 0x0f
    # Extended layer tiles
    MakerStudio.each_extended_tile_at(x, y) do |tile_id, tile_data|
      if tile_data && tile_data["autotile_name"]
        terrain = $game_map.send(:extended_tile_terrain, tile_id, tile_data)
        if terrain && terrain.id != :None
          # Bridge: skip if not on bridge; passage-check if on bridge
          if terrain.bridge
            if $PokemonGlobal.bridge == 0
              next
            else
              resolved = $game_map.send(:resolve_extra_autotile_data, tile_data)
              passage_val = resolved ? resolved[0] : 0
              return (passage_val & bit == 0 && passage_val & 0x0f != 0x0f)
            end
          end
          # Surf: water tiles passable when surfing, blocked otherwise
          if terrain.can_surf && !terrain.waterfall
            return $PokemonGlobal.surfing
          end
          # Cycling restrictions
          if $PokemonGlobal.bicycle && (terrain.must_walk || terrain.must_walk_or_run)
            return false
          end
          next if terrain.ignore_passability
        end
        resolved = $game_map.send(:resolve_extra_autotile_data, tile_data)
        if resolved
          passage, priority, terrain_tag = resolved
          terrain2 = GameData::TerrainTag.try_get(terrain_tag)
          next if terrain2&.ignore_passability
          return false if passage & bit != 0 || passage & 0x0f == 0x0f
          return true if priority == 0
          next
        end
        next
      end
      if tile_data && tile_data["tileset_id"]
        ts = $data_tilesets[tile_data["tileset_id"].to_i]
        next unless ts
        terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id(ts.terrain_tags, tile_id, tile_data))
        if terrain && terrain.id != :None
          if terrain.bridge
            next if $PokemonGlobal.bridge == 0
            passage = tile_data["passage"] ? tile_data["passage"].to_i : (ts.passages[tile_id] || 0)
            return (passage & bit == 0 && passage & 0x0f != 0x0f)
          end
          if terrain.can_surf && !terrain.waterfall
            return $PokemonGlobal.surfing
          end
          if $PokemonGlobal.bicycle && (terrain.must_walk || terrain.must_walk_or_run)
            return false
          end
          next if terrain.ignore_passability
        end
        passage = tile_data["passage"] ? tile_data["passage"].to_i : (ts.passages[tile_id] || 0)
        return false if passage & bit != 0 || passage & 0x0f == 0x0f
        return true if $game_map.send(:resolve_tile_priority, tile_id, tile_data, ts.priorities) == 0
        next
      end
      terrain = GameData::TerrainTag.try_get(MakerStudio.terrain_id($game_map.terrain_tags, tile_id, tile_data))
      if terrain && terrain.id != :None
        if terrain.bridge
          next if $PokemonGlobal.bridge == 0
          passage = tile_data["passage"] ? tile_data["passage"].to_i : ($game_map.passages[tile_id] || 0)
          return (passage & bit == 0 && passage & 0x0f != 0x0f) if $PokemonGlobal.bridge > 0
        end
        if terrain.can_surf && !terrain.waterfall
          return $PokemonGlobal.surfing
        end
        if $PokemonGlobal.bicycle && (terrain.must_walk || terrain.must_walk_or_run)
          return false
        end
        next if terrain.ignore_passability
      end
      passage = tile_data["passage"] ? tile_data["passage"].to_i : ($game_map.passages[tile_id] || 0)
      next if passage.nil?
      return false if passage & bit != 0 || passage & 0x0f == 0x0f
      return true if $game_map.send(:resolve_tile_priority, tile_id, tile_data, $game_map.priorities) == 0
    end
    # Fallback: native layers with terrain checks + per-layer tileset awareness
    return $game_map.send(:native_layer_player_passable, x, y, d)
  end
end
end # if defined?(Debug_Passability)
