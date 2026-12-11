// Adapted from the zfa v7 generated use case for the zuraffa 8 migration:
// v8 has no ephemeral `UseCase` base (zuraffa_codegen#123), so the use case is
// a plain class over the repository.
import 'package:html_to_markdown_ffi_platform/html_to_markdown_ffi_platform.dart'
    show Visitor;

import '../../entities/htm_conversion/htm_conversion.dart';
import '../../repositories/htm_conversion_repository.dart';

class GetHtmConversionUseCase {
  GetHtmConversionUseCase(this._repository);

  final HtmConversionRepository _repository;

  Future<HtmConversion> execute(HtmConversion request, {Visitor? visitor}) {
    return _repository.get(request, visitor: visitor);
  }
}
