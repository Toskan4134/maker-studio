if defined?(FootprintsSettings) && Sprite_Character.method_defined?(:on_footprint_terrain?)
  class Game_Map
    def ms_footprint_ground_terrain_tag(x, y)
      # After a transfer the sprite's old_x/old_y belong to the previous map.
      return terrain_tag(x, y) unless valid?(x, y)
      cap = MakerStudio.cell_ground_cap(self, x, y)
      return terrain_tag(x, y) if cap < 0
      ext_data = MakerStudio.get_extended_data_for(@map_id)
      if cap < MakerStudio::NATIVE_LAYERS
        layer = cap
        tile_id = @map.data[x, y, layer]
        props = ext_data && ext_data["nativeProperties"]
        tile_data = props && (props[layer] || {})["#{x},#{y}"]
      else
        layer = cap - MakerStudio::NATIVE_LAYERS
        # Connected-map sprites can update while another map is current.
        layers = ext_data && ext_data["layers"]
        ground = layers && layers.find { |entry| entry["visible"] && entry["id"].to_i == layer }
        tile_data = ground && (ground["tiles"] || {})["#{x},#{y}"]
        tile_id = tile_data && tile_data["tile_id"].to_i
      end
      return GameData::TerrainTag.try_get(0) if tile_id.nil?
      override = tile_data && tile_data["terrain_tag_override"]
      return GameData::TerrainTag.try_get(override.to_i) if override
      if tile_data && tile_data["autotile_name"]
        tag = tile_data["terrain_tag"]
        resolved = resolve_extra_autotile_data(tile_data)
        tag = resolved && resolved[2] unless tag && tag.to_i != 0
      elsif tile_data && tile_data["tileset_id"]
        tileset = $data_tilesets[tile_data["tileset_id"].to_i]
        tag = tileset && tileset.terrain_tags[tile_id]
      else
        tag = @terrain_tags && @terrain_tags[tile_id]
      end
      GameData::TerrainTag.try_get(tag || 0)
    end
  end

  class Sprite_Character
    def on_footprint_terrain?(x, y)
      terrain = @character.map.ms_footprint_ground_terrain_tag(x, y)
      terrain && terrain.id_number == 3
    end

    unless method_defined?(:__mkst__update_footsteps_aux)
      alias __mkst__update_footsteps_aux update_footsteps_aux
    end

    def update_footsteps_aux
      previous = @steps&.last
      __mkst__update_footsteps_aux
      footprint = @steps&.last
      # Ground tiles and the base's footprints both use z=0.
      footprint[0].z = 1 if footprint && !footprint.equal?(previous)
    end
  end
end
