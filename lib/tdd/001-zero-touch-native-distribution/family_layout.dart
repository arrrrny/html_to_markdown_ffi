/// Shared helpers for the `001-zero-touch-native-distribution` behaviors.
///
/// Every helper reads the repository's own files, so the scenarios assert
/// the shipped state instead of a hand-kept copy of it.
library;

import 'dart:io';

import 'package:yaml/yaml.dart';

/// The six members of the `html_to_markdown_ffi` family, in publish order.
const List<String> familyPackages = <String>[
  'html_to_markdown_ffi',
  'html_to_markdown_ffi_flutter',
  'html_to_markdown_ffi_platform',
  'html_to_markdown_ffi_android',
  'html_to_markdown_ffi_ios',
  'html_to_markdown_ffi_macos',
];

/// The Android ABIs the adapter package ships the native library for.
const List<String> androidAbis = <String>[
  'arm64-v8a',
  'armeabi-v7a',
  'x86_64',
];

/// The repository root: the directory that holds the `packages/` folder.
Directory repositoryRoot() {
  var dir = Directory.current;
  for (var i = 0; i < 8; i++) {
    if (Directory('${dir.path}/packages/html_to_markdown_ffi').existsSync()) {
      return dir;
    }
    final parent = dir.parent;
    if (parent.path == dir.path) break;
    dir = parent;
  }
  throw StateError(
    'Cannot locate the repository root from ${Directory.current.path}.',
  );
}

/// A view of the tree a scenario inspects.
///
/// The scenarios read the shipped repository, but a scenario that must
/// report a violation needs a tree that violates it. Handing the scenarios
/// a [RepoLayout] over a temporary directory lets the tests build such a
/// tree and assert that the scenario really notices.
class RepoLayout {
  /// The directory that holds the `packages/` folder.
  final Directory root;

  const RepoLayout(this.root);

  /// The shipped repository.
  factory RepoLayout.repository() => RepoLayout(repositoryRoot());

  /// The directory of a family member package.
  Directory packageDir(String packageName) =>
      Directory('${root.path}/packages/$packageName');

  /// Whether a repository-relative path exists.
  bool pathExists(String relativePath) =>
      File('${root.path}/$relativePath').existsSync() ||
      Directory('${root.path}/$relativePath').existsSync();

  /// The raw text of a repository-relative file, or null when it is missing.
  String? readText(String relativePath) {
    final file = File('${root.path}/$relativePath');
    if (!file.existsSync()) return null;
    return file.readAsStringSync();
  }

  /// The raw text of a family member's pubspec.
  String memberPubspec(String packageName) {
    final text = readText('packages/$packageName/pubspec.yaml');
    if (text == null) {
      throw StateError('Missing pubspec for $packageName.');
    }
    return text;
  }

  /// The raw text of a family member's pubspec, or null when it is missing.
  String? memberPubspecOrNull(String packageName) =>
      readText('packages/$packageName/pubspec.yaml');

  /// The constraint a family member declares for [dependency] (e.g. `zuraffa`).
  String? declaredConstraintOrNull(String packageName, String dependency) {
    final text = memberPubspecOrNull(packageName);
    if (text == null) return null;
    final pattern = RegExp('^\\s*$dependency:\\s*(\\S+)\\s*\$', multiLine: true);
    return pattern.firstMatch(text)?.group(1);
  }

  /// The version a family member declares.
  String? declaredVersionOrNull(String packageName) {
    final text = memberPubspecOrNull(packageName);
    if (text == null) return null;
    final match = RegExp('^version:\\s*(\\S+)\\s*\$', multiLine: true)
        .firstMatch(text);
    return match?.group(1);
  }

  /// The files a family package ships that would ask the consumer to change
  /// its own project files: a CocoaPods podspec, an xcconfig, or a vendored
  /// consumer project directory.
  List<String> consumerWiringFiles() {
    final found = <String>[];
    for (final packageName in familyPackages) {
      final dir = packageDir(packageName);
      if (!dir.existsSync()) continue;
      for (final entity in dir.listSync(recursive: true, followLinks: false)) {
        if (entity is! File) continue;
        final path = entity.path;
        if (!path.startsWith('${dir.path}/')) continue;
        if (path.contains('/.dart_tool/') || path.contains('/build/')) continue;
        if (path.endsWith('.podspec') ||
            path.endsWith('.xcconfig') ||
            path.endsWith('.xcodeproj')) {
          found.add(path.substring('${root.path}/'.length));
        }
      }
    }
    return found;
  }
}

/// The directory of a family member package.
Directory packageDir(String packageName) =>
    RepoLayout.repository().packageDir(packageName);

/// Whether a repository-relative path exists.
bool pathExists(String relativePath) =>
    RepoLayout.repository().pathExists(relativePath);

/// The raw text of a repository-relative file, or null when it is missing.
String? readText(String relativePath) => RepoLayout.repository().readText(relativePath);

/// The raw text of a family member's pubspec.
String memberPubspec(String packageName) =>
    RepoLayout.repository().memberPubspec(packageName);

