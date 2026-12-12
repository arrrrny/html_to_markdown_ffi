# Publish Configuration for `html_to_markdown_ffi`

<!-- Managed with the publish-manager skill. Edit if the workflow changes. -->

## Package Manager

- **Type**: `pub.dev`
- **Packages** (in publish order — the shared core first; the adapters, the
  pure-Dart engine and the Flutter plugin declare their in-family
  dependencies hosted):
1. `html_to_markdown_ffi_platform`
2. `html_to_markdown_ffi_android`
3. `html_to_markdown_ffi_ios`
4. `html_to_markdown_ffi_macos`
5. `html_to_markdown_ffi` — the pure-Dart engine
6. `html_to_markdown_ffi_flutter` — the Flutter plugin (last: it depends on
   the engine and on all three adapters)
- **All packages are public**

## Scripts

- **Pre-publish**: `./scripts/prepare_for_publish.sh <version>` — creates `publish-<version>` branch, bumps all package versions + in-family constraints, propagates the root CHANGELOG entry into each package, commits
- **Publish**: `./scripts/publish.sh` — dry-run + publish per package in order, waits for pub.dev propagation (needs flutter/dart on PATH)
- **Post-publish**: `./scripts/push_to_master.sh -f` — merges the publish branch to master, tags, pushes, deletes the branch
- **Assert tag**: `git ls-remote --tags origin <version>` must be non-empty before the release is called complete
- **Restore dev**: `./scripts/restore_dev_setup.sh` — puts `resolution: workspace` back on every member after the publish merge; without it the workspace no longer resolves
- **Lock**: `dart pub get --enforce-lockfile` must pass after the restore

## Workflow

1. Write the release notes as a `## <version>` entry at the TOP of the root `CHANGELOG.md`
2. `./scripts/prepare_for_publish.sh <version>`
3. `git push origin publish-<version>`
4. `bash scripts/publish.sh` (allow 10-30 min: propagation waits between packages)
5. `bash scripts/push_to_master.sh -f`
6. `bash scripts/restore_dev_setup.sh` then `dart pub get --enforce-lockfile`, and commit the restore

## Notes

- `zikzak`-style sibling path overrides never need converting: pub ignores `dependency_overrides` when publishing.
- Sibling packages fail `dart pub publish --dry-run` until their hosted in-family dependencies exist on pub.dev — publish in order and each dry-run goes green in turn.
- While the family depends on a zuraffa prerelease (`8.0.0-dev.x`), the dry-run exits 65 on advisory warnings alone ("should themselves be published as a pre-release", plus the deliberate exact `zorphy_annotation` pin). `publish.sh`'s retry loop reads that as a propagation failure and waits 20 minutes before aborting (issue #19). The 1.4.0 legs were driven accepting a dry-run whose only findings are warnings, then `dart pub publish --force`. A prerelease family version is not an option: the in-family `^<version>` constraints would not resolve it.
- Root `dart pub get` does not resolve on the publish branch (members are stripped of `resolution: workspace`); resolve the release tree per package. The family test suite runs against master, whose code is identical to the release commit (the release commit only touches pubspec versions and CHANGELOGs).
- `dart format --set-exit-if-changed` is red on this repo under the current formatter and was already red at 1.3.2; it is not a release gate until the tree is reformatted once.
- `prepare_for_publish.sh` accepts only `X.Y.Z`; a prerelease family version (`1.5.0-dev.27`) needs a patched copy of the script with `(-[0-9A-Za-z.-]+)?` appended to its semver regex.
- The workspace root's in-family constraints must track the family version: a caret on a stable version does not admit a prerelease, so after a `1.5.0-dev.x` release the root needs `^1.5.0-dev.x` or `dart pub get` stops resolving the workspace. `restore_dev_setup.sh` runs `dart pub get`, so fix the root constraints before it (or expect its last step to fail).
- A publish of a package carrying large native archives (iOS: 27 MB) can spend 10+ minutes compressing/uploading at full CPU; that is not a stall.
