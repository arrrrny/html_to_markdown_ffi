// Adapted from the zfa v7 generated remote datasource for the zuraffa 8
// migration (see htm_conversion_datasource.dart).
import 'package:html_to_markdown_ffi_platform/html_to_markdown_ffi_platform.dart'
    show Visitor;
import 'package:zorphy_annotation/zorphy_annotation.dart' show ZorphyField;

import '../../../domain/entities/htm_conversion/htm_conversion.dart';
import 'htm_conversion_datasource.dart';

class HtmConversionRemoteDataSource implements HtmConversionDataSource {
  @override
  Future<HtmConversion> get(HtmConversion request, {Visitor? visitor}) async {
    throw UnimplementedError('Implement remote get');
  }

  @override
  Future<HtmConversion> update(HtmConversionPatch patch) async {
    throw UnimplementedError('Implement remote update');
  }

  @override
  Future<HtmConversion> toggle(
    ZorphyField<HtmConversion, dynamic> field,
  ) async {
    throw UnimplementedError('Implement remote toggle');
  }
}
