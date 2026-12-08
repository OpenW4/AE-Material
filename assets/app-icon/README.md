# AE-Material icon

Three stacked material layers form the AE-Material mark. The stable tile uses a navy
background and the Nightly tile uses a violet background.

- `materialcraft.svg` and `materialcraft-nightly.svg` are the original SVG masters.
- `hicolor/` contains Linux desktop icons and the stable runtime PNG.
- The ICO files serve Windows. The ICNS files serve macOS.

The filenames of the masters are retained for the existing packaging entry points.
Run `packaging/icons.sh` with `resvg` and Cargo to regenerate the platform icons.
See [LICENSE.txt](LICENSE.txt) for terms and [ATTRIBUTION.md](../../ATTRIBUTION.md)
for credits.
