// Envelope contract tests for the shared zuraffa_ffi_platform envelope.
// Since zuraffa_ffi 8.0.0-dev.33 `call()` answers
// `Result<Map<String, Object?>?, AppFailure>` instead of throwing typed
// exceptions, so each scenario asserts the Result arm it produces.
import 'dart:async';

import 'package:test/test.dart';
import 'package:html_to_markdown_ffi_platform/html_to_markdown_ffi_platform.dart';
import 'package:zuraffa_ffi_platform/zuraffa_ffi_platform.dart';

void main() {
  group('PlatformHtmlToMarkdownFfiEnvelope', () {
    test('decodes success payloads', () async {
      final envelope = PlatformHtmlToMarkdownFfiEnvelope(
        invoke: (_, _) async => {'supported': true},
      );

      final result = await envelope.call('isSupported', const {});

      expect(result.valueOrNull, {'supported': true});
    });

    test('native error payloads surface through the taxonomy', () async {
      final envelope = PlatformHtmlToMarkdownFfiEnvelope(
        invoke: (_, _) async => {
          'error': {'code': 'not_supported', 'message': 'no engine'},
        },
        mapNativeError: PlatformFfiErrorTaxonomy.map,
      );

      final result = await envelope.call('isSupported', const {});

      expect(result.errorOrNull?.code, 'not_supported');
    });

    test('unmapped native codes fall through to the core default', () async {
      final envelope = PlatformHtmlToMarkdownFfiEnvelope(
        invoke: (_, _) async => {
          'error': {'code': 'weird', 'message': 'unexpected'},
        },
      );

      final result = await envelope.call('isSupported', const {});

      expect(result.errorOrNull?.code, 'weird');
      expect(result.errorOrNull?.isRetryable, isFalse);
    });

    test('a past-timeout call surfaces as the typed timeout', () async {
      final envelope = PlatformHtmlToMarkdownFfiEnvelope(
        invoke: (_, _) => Completer<Map<String, Object?>>().future,
        timeout: const Duration(milliseconds: 20),
      );

      final result = await envelope.call('isSupported', const {});

      expect(result.errorOrNull?.code, 'timeout');
      expect(result.errorOrNull?.isRetryable, isTrue);
    });

    test('non-map payloads surface as malformed_response', () async {
      final envelope = PlatformHtmlToMarkdownFfiEnvelope(
        invoke: (_, _) async => [1, 2, 3],
      );

      final result = await envelope.call('batch', const {});

      expect(result.errorOrNull?.code, 'malformed_response');
    });

    test('typed failures thrown by the transport pass through', () async {
      final envelope = PlatformHtmlToMarkdownFfiEnvelope(
        invoke: (_, _) =>
            throw PlatformFfiErrorTaxonomy.map('user_cancelled', 'stop'),
      );

      final result = await envelope.call('isSupported', const {});

      expect(result.errorOrNull?.code, 'user_cancelled');
    });
  });
}
