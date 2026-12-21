# moi-icons

Use [moi-icons 0.3.0](https://github.com/moi-meta/moi-icons/tree/v0.3.0) with [moi 0.85](https://github.com/moi-meta/moi/blob/v0.85.0/docs/sdk-upgrades.md). The catalog also admits 1.0.0-rc.1, 1.0.0-rc.2 and stable 1.0.x. For an older SDK, keep [0.2.1](https://github.com/moi-meta/moi-icons/tree/v0.2.1) and its original pins.

Tint and animate pixel-aligned vector icons for navigation, actions and playback.

This Scheme package uses public moi libraries. It adds no native plugin or permissions.

**Targets** Windows x64, Linux x64, macOS ARM64 and x64, Android ARM64 and x86-64

The [editor metadata](moi-editor.json) ships with this version. Run `moi deps .` in your project to load it in VS Code and Zed. For an older SDK, keep the [previous release](https://github.com/moi-meta/moi-icons/releases/tag/v0.2.0).

## Use in a project

Run from the directory containing `moi.json`.

```sh
moi add moi-icons@0.3.0
```

```scheme
(import moi-icons:icons)

(defn draw-favorite [x y]
  (icons/draw 'heart x y 28 #xe55673))
```

Draw from a canvas painter. Coordinates refer to the center in logical pixels and tint is an RGB integer. `pulse` takes one more argument, animation progress from 0 to 1. Use `draw` when reduced motion is enabled. Keep the accessible label, event and tap target on the surrounding button. Importing the package includes its SVG masks and enables the SDK image decoder.

`names` lists the symbols. `(path 'heart)` returns a namespaced path for the canvas SVG API. Icons include the playback masks originally developed for Sona.

`add` · `back` · `calendar` · `check` · `close` · `edit` · `expand` · `filled` · `film` · `folder` · `forward` · `heart` · `home` · `menu` · `music` · `next` · `one` · `pause` · `play` · `playlist` · `previous` · `queue` · `repeat` · `save` · `search` · `shrink` · `shuffle` · `silent` · `sound` · `star` · `tracks` · `trash`

See [Sona](https://github.com/moi-meta/moi/tree/main/examples/sona) for a working example.

## Development

For the host checks, use [moi 0.61.0 or later](https://github.com/moi-meta/moi/blob/main/docs/testing.md#testing-an-app). Run `scheme --libdirs "src;../moi/scheme" --script tests/check.ss` from this repository beside a moi checkout. On Unix use a colon between directories. Build a deterministic archive with `moi publish . --output out`. The [MIT license](LICENSE) covers this package.