/// The constraint a family member declares for [dependency] (e.g. `zuraffa`).
String declaredConstraint(String packageName, String dependency) {
  final constraint =
      RepoLayout.repository().declaredConstraintOrNull(packageName, dependency);
  if (constraint == null) {
    throw StateError('$packageName declares no `$dependency` dependency.');
  }
  return constraint;
}

/// The version a family member declares.
String declaredVersion(String packageName) {
  final version = RepoLayout.repository().declaredVersionOrNull(packageName);
  if (version == null) {
    throw StateError('$packageName declares no version.');
  }
  return version;
}

/// Whether a caret constraint (e.g. `^7.2.0`) admits [version].
///
/// Pub's caret semantics: the constraint admits every version from the floor
/// up to — but not including — the next release of the first component that
/// is not zero. `^7.2.0` admits `7.9.1` but not `8.0.0`; `^0.2.0` admits
/// `0.2.9` but not `0.3.0`; `^0.0.3` admits only `0.0.3`. A prerelease floor
/// (`^8.0.0-dev.23`) keeps the same upper bound and admits its own release
/// line: `8.0.0-dev.23` itself, later prereleases, and `8.0.0`.
bool constraintAdmits(String constraint, String version) {
  if (!constraint.startsWith('^')) {
    throw StateError('Unsupported constraint form: $constraint');
  }
  final floor = _Semver.parse(constraint.substring(1));
  final candidate = _Semver.parse(version);
  if (candidate.compareTo(floor) < 0) return false;
  if (floor.major > 0) {
    // A caret constraint never crosses the major version.
    return candidate.major == floor.major;
  }
  if (floor.minor > 0) {
    // In the `0.x` line the caret never crosses the minor version.
    return candidate.major == 0 && candidate.minor == floor.minor;
  }
  // In the `0.0.x` line the caret never crosses the patch version.
  return candidate.major == 0 &&
      candidate.minor == 0 &&
      candidate.patch == floor.patch;
}

/// A parsed `X.Y.Z[-pre]` version: the numeric core plus semver prerelease
/// precedence (a prerelease sorts below its release).
class _Semver implements Comparable<_Semver> {
  const _Semver(this.major, this.minor, this.patch, this.prerelease);

  factory _Semver.parse(String version) {
    final dash = version.indexOf('-');
    final core = dash < 0 ? version : version.substring(0, dash);
    final prerelease =
        dash < 0 ? const <String>[] : version.substring(dash + 1).split('.');
    final parts = core.split('.');
    if (parts.length != 3) {
      throw StateError('Unsupported version form: $version');
    }
    return _Semver(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
      prerelease,
    );
  }

  final int major;
  final int minor;
  final int patch;
  final List<String> prerelease;

  @override
  int compareTo(_Semver other) {
    for (final pair in [
      (major, other.major),
      (minor, other.minor),
      (patch, other.patch),
    ]) {
      final compare = pair.$1.compareTo(pair.$2);
      if (compare != 0) return compare;
    }
    if (prerelease.isEmpty && other.prerelease.isEmpty) return 0;
    // A release outranks a prerelease of the same core.
    if (prerelease.isEmpty) return 1;
    if (other.prerelease.isEmpty) return -1;
    final length = prerelease.length < other.prerelease.length
        ? prerelease.length
        : other.prerelease.length;
    for (var i = 0; i < length; i++) {
      final compare = _compareIdentifier(prerelease[i], other.prerelease[i]);
      if (compare != 0) return compare;
    }
    return prerelease.length.compareTo(other.prerelease.length);
  }

  static int _compareIdentifier(String a, String b) {
    final aNumber = int.tryParse(a);
    final bNumber = int.tryParse(b);
    if (aNumber != null && bNumber != null) return aNumber.compareTo(bNumber);
    // Numeric identifiers sort below alphanumeric ones.
    if (aNumber != null) return -1;
    if (bNumber != null) return 1;
    return a.compareTo(b);
  }
}

/// The files a family package ships that would ask the consumer to change
/// its own project files: a CocoaPods podspec, an xcconfig, or a vendored
/// consumer project directory.
List<String> consumerWiringFiles() => RepoLayout.repository().consumerWiringFiles();

/// A parsed pubspec.
///
/// The manifest is read as YAML, so the answer does not depend on how the
/// manifest is indented or on which other keys it carries.
class Pubspec {
  /// The manifest's top-level map.
  final Map<dynamic, dynamic> document;

  const Pubspec(this.document);

  /// Parses a manifest, or returns null when it is not readable YAML.
  static Pubspec? parse(String source) {
    try {
      final parsed = loadYaml(source);
      if (parsed is! Map) return null;
      return Pubspec(Map<dynamic, dynamic>.from(parsed));
    } on YamlException {
      return null;
    }
  }

  /// The manifest's `environment:` block.
  Map<dynamic, dynamic> get environment {
    final block = document['environment'];
    if (block is Map) return Map<dynamic, dynamic>.from(block);
    return const <dynamic, dynamic>{};
  }

