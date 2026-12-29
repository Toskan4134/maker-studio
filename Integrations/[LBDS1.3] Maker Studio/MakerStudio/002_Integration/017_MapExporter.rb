#===============================================================================
# MakerStudio - Map Exporter
#
# DEBUG > "Exporta un Mapa" only draws the 3 native layers. This composes the
# full map (extended layers, per-tile effects, extra autotiles, baked shadows)
# at full resolution. Falls back to the stock drawing on any failure.
#===============================================================================
if defined?(MarinMapExporter) && MarinMapExporter.method_defined?(:draw_tiles)
  class MarinMapExporter
    alias __mkst__draw_tiles draw_tiles unless method_defined?(:__mkst__draw_tiles)

    def draw_tiles
      full = MakerStudio::ENABLED && MakerStudio.build_minimap(@id, MakerStudio::TILE_WIDTH, false)
      return __mkst__draw_tiles unless full
      @result.blt(0, 0, full, Rect.new(0, 0, full.width, full.height))
      full.dispose
    end
  end
end
