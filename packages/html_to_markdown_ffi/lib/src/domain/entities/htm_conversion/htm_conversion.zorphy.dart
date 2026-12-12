// dart format width=80
part of 'htm_conversion.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class HtmConversion implements ZorphyEntityBase<String> {
  const HtmConversion.fromTrusted({
    required this.html,
    required this.optionsJson,
    required this.resultJson,
    required this.id,
  });

  final String html;

  final String optionsJson;

  final String resultJson;

  final String id;

  static const HtmConversionLenses lenses = HtmConversionLenses();

  static const ZorphySingleKeyDescriptor<HtmConversion> descriptor =
      _HtmConversionDescriptor._();

  static const String htmlPointer = '/html';

  static const String optionsJsonPointer = '/optionsJson';

  static const String resultJsonPointer = '/resultJson';

  static const String idPointer = '/id';

  HtmConversionCopyWith get copyWith => _HtmConversionCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HtmConversion &&
        this.html == other.html &&
        this.optionsJson == other.optionsJson &&
        this.resultJson == other.resultJson &&
        this.id == other.id;
  }

  @override
  int get hashCode => Object.hashAll([html, optionsJson, resultJson, id]);

  @override
  String toString() =>
      'HtmConversion(html: ${html}, optionsJson: ${optionsJson}, resultJson: ${resultJson}, id: ${id})';

  String get principalKey => id;

  static ZorphyBoundaryResult<HtmConversion> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<HtmConversion>(
        targetType: 'HtmConversion',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'html',
          'optionsJson',
          'resultJson',
          'id',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_html = rawMap['html'];
    final String? _html = _boundaryAs<String>(
      raw_html,
      htmlPointer,
      violations,
    );
    final Object? raw_optionsJson = rawMap['optionsJson'];
    final String? _optionsJson = _boundaryAs<String>(
      raw_optionsJson,
      optionsJsonPointer,
      violations,
    );
    final Object? raw_resultJson = rawMap['resultJson'];
    final String? _resultJson = _boundaryAs<String>(
      raw_resultJson,
      resultJsonPointer,
      violations,
    );
    final Object? raw_id = rawMap['id'];
    final String? _id = _boundaryAs<String>(raw_id, idPointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<HtmConversion>(
        targetType: 'HtmConversion',
        violations: violations,
      );
    }
    return BoundaryOk<HtmConversion>(
      HtmConversion.fromTrusted(
        html: _html!,
        optionsJson: _optionsJson!,
        resultJson: _resultJson!,
        id: _id!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding HtmConversion',
      );
    }
    final map = <String, Object?>{};
    map['html'] = this.html;
    map['optionsJson'] = this.optionsJson;
    map['resultJson'] = this.resultJson;
    map['id'] = this.id;
    return map;
  }

  static ZorphyBoundaryResult<HtmConversion> fromJson(
    Map<String, dynamic> json,
  ) {
    return HtmConversion.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [HtmConversion].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<HtmConversion, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      htmlPointer => ZorphyLens<HtmConversion, Object?>(
        path: htmlPointer,
        get: (root) => root.html,
        set: (root, value) => root.copyWith(html: value as String),
      ),
      optionsJsonPointer => ZorphyLens<HtmConversion, Object?>(
        path: optionsJsonPointer,
        get: (root) => root.optionsJson,
        set: (root, value) => root.copyWith(optionsJson: value as String),
      ),
      resultJsonPointer => ZorphyLens<HtmConversion, Object?>(
        path: resultJsonPointer,
        get: (root) => root.resultJson,
        set: (root, value) => root.copyWith(resultJson: value as String),
      ),
      idPointer => ZorphyLens<HtmConversion, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class HtmConversionCopyWith {
  HtmConversion call({
    String? html,
    String? optionsJson,
    String? resultJson,
    String? id,
  });
}

final class _HtmConversionCopyWith implements HtmConversionCopyWith {
  const _HtmConversionCopyWith(this._value);

  final HtmConversion _value;

  @override
  HtmConversion call({
    Object? html,
    Object? optionsJson,
    Object? resultJson,
    Object? id,
  }) {
    _value;
    return HtmConversion.fromTrusted(
      html: html == null ? _value.html : html as String,
      optionsJson: optionsJson == null
          ? _value.optionsJson
          : optionsJson as String,
      resultJson: resultJson == null ? _value.resultJson : resultJson as String,
      id: id == null ? _value.id : id as String,
    );
  }
}

final class HtmConversionPatch implements ZorphyPatch<HtmConversion> {
  HtmConversionPatch({
    PatchValue<String> html = const PatchValue.unchanged(),
    PatchValue<String> optionsJson = const PatchValue.unchanged(),
    PatchValue<String> resultJson = const PatchValue.unchanged(),
    PatchValue<String> id = const PatchValue.unchanged(),
  }) : html = html,
       optionsJson = optionsJson,
       resultJson = resultJson,
       id = id;

  final PatchValue<String> html;

  final PatchValue<String> optionsJson;

  final PatchValue<String> resultJson;

  final PatchValue<String> id;

  HtmConversionPatch withHtml(String value) {
    return HtmConversionPatch(
      html: PatchValue.set(value),
      optionsJson: this.optionsJson,
      resultJson: this.resultJson,
      id: this.id,
    );
  }

  HtmConversionPatch withOptionsJson(String value) {
    return HtmConversionPatch(
      html: this.html,
      optionsJson: PatchValue.set(value),
      resultJson: this.resultJson,
      id: this.id,
    );
  }

  HtmConversionPatch withResultJson(String value) {
    return HtmConversionPatch(
      html: this.html,
      optionsJson: this.optionsJson,
      resultJson: PatchValue.set(value),
      id: this.id,
    );
  }

  HtmConversionPatch withId(String value) {
    return HtmConversionPatch(
      html: this.html,
      optionsJson: this.optionsJson,
      resultJson: this.resultJson,
      id: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return html.isUnchanged &&
        optionsJson.isUnchanged &&
        resultJson.isUnchanged &&
        id.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.html.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? HtmConversion.htmlPointer
            : '${HtmConversion.htmlPointer}$pointer',
      );
    }
    for (final pointer in this.optionsJson.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? HtmConversion.optionsJsonPointer
            : '${HtmConversion.optionsJsonPointer}$pointer',
      );
    }
    for (final pointer in this.resultJson.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? HtmConversion.resultJsonPointer
            : '${HtmConversion.resultJsonPointer}$pointer',
      );
    }
    for (final pointer in this.id.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? HtmConversion.idPointer
            : '${HtmConversion.idPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  HtmConversion apply(covariant HtmConversion target) {
    if (isEmpty) return target;
    return target.copyWith(
      html: this.html.isUnchanged ? target.html : this.html.valueOrNull,
      optionsJson: this.optionsJson.isUnchanged
          ? target.optionsJson
          : this.optionsJson.valueOrNull,
      resultJson: this.resultJson.isUnchanged
          ? target.resultJson
          : this.resultJson.valueOrNull,
      id: this.id.isUnchanged ? target.id : this.id.valueOrNull,
    );
  }

  @override
  HtmConversionPatch compose(ZorphyPatch<HtmConversion> next) {
    if (next.isEmpty) return this;
    if (next is! HtmConversionPatch) {
      throw ArgumentError.value(
        next,
        'next',
        'HtmConversionPatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return HtmConversionPatch(
      html: next.html.isUnchanged ? this.html : next.html,
      optionsJson: next.optionsJson.isUnchanged
          ? this.optionsJson
          : next.optionsJson,
      resultJson: next.resultJson.isUnchanged
          ? this.resultJson
          : next.resultJson,
      id: next.id.isUnchanged ? this.id : next.id,
    );
  }

  @override
  HtmConversionPatch invert(HtmConversion before) {
    return HtmConversionPatch(
      html: this.html.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.html),
      optionsJson: this.optionsJson.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.optionsJson),
      resultJson: this.resultJson.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.resultJson),
      id: this.id.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.id),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.html.isSet) wire['html'] = this.html.valueOrNull;
    if (this.optionsJson.isSet)
      wire['optionsJson'] = this.optionsJson.valueOrNull;
    if (this.resultJson.isSet) wire['resultJson'] = this.resultJson.valueOrNull;
    if (this.id.isSet) wire['id'] = this.id.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'HtmConversion',
      'patchKind': 'HtmConversion',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static HtmConversionPatch diff(HtmConversion previous, HtmConversion next) {
    if (identical(previous, next)) return HtmConversionPatch();
    final patch_html = previous.html != next.html
        ? PatchValue<String>.set(next.html)
        : const PatchValue<String>.unchanged();
    final patch_optionsJson = previous.optionsJson != next.optionsJson
        ? PatchValue<String>.set(next.optionsJson)
        : const PatchValue<String>.unchanged();
    final patch_resultJson = previous.resultJson != next.resultJson
        ? PatchValue<String>.set(next.resultJson)
        : const PatchValue<String>.unchanged();
    final patch_id = previous.id != next.id
        ? PatchValue<String>.set(next.id)
        : const PatchValue<String>.unchanged();
    return HtmConversionPatch(
      html: patch_html,
      optionsJson: patch_optionsJson,
      resultJson: patch_resultJson,
      id: patch_id,
    );
  }

  static ZorphyBoundaryResult<HtmConversionPatch> fromWire(
    Map<String, Object?> raw,
  ) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<String>? htmlValue;
    if (ops != null && ops.containsKey('html')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['html'],
        '$prefix/html',
        violations,
      );
      htmlValue = (() {
        final htmlDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/html',
          violations,
        );
        return htmlDecoded == null ? null : PatchValue<String>.set(htmlDecoded);
      })();
    }
    PatchValue<String>? optionsJsonValue;
    if (ops != null && ops.containsKey('optionsJson')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['optionsJson'],
        '$prefix/optionsJson',
        violations,
      );
      optionsJsonValue = (() {
        final optionsJsonDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/optionsJson',
          violations,
        );
        return optionsJsonDecoded == null
            ? null
            : PatchValue<String>.set(optionsJsonDecoded);
      })();
    }
    PatchValue<String>? resultJsonValue;
    if (ops != null && ops.containsKey('resultJson')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['resultJson'],
        '$prefix/resultJson',
        violations,
      );
      resultJsonValue = (() {
        final resultJsonDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/resultJson',
          violations,
        );
        return resultJsonDecoded == null
            ? null
            : PatchValue<String>.set(resultJsonDecoded);
      })();
    }
    PatchValue<String>? idValue;
    if (ops != null && ops.containsKey('id')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['id'],
        '$prefix/id',
        violations,
      );
      idValue = (() {
        final idDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/id',
          violations,
        );
        return idDecoded == null ? null : PatchValue<String>.set(idDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<HtmConversionPatch>(
        targetType: 'HtmConversionPatch',
        violations: violations,
      );
    }
    return BoundaryOk<HtmConversionPatch>(
      HtmConversionPatch(
        html: htmlValue ?? const PatchValue<String>.unchanged(),
        optionsJson: optionsJsonValue ?? const PatchValue<String>.unchanged(),
        resultJson: resultJsonValue ?? const PatchValue<String>.unchanged(),
        id: idValue ?? const PatchValue<String>.unchanged(),
      ),
    );
  }
}

