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
  if method_defined?(:update_stop) && !method_defined?(:update_pattern)
    alias __mkst_grid_update_stop update_stop unless method_defined?(:__mkst_grid_update_stop)
    alias __mkst_grid_update_move update_move unless method_defined?(:__mkst_grid_update_move)
    alias __mkst_grid_update_jump update_jump unless method_defined?(:__mkst_grid_update_jump)

    def update_stop
      __mkst_grid_update_stop
      ms_advance_inline_pattern
    end

    def update_move
      __mkst_grid_update_move
      ms_advance_inline_pattern
    end

    def update_jump
      __mkst_grid_update_jump
      ms_advance_inline_pattern
    end

    def ms_advance_inline_pattern
      return unless @step_anime && @tile_id == 0 && @character_name && !@character_name.empty?
      threshold = 18 - @move_speed * 3
      return unless @anime_count > threshold
      cols, _rows = MakerStudio.character_sheet_grid(self)
      return if cols <= 0 || cols == 4
      # Consume this advance before BES runs its inline four-column update.
      @pattern = (@pattern + 1) % cols
      @anime_count = [0, threshold].min
    end
    private :ms_advance_inline_pattern
  end
end

#===============================================================================
# Patch Sprite_Character to use custom grid dimensions
#===============================================================================
class Sprite_Character
  # BES/RGSS Sprite_Character has no #update_bitmap (that split exists only on
  # newer Essentials). Cell size (@cw/@ch) and the frame src_rect are computed
  # inline in #update, so hook #update and re-derive them for custom grids.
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
      self.oy = (@character_name[/offset/]) ? @ch - 16 : @ch
    end
  end
end
