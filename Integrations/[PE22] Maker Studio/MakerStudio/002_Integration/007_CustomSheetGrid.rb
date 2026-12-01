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
# Patch Sprite_Character to use custom grid dimensions.
# Hook point differs per base: customized bases (e.g. Chronoverse) expose
# update_bitmap; vanilla v21.1-family bases compute the frame size in
# refresh_graphic instead — aliasing update_bitmap there NameErrors at plugin
# load, so pick whichever method the base actually defines.
#===============================================================================
class Sprite_Character
  alias __mkst__set_charset_graphic set_charset_graphic unless method_defined?(:__mkst__set_charset_graphic)

  def set_charset_graphic
    __mkst__set_charset_graphic
    cols, rows = MakerStudio.character_sheet_grid(@character)
    @cw = @charbitmap.width / cols
    @ch = @charbitmap.height / rows
    self.ox = @cw / 2
  end
end
