// Adapted from the zfa v7 generated use case for the zuraffa 8 migration:
// v8 has no ephemeral `UseCase` base (zuraffa_codegen#123), so the use case is
// a plain class over the repository.
import '../../entities/htm_conversion/htm_conversion.dart';
import '../../repositories/htm_conversion_repository.dart';

class UpdateHtmConversionUseCase {
  UpdateHtmConversionUseCase(this._repository);

  final HtmConversionRepository _repository;

  Future<HtmConversion> execute(HtmConversionPatch patch) {
    return _repository.update(patch);
  }
}
