# moi-icons

**0.5.0** for moi 2.0.0-beta.1 · [API reference](https://moi-meta.github.io/moi/v2.0.0-beta.1/#moi-icons@0.5.0) · [Registry](https://moi-meta.github.io/moi-registry/?package=moi-icons@0.5.0) · [For moi 1.1](https://github.com/moi-meta/moi-icons/tree/v0.4.0)

Tint and animate pixel-aligned vector icons for navigation, actions and playback.

This Scheme package uses public moi libraries. It adds no native plugin or permissions.

**Targets** Windows x64, Linux x64, macOS ARM64 and x64, Android ARM64 and x86-64

The [editor metadata](moi-editor.json) ships with this version. Run `moi deps .` in your project to load it in VS Code and Zed.

## Use in a project

Run from the directory containing `moi.json`.

```sh
moi add moi-icons@0.5.0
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

For the host checks, use [moi 2.0.0-beta.1](https://github.com/moi-meta/moi/blob/v2.0.0-beta.1/docs/testing.md#testing-an-app). Run `scheme --libdirs "src;../moi/scheme" --script tests/check.ss` from this repository beside a moi checkout. On Unix use a colon between directories. Build a deterministic archive with `moi publish . --output out`. The [MIT license](LICENSE) covers this package.

## Public API

Select a call for its parameters, return value, examples and source. For local help use `moi api list moi-icons`.

### `moi-icons`

`(import moi-icons:icons)`

| Call | Purpose |
| --- | --- |
| [`(icons/draw name x y size tint)`](https://moi-meta.github.io/moi/v2.0.0-beta.1/#moi-icons@0.5.0/draw) | Draw an icon centered at x and y with a positive logical size and a tint color. |
| [`icons/names`](https://moi-meta.github.io/moi/v2.0.0-beta.1/#moi-icons@0.5.0/names) | Inspect the bundled icon catalog. |
| [`(icons/path name)`](https://moi-meta.github.io/moi/v2.0.0-beta.1/#moi-icons@0.5.0/path) | Resolve a known icon symbol to its packaged SVG asset. Unknown names raise an error. |
| [`(icons/pulse name x y size tint progress)`](https://moi-meta.github.io/moi/v2.0.0-beta.1/#moi-icons@0.5.0/pulse) | Draw a centered icon with a size pulse. Animate progress from 0 to 1. |

### `moi-icons/catalog`

`(import moi-icons/catalog:catalog)`

| Call | Purpose |
| --- | --- |
| [`catalog/names`](https://moi-meta.github.io/moi/v2.0.0-beta.1/#moi-icons@0.5.0/catalog/names) | Inspect the bundled icon catalog. |
| [`(catalog/path name)`](https://moi-meta.github.io/moi/v2.0.0-beta.1/#moi-icons@0.5.0/catalog/path) | Resolve a known icon symbol to its packaged SVG asset. Unknown names raise an error. |
