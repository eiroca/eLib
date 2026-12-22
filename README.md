# eLib

Delphi library and components, with a Lazarus/Free Pascal port.

eLib includes utilities for matrices and matrix math, math and statistics, CSV, URLs, counters, directory/file scanning, file/string utilities, progress bars, VCL components, database helpers, and more.

[More information at the official site](https://www.eiroca.net/elib)

## Repository layout

- `src/lib/` – core non-visual units: `eLibCore`, `eLibMath`, `eLibStat`, `eLibComplex`, `eLibHashList`, `eLibSystem`.
- `src/comp/` – VCL/LCL components.
- `src/libVCL/` – VCL UI helpers.
- `src/libDB/`, `src/libExt/`, `src/libLegacy/`, `src/libRX/`, `src/compLegacy/` – database, HTML extractor, legacy BDE components, Rx integration, and legacy components.
- `package/DelphiXE2/`, `package/DelphiXE7/`, `package/DelphiRio/` – Delphi package projects.
- `package/FPC/` – Lazarus packages.
- `test/` – Delphi DUnit test project.

## Building

### Delphi

Open the package group for your Delphi version from `package/DelphiXE2/`, `package/DelphiXE7/`, or `package/DelphiRio/` in the Delphi IDE and build the packages.

### Free Pascal / Lazarus

Build the core package:

```sh
lazbuild package/FPC/elibpackage.lpk
```

On Linux, `elibextpackage.lpk` and `ecomppackage.lpk` do not compile because the VCL/component units use the Windows-only `Windows` unit.

Generated build artifacts are placed under `package/FPC/eLib/`.

## Conditional compilation

- `LEGACY` enables the BDE-based legacy units (`eLibBDE` and `src/compLegacy/`). These also require BDE.
- `USE_RX` enables `eLibRX` and requires the third-party `RxParsing` unit.
- `eLibTAGExtractor` is only available on Delphi; under FPC it compiles as an empty unit.

## Tests

The FPCUnit suite covers all `src/lib/` units:

```sh
lazbuild test/lib/eLibLibTests.lpi
test/lib/eLibLibTests --all --format=plain --progress
```

`test/eLib_Tests.dpr` is a separate Delphi DUnit project targeting Win32/VCL. Build and run it from Delphi on Windows.

## License

GPL-3.0. See [COPYING](COPYING).
