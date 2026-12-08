<p align="center">
  <img src="assets/app-icon/hicolor/128x128/apps/org.openw4.aematerial.png" width="128" height="128" alt="AE-Material icon, three stacked teal material layers">
</p>

# AE-Material

AE-Material is OpenW4's node-based procedural material editor, based on
MaterialCraft by the ArtCraft Team and contributors. Build tileable PBR materials,
preview them in 2D and 3D, and export texture maps from the editor or the CLI.

## Build from source

Install Rust 1.95 or newer, then run:

```sh
git clone https://github.com/OpenW4/AE-Material.git
cd AE-Material
cargo run --release -p materialcraft
cargo run --release -p materialcraft-cli -- --help
```

The Cargo package names above are internal. The built executables are
`ae-material` and `ae-material-cli`. For the browser, run `trunk serve` from
`apps/materialcraft-web`.

## Create and export a material

Open [the atomic example](examples/atomic_sample.sbs) in the editor, or create
and export a PBR project with the CLI:

```sh
ae-material-cli new pbr surface.sbs --name Surface
ae-material-cli export surface.sbs textures --format png --depth 16
```

The editor uses `.sbs` for projects, `.mcraft` for self-contained projects and
`.mcmat` for published materials. Numerical compatibility with every SBS graph
has yet to be established. See the [primitive workflow](docs/atomic-workflow.md)
and [roadmap](ROADMAP.md).

## Downloads and support

- [OpenW4 releases](https://github.com/OpenW4/AE-Material/releases)
- [Packaging acceptance artifacts](https://github.com/OpenW4/AE-Material/actions/workflows/packaging-acceptance.yml)
- [Issue tracker](https://github.com/OpenW4/AE-Material/issues)
- [Architecture](docs/architecture.md) and [automation protocol](docs/control-protocol.md)

The packaging acceptance workflow builds a Windows MSI and portable ZIP, a Linux
AppImage and tarball, and a macOS DMG and CLI ZIP. Acceptance artifacts are for
testing. The in-app updater and Linux AppImage update metadata use this repository's
GitHub Releases.

The desktop app keeps its own AE-Material profile. Set `AE_MATERIAL_DATA_DIR`
to use a dedicated data directory. The Windows portable ZIP can run directly
after extraction and uses the AE-Material profile by default.

## License and credits

Code is available under [MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE).
See [NOTICE](NOTICE) and [attributions](ATTRIBUTION.md) for the original project
and bundled resources.
