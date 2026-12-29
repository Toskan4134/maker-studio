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
