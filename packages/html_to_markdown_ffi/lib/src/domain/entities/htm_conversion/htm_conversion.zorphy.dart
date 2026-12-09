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

  static const ZorphyEntityDescriptor<HtmConversion> descriptor =
      _HtmConversionDescriptor._();

  HtmConversion copyWith({
    String? html,
    String? optionsJson,
    String? resultJson,
    String? id,
  }) {
    return HtmConversion.fromTrusted(
      html: html ?? this.html,
      optionsJson: optionsJson ?? this.optionsJson,
      resultJson: resultJson ?? this.resultJson,
      id: id ?? this.id,
    );
  }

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
      'HtmConversion(html: $html, optionsJson: $optionsJson, resultJson: $resultJson, id: $id)';

  String get principalKey => id;

  static ZorphyBoundaryResult<HtmConversion> fromWire(
    Map<String, Object?> raw,
  ) {
    final violations = <FieldViolation>[];
    final Object? raw_html = raw['html'];
    String? _html;
    _html = _boundaryAs<String>(raw_html, '/html', violations);
    final Object? raw_optionsJson = raw['optionsJson'];
    String? _optionsJson;
    _optionsJson = _boundaryAs<String>(
      raw_optionsJson,
      '/optionsJson',
      violations,
    );
    final Object? raw_resultJson = raw['resultJson'];
    String? _resultJson;
    _resultJson = _boundaryAs<String>(
      raw_resultJson,
      '/resultJson',
      violations,
    );
    final Object? raw_id = raw['id'];
    String? _id;
    _id = _boundaryAs<String>(raw_id, '/id', violations);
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

  Map<String, Object?> toWire() {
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
      '/html' => ZorphyLens<HtmConversion, Object?>(
        path: '/html',
        get: (root) => root.html,
        set: (root, value) => root.copyWith(html: value as String),
      ),
      '/optionsJson' => ZorphyLens<HtmConversion, Object?>(
        path: '/optionsJson',
        get: (root) => root.optionsJson,
        set: (root, value) => root.copyWith(optionsJson: value as String),
      ),
      '/resultJson' => ZorphyLens<HtmConversion, Object?>(
        path: '/resultJson',
        get: (root) => root.resultJson,
        set: (root, value) => root.copyWith(resultJson: value as String),
      ),
      '/id' => ZorphyLens<HtmConversion, Object?>(
        path: '/id',
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      _ => null,
    };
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
    var changes = HtmConversionPatch();
    if (previous.html != next.html) changes = changes.withHtml(next.html);
    if (previous.optionsJson != next.optionsJson)
      changes = changes.withOptionsJson(next.optionsJson);
    if (previous.resultJson != next.resultJson)
      changes = changes.withResultJson(next.resultJson);
    if (previous.id != next.id) changes = changes.withId(next.id);
    return changes;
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

  static HtmConversion single({int seed = 0}) {
    return HtmConversion.fromTrusted(
      html: 'html-${seed}',
      optionsJson: 'optionsjson-${seed}',
      resultJson: 'resultjson-${seed}',
      id: 'id-${seed}',
    );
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
        path: '/html',
        get: _getHtml,
        set: _setHtml,
      );

  static String _getHtml(HtmConversion root) => root.html;

  static HtmConversion _setHtml(HtmConversion root, String value) =>
      root.copyWith(html: value);

  ZorphyLens<HtmConversion, String> get optionsJson =>
      const ZorphyLens<HtmConversion, String>(
        path: '/optionsJson',
        get: _getOptionsJson,
        set: _setOptionsJson,
      );

  static String _getOptionsJson(HtmConversion root) => root.optionsJson;

  static HtmConversion _setOptionsJson(HtmConversion root, String value) =>
      root.copyWith(optionsJson: value);

  ZorphyLens<HtmConversion, String> get resultJson =>
      const ZorphyLens<HtmConversion, String>(
        path: '/resultJson',
        get: _getResultJson,
        set: _setResultJson,
      );

  static String _getResultJson(HtmConversion root) => root.resultJson;

  static HtmConversion _setResultJson(HtmConversion root, String value) =>
      root.copyWith(resultJson: value);

  ZorphyLens<HtmConversion, String> get id =>
      const ZorphyLens<HtmConversion, String>(
        path: '/id',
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
        pointer: '/html',
        get: _getHtml,
        set: _setHtml,
      );

  static const ZorphyField<HtmConversion, String> optionsJson =
      ZorphyField<HtmConversion, String>(
        name: 'optionsJson',
        jsonKey: 'optionsJson',
        pointer: '/optionsJson',
        get: _getOptionsJson,
        set: _setOptionsJson,
      );

  static const ZorphyField<HtmConversion, String> resultJson =
      ZorphyField<HtmConversion, String>(
        name: 'resultJson',
        jsonKey: 'resultJson',
        pointer: '/resultJson',
        get: _getResultJson,
        set: _setResultJson,
      );

  static const ZorphyField<HtmConversion, String> id =
      ZorphyField<HtmConversion, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: '/id',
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
    implements ZorphyEntityDescriptor<HtmConversion> {
  const _HtmConversionDescriptor._();

  String get typeName {
    return 'HtmConversion';
  }

  Field<HtmConversion, Object?> get principalKeyField {
    return Field<HtmConversion, Object?>(
      'id',
      (entity) => entity.id,
      (entity, value) => entity.copyWith(id: value as String),
    );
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

  ZorphyBoundaryResult<HtmConversion> fromWire(Map<String, Object?> raw) {
    return HtmConversion.fromWire(raw);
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
