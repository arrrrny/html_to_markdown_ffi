import 'package:html_to_markdown_ffi_platform/html_to_markdown_ffi_platform.dart';

import 'ios_html_to_markdown_ffi_exception.dart';

/// The ios channel: the shared [PlatformHtmlToMarkdownFfiEnvelope]
/// machinery with the ios taxonomy as a pure data set. The default
/// [IosHtmlToMarkdownFfiChannel.native] invoke performs the real FFI
/// conversion through the shared platform conversion seam; any other
/// transport can be injected verbatim.
class IosHtmlToMarkdownFfiChannel {
  /// Native codes that map recoverable; everything else (including
  /// unknown codes) is non-recoverable, preserved verbatim.
  static const Set<String> recoverableCodes = {'not_supported', 'timeout'};

  final ChannelInvoke invoke;
  final Duration timeout;

  const IosHtmlToMarkdownFfiChannel({
    required this.invoke,
    this.timeout = const Duration(seconds: 30),
  });

  /// Self-wiring channel: performs the real dart:ffi conversion through the
  /// shared platform seam (which consults the resolver registry for this
  /// adapter's bundled binaries). iOS resolves the statically linked symbols
  /// through DynamicLibrary.process() — logic preserved from the
  /// pre-migration loader.
  static IosHtmlToMarkdownFfiChannel native({Duration? timeout}) {
    return IosHtmlToMarkdownFfiChannel(
      invoke: (method, args) async {
        switch (method) {
          case 'isSupported':
            try {
              NativeLibrary();
              return {'supported': true};
            } on StateError {
              return {'supported': false};
            } on ArgumentError {
              return {'supported': false};
            }
          case 'convert':
            final html = args['html'] as String?;
            if (html == null) {
              throw IosHtmlToMarkdownFfiException(
                'malformed_response',
                'The convert payload carried no html.',
                recoverable: false,
              );
            }
            final resultJson = convertWithNativeLibrary(
              html,
              optionsJson: (args['optionsJson'] as String?) ?? '{}',
            );
            return {'resultJson': resultJson};
          default:
            throw IosHtmlToMarkdownFfiException(
              'unknown_method',
              'The ios channel does not implement "$method".',
              recoverable: false,
            );
        }
      },
      timeout: timeout ?? const Duration(seconds: 30),
    );
  }

  Future<Map<String, Object?>?> call(
    String method,
    Map<String, Object?> args,
  ) async {
    // The shared envelope yields Result<Map?, AppFailure> since
    // zuraffa_ffi 8.0.0-dev.33; the channel keeps its typed-exception
    // surface by bridging this adapter's taxonomy across that boundary.
    final result = await PlatformHtmlToMarkdownFfiEnvelope(
      invoke: (method, args) async {
        try {
          return await invoke(method, args);
        } on IosHtmlToMarkdownFfiException catch (error) {
          return {
            'error': {'code': error.code, 'message': error.message},
          };
        }
      },
      timeout: timeout,
    ).call(method, args);
    final failure = result.errorOrNull;
    if (failure != null) {
      throw IosHtmlToMarkdownFfiException(
        failure.code ?? 'channel_error',
        failure.message,
        recoverable: recoverableCodes.contains(failure.code),
      );
    }
    return result.valueOrNull;
  }
}
