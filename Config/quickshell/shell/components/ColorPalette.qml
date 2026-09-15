// ============================================================
// Dynamic color palette — reads colors.json at runtime
// Watches the file for changes (live reload on wallpaper swap).
// Falls back to hardcoded colors until the file is loaded.
// ============================================================

import Quickshell
import Quickshell.Io
import QtQuick

Item {
  id: root
  visible: false

  // ── Hardcoded colors (fallback) ─────────────────────────
  property color primary: "#8aceff"
  property color on_primary: "#00344e"
  property color primary_container: "#48a5de"
  property color on_primary_container: "#00101c"
  property color secondary: "#abcae4"
  property color on_secondary: "#123348"
  property color secondary_container: "#2e4c62"
  property color on_secondary_container: "#cce7ff"
  property color tertiary: "#eab2ff"
  property color on_tertiary: "#4b1762"
  property color background: "#101417"
  property color on_background: "#e0e3e8"
  property color surface: "#101417"
  property color on_surface: "#e0e3e8"
  property color surface_variant: "#3f484f"
  property color on_surface_variant: "#bfc7d0"
  property color surface_container: "#1c2024"
  property color outline: "#89929a"
  property color error: "#ffb4ab"
  property color on_error: "#690005"
  property color error_container: "#93000a"
  property color on_error_container: "#ffdad6"

  // ── Palette apply helper ────────────────────────────────
  function applyPalette(c) {
    if (c.primary) root.primary = c.primary;
    if (c.on_primary) root.on_primary = c.on_primary;
    if (c.primary_container) root.primary_container = c.primary_container;
    if (c.on_primary_container) root.on_primary_container = c.on_primary_container;
    if (c.secondary) root.secondary = c.secondary;
    if (c.on_secondary) root.on_secondary = c.on_secondary;
    if (c.secondary_container) root.secondary_container = c.secondary_container;
    if (c.on_secondary_container) root.on_secondary_container = c.on_secondary_container;
    if (c.tertiary) root.tertiary = c.tertiary;
    if (c.on_tertiary) root.on_tertiary = c.on_tertiary;
    if (c.background) root.background = c.background;
    if (c.on_background) root.on_background = c.on_background;
    if (c.surface) root.surface = c.surface;
    if (c.on_surface) root.on_surface = c.on_surface;
    if (c.surface_variant) root.surface_variant = c.surface_variant;
    if (c.on_surface_variant) root.on_surface_variant = c.on_surface_variant;
    if (c.surface_container) root.surface_container = c.surface_container;
    if (c.outline) root.outline = c.outline;
    if (c.error) root.error = c.error;
    if (c.on_error) root.on_error = c.on_error;
    if (c.error_container) root.error_container = c.error_container;
    if (c.on_error_container) root.on_error_container = c.on_error_container;
  }

  // ── Live palette (colors.json, hot reload) ──────────────
  FileView {
    path: Quickshell.env("HOME") + "/.config/quickshell/colors.json"
    watchChanges: true
    onFileChanged: reload()

    onLoaded: {
      try {
        root.applyPalette(JSON.parse(text().trim()));
      } catch (e) {}
    }
  }
}