  /// The manifest's `dependencies:` block.
  Map<dynamic, dynamic> get dependencies {
    final block = document['dependencies'];
    if (block is Map) return Map<dynamic, dynamic>.from(block);
    return const <dynamic, dynamic>{};
  }

  /// Whether the manifest constrains the Flutter SDK in `environment:`.
  bool get constrainsFlutterSdk => environment.containsKey('flutter');

  /// Whether the manifest depends on the Flutter SDK.
  ///
  /// A dependency that names the Flutter SDK is the map
  /// `{sdk: flutter}`. A dependency that merely *carries* the name — the
  /// hosted package `flutter` — is a different thing and does not count.
  bool get dependsOnFlutterSdk {
    final dependency = dependencies['flutter'];
    if (dependency is! Map) return false;
    return dependency['sdk'] == 'flutter';
  }

  /// The manifest's `flutter: plugin: platforms:` block.
  Map<dynamic, dynamic> get pluginPlatforms {
    final flutter = document['flutter'];
    if (flutter is! Map) return const <dynamic, dynamic>{};
    final plugin = flutter['plugin'];
    if (plugin is! Map) return const <dynamic, dynamic>{};
    final platforms = plugin['platforms'];
    if (platforms is! Map) return const <dynamic, dynamic>{};
    return Map<dynamic, dynamic>.from(platforms);
  }

  /// Whether the manifest carries a plugin manifest at all.
  bool get carriesPluginManifest {
    final flutter = document['flutter'];
    if (flutter is! Map) return false;
    return flutter['plugin'] is Map;
  }

  /// The package the manifest names as the `default_package` for
  /// [platform], or null when it names none.
  String? defaultPackageFor(String platform) {
    final entry = pluginPlatforms[platform];
    if (entry is! Map) return null;
    final value = entry['default_package'];
    if (value is! String) return null;
    return value;
  }

  /// Whether the manifest declares a dependency on [packageName].
  bool declaresDependency(String packageName) =>
      dependencies.containsKey(packageName);
}

/// Whether the bytes of [file] start with [magic].
bool hasMagic(File file, List<int> magic) {
  if (!file.existsSync()) return false;
  final bytes = file.readAsBytesSync();
  if (bytes.length < magic.length) return false;
  for (var i = 0; i < magic.length; i++) {
    if (bytes[i] != magic[i]) return false;
  }
  return true;
}

/// Whether the binary [file] exports the C entry point [symbol].
///
/// The symbol name is carried in the archive's object index and in the ELF
/// dynamic symbol table, so its presence proves the shipped binary really
/// carries the FFI surface the Dart side looks up.
bool exportsSymbol(File file, String symbol) {
  if (!file.existsSync()) return false;
  final bytes = file.readAsBytesSync();
  final needle = symbol.codeUnits;
  if (bytes.length < needle.length) return false;
  outer:
  for (var i = 0; i <= bytes.length - needle.length; i++) {
    for (var j = 0; j < needle.length; j++) {
      if (bytes[i + j] != needle[j]) continue outer;
    }
    return true;
  }
  return false;
}

/// The `ar` archive magic — a thin static archive (`!<arch>\n`).
const List<int> arMagic = <int>[
  0x21, 0x3c, 0x61, 0x72, 0x63, 0x68, 0x3e, 0x0a,
];

/// The fat-archive magic — a universal static archive (`lipo`).
const List<int> fatMagic = <int>[0xca, 0xfe, 0xba, 0xbe];

/// The ELF magic — an Android shared object.
const List<int> elfMagic = <int>[0x7f, 0x45, 0x4c, 0x46];

/// The C entry point the Dart bindings look up.
const String ffiEntryPoint = 'htm_convert';

/// The Swift package product name Flutter's Swift Package Manager
/// integration looks up.
///
/// Flutter resolves a plugin's product by the plugin name with underscores
/// turned into dashes (the product name becomes the CFBundleIdentifier,
/// which cannot contain underscores) — see
/// `flutter_tools/lib/src/macos/swift_package_manager.dart`.
String swiftProductName(String pluginName) =>
    pluginName.replaceAll('_', '-');

/// The platform plugin must declare `ffiPlugin: true`, so Flutter links the
/// native library without any consumer-side wiring.
List<String> checkFfiPluginDeclaration(String? pubspec, String platform) {
  if (pubspec == null) {
    return <String>['The $platform adapter ships no pubspec.'];
  }
  if (!RegExp('$platform:\\s*\n\\s*ffiPlugin:\\s*true').hasMatch(pubspec)) {
    return <String>['The $platform adapter does not declare `ffiPlugin: true`.'];
  }
  return const <String>[];
}

/// Nothing in the family may ask the consumer to change its own project
/// files.
List<String> checkNoConsumerWiring(List<String> wiringFiles) => <String>[
      for (final wiring in wiringFiles)
        'The family ships consumer project wiring: $wiring',
    ];
