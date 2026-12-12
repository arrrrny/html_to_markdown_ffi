## 1.4.0 - 2026-12-12

### zorphy 3 archetypes on zuraffa 8

- **`HtmConversion` is a zorphy 3 archetype.** The entity declares
  `@ZorphyEntity(principalKey: #id)` instead of the zorphy 2
  `@Zorphy(generateJson: true, generateCompareTo: true)`, and
  `htm_conversion.zorphy.dart` is regenerated against zorphy 3. The
  json_serializable `htm_conversion.g.dart` part is retired with it: zorphy 3
  generates the entity's wire codec itself.
- **The family rides zuraffa 8** (`^8.0.0-dev.23`): `zuraffa`, `zuraffa_ffi`
  and `zuraffa_ffi_platform` move together across every package.
  `zorphy_annotation` is pinned to `3.3.9` to match the builder and the
  committed generated entity, and `get_it` is a regular dependency of the
  packages whose DI registration the generated code uses.
- **The domain layer is adapted to the zuraffa 8 kernel.** `QueryParams`,
  `UpdateParams` and `ToggleParams` and the `Loggable`/`FailureHandler`
  mixins are gone (zuraffa#2176): the datasource and repository contracts take
  the request entity plus an optional `Visitor` for `get`, the patch entity
  for `update`, and a `ZorphyField` for `toggle`. The native datasource
  therefore reads the request directly instead of pulling it out of a params
  map.
- **All six member packages declare `resolution: workspace` again**, so the
  workspace resolves and `dart test` at the repository root runs the family
  suite.
- **The unreferenced 93 MB iOS static archives** are removed from
  `html_to_markdown_ffi_ios/native`; the xcframework is the iOS delivery
  surface.

## 1.3.2 - 2026-11-16

### macOS: the per-slice dylibs are back

- `html_to_markdown_ffi_macos` ships
  `native/macos-arm64/libhtml_to_markdown_ffi.dylib` and
  `native/macos-x64/libhtml_to_markdown_ffi.dylib` again. 1.3.0 retired them
  (issue [#6](https://github.com/arrrrny/html_to_markdown_ffi/issues/6)) on
  the grounds that the xcframework is the only macOS delivery surface —
  true for an app, false for everything else. An xcframework is an Xcode
  input: a plain Dart process cannot dlopen one, so a host that resolves the
  library by path (a widget test, a CLI, a locator chain) had no artifact
  left to find. Consumers probe these exact paths by name — zuraffa_browser's
  `NativeLibraryLocator` puts
  `html_to_markdown_ffi_macos/native/macos-<arch>/libhtml_to_markdown_ffi.dylib`
  third in its chain — so on a fresh machine every probe missed and the
  engine threw `MarkdownEngineUnavailableException` instead of ever reaching
  the download fallback.
- This is **not** the duplicate-engine problem #6 warned about. That was a
  *manual* embed + codesign build phase copying a dylib into
  `Contents/Frameworks` beside the SPM-embedded framework. Nothing here
  embeds anything: the dylib is only ever opened by path, and the platform
  loader's chain is unchanged, so an app that links the xcframework keeps
  reaching the symbols through `DynamicLibrary.process()`.
- `scripts/build_native.sh` emits both slices and normalises each one —
  `install_name_tool -id @rpath/…` to replace the build-tree install id
  cargo bakes in, then an ad-hoc signature, without which arm64 will not
  dlopen. Rebuild with `./scripts/build_native.sh macos`.
- The macOS adapter's delivery test now locks the dylibs in rather than
  asserting their absence.
- **The same binaries ship in `html_to_markdown_ffi_platform/native/macos-<rid>/`**,
  which is what a consumer with only `html_to_markdown_ffi` resolves through.
  The loader probes that copy as step 8 of its chain and
  `downloadIfNeeded()` short-circuits on it, so a plain-Dart macOS host needs
  no environment variable, no `~/.html_to_markdown_ffi/` cache and no GitHub
  download. The probe is correct only because it checks for a real symbol:
  `DynamicLibrary.process()` and `executable()` open on any process whether
  or not the symbols exist, so the bundled copy would otherwise be
  unreachable — and an app that embeds the macOS xcframework keeps using the
  linked copy instead of loading a second one.
- `resolution: workspace` is now declared by all six member packages. Without
  it pub refuses to resolve the workspace, so `dart test` at the repository
  root aborted before running a single test — and with it, `scripts/
  test_all.sh` runs its first stage again.

## 1.3.1 - 2026-11-16

### Dependencies

- The family rides the unified zuraffa line at `^7.5.0` — `zuraffa`, `zuraffa_ffi`
  and `zuraffa_ffi_platform` move to `^7.5.0` across every package, aligning the
  declared constraints to the versions already resolved by the 1.3.0 lockfile.
  No code changes; the full suite passes unchanged against 7.5.0.

## 1.3.0 - 2026-11-16

### macOS: the raw dylibs are retired

- **The xcframework is now the only macOS delivery surface** (issue
  [#6](https://github.com/arrrrny/html_to_markdown_ffi/issues/6)). The
  `native/macos-arm64` and `native/macos-x64` `libhtml_to_markdown_ffi.dylib`
  copies no longer ship in `html_to_markdown_ffi_macos`; the Swift package's
  `binaryTarget` over `Frameworks/libhtml_to_markdown_ffi.xcframework` is the
  sole macOS path. The platform loader (`html_to_markdown_ffi_platform`) drops
  the bundled-`native/` probe and the macOS sibling-adapter probe to match. A
  consumer upgrading from a pre-SPM integration should delete any manual
  embed/codesign build phase that copies a raw dylib into
  `Contents/Frameworks` and re-signs it — keeping it beside the SPM
  integration ships two copies of the engine and a CodeSign step that fails
  with `errSecInternalComponent`. See the macOS package README's new
  "Migrating to SPM embedding" section.

### Dependencies

- **The family rides the unified zuraffa line at `^7.3.8`** — `zuraffa` and
  `zuraffa_ffi_platform` move to `^7.3.8` across every package (fleet
  `zuraffa_*` upgrade sweep).
- **Toolchain and dev dependencies refreshed to their latest for this
  release**: `lints` `^4.0.0 → ^6.1.0`, `build_runner` `2.16 → 2.17`, `build`
  `4 → 5`, `json_serializable` `6.15.2`, `analyzer` `14.7`,
  `zorphy_annotation` `→ ^2.4.6`, plus `archive`, `crypto`, `hive_ce`,
  `posix`, `web` and others. None of these ship in a published package — they
  are dev/build-time only — and the full suite passes unchanged against them.
  `built_collection` stays at `5.1.2`: `6.0.0` is held back by a transitive
  parent's constraint, tracked in [#12](https://github.com/arrrrny/html_to_markdown_ffi/issues/12).

### Release tooling

- `scripts/prepare_for_publish.sh` refuses to run from a stale master (behind
  `origin/master`) or from any branch other than master (issue
  [#5](https://github.com/arrrrny/html_to_markdown_ffi/issues/5)).
- `scripts/publish.sh` aborts the whole run when a target version is already
  on pub.dev, instead of skipping that package and exiting 0 — the behaviour
  that masked the 1.2.8 release-history fork.

## 1.2.9 - 2026-10-29

- Recovery release. Folds the `native_library` restore and the unified
  zuraffa family line into a single note after the 1.2.8 publish; no API
  changes.

## 1.2.8 - 2026-10-29

### Dependencies

- The whole fleet rides the unified zuraffa family line: `zuraffa` moves from `^7.2.0` to `^7.3.0` in every package, and `html_to_markdown_ffi_platform` takes `zuraffa_ffi_platform: ^7.3.0` (previously `^0.2.1` — the platform-interface package joined the family's unified version line). No code changes.

# Changelog

## 1.2.7 - 2026-10-21

- **The app-facing package is pure Dart again** (spec
  `004-pure-dart-umbrella`).

  1.2.4 turned `html_to_markdown_ffi` into a Flutter plugin, and a package
  that carries a `flutter: plugin:` manifest asks for the Flutter SDK:
  pub.dev refuses to publish it without an `environment: flutter:`
  constraint, and *any* value of that constraint makes it unresolvable for
  a consumer that has a plain Dart SDK.

      Because resolve_test_umbrella depends on html_to_markdown_ffi >=1.2.4
      which requires the Flutter SDK, version solving failed.

  The family now splits the way `dart_curl` and `dart_curl_flutter` do — the
  engine is pure Dart, the plugin is the Flutter-specific wrapper:

  | Consumer | Declare | Flutter SDK |
  | -------- | ------- | ----------- |
  | A Flutter app | `html_to_markdown_ffi_flutter: ^1.2.7` | required |
  | A CLI, server or worker | `html_to_markdown_ffi: ^1.2.7` | **not** required |

  - `html_to_markdown_ffi` is the engine. Pure Dart, no plugin manifest, and
    the app-facing API is unchanged: `convert()`, `ConversionOptions`,
    `HeadingStyle`, `LinkStyle`, `CodeBlockStyle`, the service facade and
    the DI registration all keep their names and their import path
    `package:html_to_markdown_ffi/html_to_markdown.dart`.
  - `html_to_markdown_ffi_flutter` is the new Flutter plugin. It carries the
    plugin manifest, names the Android, iOS, and macOS adapters as their
    platform's `default_package`, and re-exports the engine's API — and the
    three adapters' registration helpers — under one name.

  One dependency either way, and no project-file change on either side.

  A pure-Dart consumer that already declares `html_to_markdown_ffi: ^1.2.1`
  resolves 1.2.7 and is unblocked: the constraint admits it.

  **Breaking for a Flutter app.** A Flutter app that declared
  `html_to_markdown_ffi` to get the native library linked in now declares
  `html_to_markdown_ffi_flutter` instead. It is still one dependency, still
  no project-file change, and the adapter resolution is unchanged.

## 1.2.6 - 2026-10-21

- **The pure-Dart entry point carries the conversion.** The
  `html_to_markdown_ffi_platform` 1.2.5 that reached pub.dev was published
  from an earlier state of the family and shipped without
  `lib/convert.dart`, so the entry point it offered had no conversion to
  call. 1.2.6 carries the intended content: `convert()`,
  `convertAsync()` and `nativeConverterAvailable`, over the same
  in-process `dart:ffi` bridge the rest of the family uses.

  A consumer that declares `html_to_markdown_ffi_platform: ^1.2.5` resolves
  1.2.6 — the constraint admits it — and gets the conversion. The other four
  members were published correctly at 1.2.5 and are unchanged here.

## 1.2.5 - 2026-10-21

- **A pure-Dart consumer is no longer locked out of the family** (spec
  `003-pure-dart-consumer-reachability`).

  1.2.4 made the app-facing package depend on the Flutter SDK. The cost was
  real: pub treats an `environment: flutter:` constraint and a
  `flutter: {sdk: flutter}` dependency as hard requirements, so a consumer
  with a plain Dart SDK could not resolve the family at all:

      Because html_to_markdown_ffi_macos >=1.2.3 which requires the Flutter
      SDK, version solving failed.

  A pure-Dart consumer was therefore pinned to 1.2.3 forever — every later
  release was invisible to it.

  A package cannot be both a Flutter plugin and pure-Dart-resolvable:
  pub.dev refuses to publish a package that carries a `flutter: plugin:`
  manifest without an `environment: flutter:` constraint, and *any* value of
  that constraint — whatever version it names — makes the package
  unresolvable for a standalone Dart SDK. The two requirements are
  incompatible.

  So the family grows a second entry point, and both are one dependency with
  no project-file change:

  - **A Flutter app** depends on `html_to_markdown_ffi`. The native library
    is linked in by the family itself — unchanged, and still one dependency.
  - **Everything else** — a CLI, a server, a background worker — depends on
    `html_to_markdown_ffi_platform`, which asks for no Flutter SDK and
    declares no plugin manifest.

  The shared package was already the family's Flutter-free core; what it
  lacked was a way to *use*. It now offers the conversion directly:

  ```dart
  import 'package:html_to_markdown_ffi_platform/html_to_markdown_ffi_platform.dart';

  final result = convert('<h1>Hello</h1>');
  ```

  The conversion runs over the same in-process `dart:ffi` bridge the
  federated adapters and the app-facing package use, so it is the same
  conversion — not a second implementation. The app-facing package's own
  `convert()` additionally prefers a registered platform adapter over the
  direct bridge, which a pure-Dart consumer has no way to register.

  Verified both ways: a consumer with a standalone Dart SDK resolves
  `html_to_markdown_ffi_platform` alone, analyzes clean, compiles to an
  executable and converts; a Flutter app resolves the three platform
  adapters on its own and links the native library into the macOS app
  bundle, the iOS simulator build and the Android APK.

- **The Flutter SDK floor drops from `>=3.41.0` to `>=3.27.0`** on the four
  packages that carry a plugin manifest. The old floor was the Flutter
  version that happened to be installed when the constraint was written, not
  a requirement the family has. `>=3.27.0` is where Flutter's Swift Package
  Manager support for plugins landed, and it is what `dart_curl_flutter`
  already declares in this ecosystem.

- The app-facing package no longer depends on the Flutter SDK. Nothing in
  the family imports `package:flutter` — the three adapters are pure Dart
  that ship prebuilt artifacts (an xcframework for iOS and macOS, `jniLibs`
  for Android).

- The unused `mocktail` dev-dependency is dropped from the workspace root.

## 1.2.4 - 2026-10-21

- **One dependency is now enough** (spec `001-zero-touch-native-distribution`).
  The app-facing package is a real federated plugin: it declares
  `default_package` for android, ios and macos, and depends on the three
  adapters. Flutter resolves the implementations on the consumer's behalf.

  Before this release the app-facing package was a plain Dart package with no
  `flutter: plugin:` block, so a consumer who added only
  `html_to_markdown_ffi` resolved **zero** Flutter plugins and got no native
  library at all — they had to declare the adapters themselves, which is
  itself a project-file change.

  ```yaml
  dependencies:
    html_to_markdown_ffi: ^1.2.4
  ```

  The adapters could not simply be depended on from the app-facing package,
  because they import the shared FFI stack (the native loader, the bindings,
  the port contract, the models, the visitor and the typed exceptions) *from*
  the app-facing package. Wiring `default_package` while that dependency
  pointed the other way would have made pub see a cycle. So the shared stack
  moves down into `html_to_markdown_ffi_platform`, which every adapter
  already depends on:

      html_to_markdown_ffi                    -> platform, android, ios, macos
      html_to_markdown_ffi_{android,ios,macos} -> platform
      html_to_markdown_ffi_platform           -> zuraffa_ffi_platform

  The supported consumer import path
  `package:html_to_markdown_ffi/html_to_markdown.dart` still exports the same
  names.

- The workspace now resolves `zuraffa_ffi` and `zuraffa_ffi_platform` from
  pub.dev (`^0.2.1`) instead of a local path override, so the scenarios
  assert against the published package — the same artifact a consumer
  resolves. `zuraffa_ffi` 0.2.1 is itself the one-dependency release: the
  app-facing package pulls the platform core and the three platform
  adapters in, so nothing in this family pulls a second copy of the shared
  FFI stack.

- **Dependencies moved to their latest releases**: `zuraffa` is at `^7.2.0`
  (the current latest), `zorphy_annotation` and `zorphy` are at `^2.4.4`
  (was `^2.4.3`), and the shared FFI core is at `zuraffa_ffi_platform
  ^0.2.1` — the release that carries the port contract, and therefore the
  one the family's envelope alias resolves against.

- **One dependency really is one dependency** (spec
  `002-one-dependency-umbrella`). The app-facing package now re-exports the
  three adapters, so the whole family's public API — the conversion
  contract, the facade, and the Android, iOS and macOS registration
  helpers — is reachable from `package:html_to_markdown_ffi/
  html_to_markdown_ffi.dart` alone:

  ```dart
  import 'package:html_to_markdown_ffi/html_to_markdown_ffi.dart';

  registerMacosHtmlToMarkdownFfiDependencies(
    getIt,
    channel: MacosHtmlToMarkdownFfiChannel.native(),
  );
  ```

  Before this release that call needed a second dependency on
  `html_to_markdown_ffi_macos` (and a different one per platform). The
  adapters were already in the dependency graph, so this only surfaces
  what the consumer already had; it adds no new edge and keeps the graph
  acyclic.

## 1.2.3 - 2026-10-20

- **Zero-touch native distribution** (spec `001-zero-touch-native-distribution`):
  the macOS, iOS and Android adapters now ship the Rust native library inside
  the plugin package, so a consumer app adds the dependency and nothing else —
  no Podfile entry, no xcconfig, no `-force_load` flag, no `jniLibs` copy in
  the app project, no Gradle edit.
  - **iOS 1.2.2's zero-touch claim was broken twice over, and is fixed here.**
    The product was named `html_to_markdown_ffi_ios` with underscores, but
    Flutter's Swift Package Manager integration looks a plugin's product up by
    the plugin name with underscores turned into dashes — the product name
    becomes the CFBundleIdentifier, which cannot contain underscores. And the
    product was `static`, so SwiftPM copied the binary target's archive into
    the build but never linked it: nothing referenced `htm_convert` by name,
    the linker dead-stripped it, and the finished app exported **zero**
    `htm_*` symbols. The product is now `html-to-markdown-ffi-ios` and
    `type: .dynamic`, and a small C target (`html_to_markdown_ffi_ios_anchor`)
    holds the reference `void (*const html_to_markdown_ffi_ios_link_anchor)(void)
    = htm_convert;` that keeps the archive in the link.
  - **macOS** now uses the same shape as the fixed iOS adapter: a Swift package
    (`macos/html_to_markdown_ffi_macos/Package.swift`) with a `binaryTarget`
    over `Frameworks/libhtml_to_markdown_ffi.xcframework` (universal
    `arm64` + `x86_64` static archive exporting the `htm_*` C API), a
    `html-to-markdown-ffi-macos` dynamic product, a
    `html_to_markdown_ffi_macos_anchor` C target, plus `ffiPlugin: true`. The
    symbols reach Dart through `DynamicLibrary.process()`.
  - **Android** ships `libhtml_to_markdown_ffi.so` for `armeabi-v7a`,
    `arm64-v8a` and `x86_64` under `android/src/main/jniLibs/<abi>/`, with a
    Gradle module that packages those `jniLibs`, plus `ffiPlugin: true`.
- **Shared envelope**: `html_to_markdown_ffi_platform` now depends on
  `zuraffa_ffi_platform` and its envelope is an alias of the shared
  `PlatformFfiEnvelope` instead of a byte-identical copy of it. The public
  name `PlatformHtmlToMarkdownFfiEnvelope` is preserved.
- **Dependencies**: `zuraffa` widened to `^7.2.0`, `zorphy_annotation` to
  `^2.4.3`.
- **Workspace**: the five packages resolve through one pub workspace with
  one shared lockfile.

## 1.2.1 - 2026-09-23

- Widened the `zuraffa` constraint from `^6.2.2` to `^7.0.0` across all five
  packages so the family resolves alongside zuraffa 7.x. No API changes — the
  full suite passes unchanged against 7.0.1.

## 1.2.0 - 2026-09-13

- **Zuraffa migration (spec 064 / issue zuraffa#687)**: rebuilt as a
  zuraffa-native federated plugin monorepo — `html_to_markdown_ffi` (app),
  `html_to_markdown_ffi_platform` (envelope core), and
  `html_to_markdown_ffi_android` / `_ios` / `_macos` adapters.
- Public API preserved: `convert()`, `ConversionOptions`,
  `ConversionResult`, `Visitor`, exceptions, and every pre-existing
  `package:html_to_markdown_ffi/...` import path keep working unchanged.
- Native binaries moved from the app package `native/` into the federated
  adapters (byte-for-byte the same artifacts). The loader chain gains an
  additive adapter-resolver seam; env var, legacy bundle, cache, Cargo
  workspace, and download paths are preserved.
- New zuraffa stack: `HtmlToMarkdownFfiPort` / `HtmlToMarkdownFfiService`
  / `registerHtmlToMarkdownFfiDependencies`, generated domain
  (`HtmConversion` entity, repository, datasource, use case via
  `zfa entity create` + `zfa make`); the datasource wraps the preserved
  dart:ffi bridge.
- Dependency: new hosted `zuraffa` dependency; `ffi` / `http` unchanged.
- Known behavior preserved from 1.1.0: the `Visitor` bridge remains the
  documented stub (visitors are accepted; rendering is default).

## 1.1.0 - 2026-08-05

- Bake prebuilt native binaries into the package (`native/`): macOS arm64 + x64
  dylibs, iOS static libs (device arm64, simulator arm64 + x64), and Android
  `.so` files (arm64-v8a, armeabi-v7a, x86_64).
- `NativeLibrary` now loads the bundled binary automatically; the GitHub
  release download remains as a fallback for platforms without bundled
  artifacts.

## 1.0.1

- Add `~/.html_to_markdown_ffi/` to native library search paths
- Add auto-download from GitHub release when library not found
- Support `HTML_TO_MARKDOWN_FFI_LIB_PATH` and `HTML_TO_MARKDOWN_FFI_VERSION` env vars

## 1.0.0 (2026-05-10)

- Initial release of the Dart/Flutter bindings for html-to-markdown.
- Core `convert()` function with `dart:ffi` bindings to the Rust engine.
- Full `ConversionOptions` support (43 fields, matching Rust core).
- `ConversionResult` with metadata, tables, images, warnings, and document structure.
- `Visitor` abstract class with 38 element-level callbacks.
- Comprehensive test suite: 76 tests across 9 files (smoke, conversion, options, metadata, result, visitor, edge cases, real-world, structure).
- Platform support: macOS, Linux, Windows, Android, iOS.
- 150-280 MB/s throughput via Rust FFI.