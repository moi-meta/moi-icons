# moi-icons

Tint and animate pixel-aligned vector icons for navigation, actions and playback.

Requires moi 0.34.0 or later in 0.x. Supports Windows x64, Android ARM64 and Android x86_64. Uses public moi libraries with no native plugins, permissions or external dependencies.

```sh
moi add moi-icons@0.1.0
```

```scheme
(import (prefix (moi-icons) icon/))
(icon/draw 'heart 48 48 28 #xe55673)
```

Draw from a canvas painter. Coordinates refer to the center in logical pixels and tint is an RGB integer. `pulse` takes one more argument, animation progress from 0 to 1. Use `draw` when reduced motion is enabled. Keep the accessible label, event and tap target on the surrounding button. Importing the package includes its SVG masks and enables the SDK image decoder.

`names` lists the symbols. `(path 'heart)` returns a namespaced path for the canvas SVG API. Icons include the playback masks originally developed for Sona.

`add` · `back` · `calendar` · `check` · `close` · `edit` · `expand` · `filled` · `film` · `folder` · `forward` · `heart` · `home` · `menu` · `music` · `next` · `one` · `pause` · `play` · `playlist` · `previous` · `queue` · `repeat` · `save` · `search` · `shrink` · `shuffle` · `silent` · `sound` · `star` · `tracks` · `trash`

## Development

Run the host checks with `scheme --libdirs "src;../moi/scheme" --script tests/check.ss` from this repository beside a moi checkout. On Unix use a colon between directories. Build a deterministic archive with `moi publish . --output out`. The [MIT license](LICENSE) covers this package.
