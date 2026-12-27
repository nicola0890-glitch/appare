# Third-party notices

Appare has a license of its own, `LICENSE.md`. It contains the work of the people below, which stays under their licenses: nothing in
`LICENSE.md` limits them. Thank you all.

The full texts are in the folder `licenses`:
- `SwiftPeek-MIT.txt` and `SwiftPeek-APACHE.txt`: the project Appare goes on from;
- `crates.txt`: every Rust crate Appare is made with, with its license, its address and its copyright notices;
- `runtime.txt`: the Rust standard library, musl, mingw-w64 and LLVM, which the compilers link into the programs;
- the others: the fonts, the icons and the Unicode data.

## SwiftPeek
Appare is based on [SwiftPeek](https://github.com/Michalogene/swiftpeek) by Michalogene and its contributors, version 0.4.0, with
changes in the whole of it, listed in the changelog. SwiftPeek is `MIT OR Apache-2.0`, © 2026 The SwiftPeek contributors:
`licenses/SwiftPeek-MIT.txt` and `licenses/SwiftPeek-APACHE.txt`. Appare is not affiliated with its authors.

## Code linked into `appare.exe` (Stage 1)
| Component | License | Use |
|---|---|---|
| [tree-sitter](https://github.com/tree-sitter/tree-sitter) (runtime, Rust binding) | MIT | incremental parsing |
| [tree-sitter-swift](https://github.com/alex-pinkus/tree-sitter-swift) (grammar) | MIT | Swift grammar |
| [windows-sys](https://github.com/microsoft/windows-rs) | MIT OR Apache-2.0 | Win32 bindings (`shell-win`) |

## Code linked into `appare.exe` (Stage 4)
| Component | License | Use |
|---|---|---|
| [parley](https://github.com/linebender/parley) 0.14 | Apache-2.0 OR MIT | text layout (ADR-0003) |
| [vello_cpu](https://github.com/linebender/vello) 0.5 | Apache-2.0 OR MIT | CPU rasterizer (ADR-0004) |
| [fearless_simd](https://github.com/linebender/fearless_simd) 1.3 | Apache-2.0 OR MIT | SIMD abstraction, pinned to the scalar level |
| [png](https://github.com/image-rs/image-png) 0.18 | MIT OR Apache-2.0 | PNG encoding / decoding |
| [zune-jpeg](https://github.com/etemesi254/zune-image) 0.5 (and `zune-core` 0.5) | MIT OR Apache-2.0 OR Zlib | JPEG decoding of image assets, scalar paths only (Stage 14b, ADR-0026) |
| [qrcodegen](https://github.com/nayuki/QR-Code-generator) 1.8 | MIT | QR codes of `CIFilter` (Stage 20a, ADR-0034) |

Their transitive dependencies (Linebender `skrifa`, `read-fonts`, `peniko`, `kurbo`, `color`,
`harfrust`, ICU4X segmentation data, `fdeflate`, `miniz_oxide`, `crc32fast`…) are permissive
(MIT, Apache-2.0, Zlib, Unicode-3.0); `licenses/crates.txt` has them all. Since
Stage 14a `read-fonts` (project fonts) and `fdeflate` (PDF streams) are also direct
dependencies, with the same versions (ADR-0025).

## Code linked into the Linux program (ADR-0038)
The static program for cloud sessions also holds the C library and the unwinder that come with the Rust target
`x86_64-unknown-linux-musl`.

| Component | License | Use |
|---|---|---|
| [musl](https://musl.libc.org) 1.2.5 | MIT, © 2005-2020 Rich Felker, et al. | C library |
| [LLVM libunwind](https://github.com/llvm/llvm-project/tree/main/libunwind) | Apache-2.0 WITH LLVM-exception | stack unwinding |

## Code linked into the Windows program of the plugin
| Component | License | Use |
|---|---|---|
| [mingw-w64](https://www.mingw-w64.org) runtime and winpthreads | its own permissive licenses, © the mingw-w64 project and others | C runtime |
| [LLVM compiler-rt and libunwind](https://llvm.org) | Apache-2.0 WITH LLVM-exception | arithmetic helpers, stack unwinding |

## Code linked into all the programs
| Component | License | Use |
|---|---|---|
| [Rust standard library](https://github.com/rust-lang/rust) | MIT OR Apache-2.0, © The Rust Project Developers | standard library |

## Release plugin
`cargo xtask plugin` ships the same files as the release archive, next to both programs.

## Development-only
`insta` (Apache-2.0) for snapshot tests; `kurbo` (Apache-2.0 OR MIT, already linked through
`vello_cpu`) in the `xtask` symbol compiler; `miniz_oxide` (MIT OR Zlib OR Apache-2.0) and
`crc32fast` (MIT OR Apache-2.0), already in the tree, for the release zip of `xtask dist`.

## Release archive
The `appare-<version>-<target>.zip` built by `cargo xtask dist` ships this file,
`LICENSE.md` and the licenses named above; those of the fonts, icons and data are (`licenses/Inter-OFL.txt`,
`licenses/Noto-OFL.txt`, `licenses/NotoJP-OFL.txt`, `licenses/NotoWorld-OFL.txt`, `licenses/NotoEmoji-OFL.txt`,
`licenses/Unicode-LICENSE.txt`, `licenses/Phosphor-LICENSE.txt`, `licenses/Lucide-LICENSE.txt`) next to `appare.exe`.

## Bundled fonts
| Asset | License | Where |
|---|---|---|
| Inter 4.1 variable (`InterVariable.ttf`, Rasmus Andersson, from github.com/rsms/inter tag v4.1) | SIL Open Font License 1.1 | `assets/fonts/inter/` (license text in `LICENSE.txt`), embedded in `appare.exe` |
| Noto Sans Arabic and Noto Sans Hebrew (subsets; The Noto Project Authors, from github.com/google/fonts) | SIL Open Font License 1.1 | `assets/fonts/noto/` (license text in `LICENSE.txt`, how they were reduced in `README.md`), embedded in `appare.exe` |
| Noto Sans JP (variable, The Noto Project Authors, from github.com/google/fonts) | SIL Open Font License 1.1 | `assets/fonts/noto-jp/` (license text in `LICENSE.txt`), a file next to the programs of the plugin, not embedded |
| Noto Sans for 20 more scripts and Noto Color Emoji (reduced; The Noto Project Authors, from github.com/google/fonts) | SIL Open Font License 1.1 | `assets/fonts/noto-world/` (license texts in `LICENSE.txt` and `LICENSE-emoji.txt`, origin in `README.md`), files next to the programs of the plugin, not embedded |

## Bundled data
| Data | License | Where |
|---|---|---|
| Unicode CLDR: names of months and days, formats of dates and numbers, plural rules, of 67 locales | Unicode License v3 | `crates/interp/src/locale/`, `crates/interp/src/strings.rs` (license text in `assets/data/unicode/LICENSE.txt`), embedded in `appare.exe` |
| ICU4X dictionaries for the words of Thai, Lao, Khmer and Burmese (`icu_segmenter_data`) | Unicode License v3 | embedded in `appare.exe` |

## Bundled icons (Stage 5)
Only the SVG files used by `crates/symbols/mapping.txt` are vendored; `cargo xtask symbols`
compiles them into `crates/symbols/data/symbols.bin`, embedded in `appare.exe`.

| Asset | License | Where |
|---|---|---|
| Phosphor Icons 2.1.1 (`@phosphor-icons/core`, regular / bold / fill weights) | MIT | `assets/symbols/phosphor/` (license text in `LICENSE`) |
| Lucide 1.91.0 (`lucide-static`) | ISC | `assets/symbols/lucide/` (license text in `LICENSE`) |

## Fonts (planned, not yet bundled)
| Asset | License |
|---|---|
| Source Serif 4 (Adobe) | SIL Open Font License 1.1 |
| JetBrains Mono | SIL Open Font License 1.1 |
| Nunito | SIL Open Font License 1.1 |

The full license texts are shipped next to each asset under `assets/` when it is added.
No Apple fonts, SF Symbols or device images are distributed.
