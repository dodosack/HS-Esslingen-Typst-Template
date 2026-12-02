# HSE Thesis Template (Typst)

Unofficial Typst port of the Hochschule Esslingen thesis template.

**Preview:** [`example.pdf`](example.pdf), a filled-in example thesis.

## Setup

Use either the [Typst CLI](https://github.com/typst/typst#installation) or VS Code with the [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) extension. Both use the same Typst compiler and produce identical PDFs.

## Build

```
cd classic
typst compile thesis.typ
```

Fill in `classic/metadata.typ`, write chapters in `classic/content/`. Source of the example: `example/thesis.typ` (build with `typst compile --root . example/thesis.typ example.pdf`).

MIT licensed. The HSE logo belongs to Hochschule Esslingen and is not covered by the license.
