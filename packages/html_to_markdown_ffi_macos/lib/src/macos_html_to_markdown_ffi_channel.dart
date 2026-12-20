import 'package:html_to_markdown_ffi_platform/html_to_markdown_ffi_platform.dart';

import 'macos_html_to_markdown_ffi_exception.dart';

/// The macos channel: the shared [PlatformHtmlToMarkdownFfiEnvelope]
/// machinery with the macos taxonomy as a pure data set. The default
/// [MacosHtmlToMarkdownFfiChannel.native] invoke performs the real FFI
/// conversion through the shared platform conversion seam; any other
/// transport can be injected verbatim.
class MacosHtmlToMarkdownFfiChannel {
  /// Native codes that map recoverable; everything else (including
  /// unknown codes) is non-recoverable, preserved verbatim.
  static const Set<String> recoverableCodes = {'not_supported', 'timeout'};

  final ChannelInvoke invoke;
  final Duration timeout;

  const MacosHtmlToMarkdownFfiChannel({
    required this.invoke,
    this.timeout = const Duration(seconds: 30),
  });

  /// Self-wiring channel: performs the real dart:ffi conversion through the
  /// shared platform seam (which consults the resolver registry for this
  /// adapter's bundled binaries). macOS loads the bundled dylib directly
  /// (dlopen).
  static MacosHtmlToMarkdownFfiChannel native({Duration? timeout}) {
    return MacosHtmlToMarkdownFfiChannel(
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
              throw MacosHtmlToMarkdownFfiException(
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
            throw MacosHtmlToMarkdownFfiException(
              'unknown_method',
              'The macos channel does not implement "$method".',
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
        } on MacosHtmlToMarkdownFfiException catch (error) {
          return {
            'error': {'code': error.code, 'message': error.message},
          };
        }
      },
      timeout: timeout,
    ).call(method, args);
    final failure = result.errorOrNull;
    if (failure != null) {
      throw MacosHtmlToMarkdownFfiException(
        failure.code ?? 'channel_error',
        failure.message,
        recoverable: recoverableCodes.contains(failure.code),
      );
    }
    return result.valueOrNull;
  }
}
