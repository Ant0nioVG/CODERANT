-- ============================================================
-- Matugen template: Hyprland colors (Lua module)
-- Used by general.lua via: local colors = require("splits.colors")
-- Fields: primary, on_primary, primary_container, secondary,
-- surface, outline.
-- ============================================================

return {
    primary             = "{{colors.primary.default.rgba}}",
    on_primary          = "{{colors.on_primary.default.rgba}}",
    primary_container   = "{{colors.primary_container.default.rgba}}",
    secondary           = "{{colors.secondary.default.rgba}}",
    on_secondary        = "{{colors.on_secondary.default.rgba}}",
    tertiary            = "{{colors.tertiary.default.rgba}}",
    on_tertiary         = "{{colors.on_tertiary.default.rgba}}",
    surface             = "{{colors.surface.default.rgba}}",
    outline             = "{{colors.outline.default.rgba}}",
    error               = "{{colors.error.default.rgba}}",
    on_error            = "{{colors.on_error.default.rgba}}",
}