class HtmConversionMockData {
  HtmConversionMockData._();

  static HtmConversion single({int seed = 0, int depth = 0}) {
    return HtmConversion.fromTrusted(
      html: 'html-${seed}',
      optionsJson: 'optionsjson-${seed}',
      resultJson: 'resultjson-${seed}',
      id: 'id-${seed}',
    );
  }

  static HtmConversion? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<HtmConversion> list({int count = 10}) {
    return List<HtmConversion>.generate(count, (index) => single(seed: index));
  }

  static HtmConversionPatch samplePatch() {
    var patch = HtmConversionPatch();
    patch = patch.withHtml('html-${0}');
    patch = patch.withOptionsJson('optionsjson-${0}');
    patch = patch.withResultJson('resultjson-${0}');
    patch = patch.withId('id-${0}');
    return patch;
  }
}

class HtmConversionWireFixtures {
  HtmConversionWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return HtmConversionMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('html'));
    maps.add(Map<String, Object?>.of(base)..['html'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('optionsJson'));
    maps.add(Map<String, Object?>.of(base)..['optionsJson'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('resultJson'));
    maps.add(Map<String, Object?>.of(base)..['resultJson'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('id'));
    maps.add(Map<String, Object?>.of(base)..['id'] = 12345);
    return maps;
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: '$T',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [HtmConversion] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `HtmConversion.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class HtmConversionLenses {
  const HtmConversionLenses();

  ZorphyLens<HtmConversion, String> get html =>
      const ZorphyLens<HtmConversion, String>(
        path: HtmConversion.htmlPointer,
        get: _getHtml,
        set: _setHtml,
      );

  static String _getHtml(HtmConversion root) => root.html;

  static HtmConversion _setHtml(HtmConversion root, String value) =>
      root.copyWith(html: value);

  ZorphyLens<HtmConversion, String> get optionsJson =>
      const ZorphyLens<HtmConversion, String>(
        path: HtmConversion.optionsJsonPointer,
        get: _getOptionsJson,
        set: _setOptionsJson,
      );

  static String _getOptionsJson(HtmConversion root) => root.optionsJson;

  static HtmConversion _setOptionsJson(HtmConversion root, String value) =>
      root.copyWith(optionsJson: value);

  ZorphyLens<HtmConversion, String> get resultJson =>
      const ZorphyLens<HtmConversion, String>(
        path: HtmConversion.resultJsonPointer,
        get: _getResultJson,
        set: _setResultJson,
      );

  static String _getResultJson(HtmConversion root) => root.resultJson;

  static HtmConversion _setResultJson(HtmConversion root, String value) =>
      root.copyWith(resultJson: value);

  ZorphyLens<HtmConversion, String> get id =>
      const ZorphyLens<HtmConversion, String>(
        path: HtmConversion.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(HtmConversion root) => root.id;

  static HtmConversion _setId(HtmConversion root, String value) =>
      root.copyWith(id: value);
}

/// Typed field descriptors over [HtmConversion] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `HtmConversionFields.all`.
abstract final class HtmConversionFields {
  static const ZorphyField<HtmConversion, String> html =
      ZorphyField<HtmConversion, String>(
        name: 'html',
        jsonKey: 'html',
        pointer: HtmConversion.htmlPointer,
        get: _getHtml,
        set: _setHtml,
      );

  static const ZorphyField<HtmConversion, String> optionsJson =
      ZorphyField<HtmConversion, String>(
        name: 'optionsJson',
        jsonKey: 'optionsJson',
        pointer: HtmConversion.optionsJsonPointer,
        get: _getOptionsJson,
        set: _setOptionsJson,
      );

  static const ZorphyField<HtmConversion, String> resultJson =
      ZorphyField<HtmConversion, String>(
        name: 'resultJson',
        jsonKey: 'resultJson',
        pointer: HtmConversion.resultJsonPointer,
        get: _getResultJson,
        set: _setResultJson,
      );

  static const ZorphyField<HtmConversion, String> id =
      ZorphyField<HtmConversion, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: HtmConversion.idPointer,
        get: _getId,
        set: _setId,
      );

  static final List<ZorphyField<HtmConversion, Object?>> all =
      List.unmodifiable([
        html.asObject,
        optionsJson.asObject,
        resultJson.asObject,
        id.asObject,
      ]);

  static String _getHtml(HtmConversion root) => root.html;

  static HtmConversion _setHtml(HtmConversion root, String value) =>
      root.copyWith(html: value);

  static String _getOptionsJson(HtmConversion root) => root.optionsJson;

  static HtmConversion _setOptionsJson(HtmConversion root, String value) =>
      root.copyWith(optionsJson: value);

  static String _getResultJson(HtmConversion root) => root.resultJson;

  static HtmConversion _setResultJson(HtmConversion root, String value) =>
      root.copyWith(resultJson: value);

  static String _getId(HtmConversion root) => root.id;

  static HtmConversion _setId(HtmConversion root, String value) =>
      root.copyWith(id: value);
}

/// The reflection-free descriptor for [HtmConversion] (issue #251).
final class _HtmConversionDescriptor
    implements ZorphySingleKeyDescriptor<HtmConversion> {
  const _HtmConversionDescriptor._();

  String get typeName {
    return 'HtmConversion';
  }

  int get schemaVersion {
    return 1;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return null;
  }

  List<Field<HtmConversion, Object?>> get principalKeyFields {
    return [
      Field<HtmConversion, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  Field<HtmConversion, Object?> get principalKeyField {
    return principalKeyFields.single;
  }

  Map<String, Object?> encodeKey(HtmConversion entity) {
    return <String, Object?>{'id': entity.id};
  }

  ZorphyBoundaryResult<void> validateKey(HtmConversion entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'HtmConversion',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(HtmConversion entity) {
    return _keySegment('id', entity.id);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  Object? keyComponent(HtmConversion entity, String field) {
    switch (field) {
      case 'id':
        return entity.id;
    }
    return null;
  }

  ZorphyBoundaryResult<String> decodeKey(Map<String, Object?> key) {
    final violations = <FieldViolation>[];
    final c0 = key['id'];
    if (c0 is! String) {
      violations.add(
        FieldViolation(
          path: HtmConversion.idPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'HtmConversion',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk(c0 as String);
  }

  List<Field<HtmConversion, Object?>> get fields {
    return [
      Field<HtmConversion, Object?>(
        'html',
        (entity) => entity.html,
        (entity, value) => entity.copyWith(html: value as String),
      ),
      Field<HtmConversion, Object?>(
        'optionsJson',
        (entity) => entity.optionsJson,
        (entity, value) => entity.copyWith(optionsJson: value as String),
      ),
      Field<HtmConversion, Object?>(
        'resultJson',
        (entity) => entity.resultJson,
        (entity, value) => entity.copyWith(resultJson: value as String),
      ),
      Field<HtmConversion, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  List<ZorphyIndex<HtmConversion>> get indexes {
    return const <ZorphyIndex<HtmConversion>>[];
  }

  ZorphyPatch<HtmConversion> diff(HtmConversion previous, HtmConversion next) {
    return HtmConversionPatch.diff(previous, next);
  }

  HtmConversion applyPatch(
    HtmConversion entity,
    ZorphyPatch<HtmConversion> patch,
  ) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(HtmConversion entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<HtmConversion> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return HtmConversion.fromWire(raw, mode: mode);
  }

  Object principalKeyOf(HtmConversion entity) {
    return entity.id;
  }

  Field<HtmConversion, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<HtmConversion> a,
    ZorphyPatch<HtmConversion> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<HtmConversion> composePatches(
    ZorphyPatch<HtmConversion> base,
    ZorphyPatch<HtmConversion> next,
  ) {
    return base.compose(next);
  }
}
