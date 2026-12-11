// Adapted from the zfa v7 generated repository for the zuraffa 8 migration
// (see the domain contract).
import 'package:html_to_markdown_ffi_platform/html_to_markdown_ffi_platform.dart'
    show Visitor;
import 'package:zorphy_annotation/zorphy_annotation.dart' show ZorphyField;

import '../../domain/entities/htm_conversion/htm_conversion.dart';
import '../../domain/repositories/htm_conversion_repository.dart';
import '../datasources/htm_conversion/htm_conversion_datasource.dart';

class DataHtmConversionRepository implements HtmConversionRepository {
  DataHtmConversionRepository(this._dataSource);

  final HtmConversionDataSource _dataSource;

  @override
  Future<HtmConversion> get(HtmConversion request, {Visitor? visitor}) {
    return _dataSource.get(request, visitor: visitor);
  }

  @override
  Future<HtmConversion> update(HtmConversionPatch patch) {
    return _dataSource.update(patch);
  }

  @override
  Future<HtmConversion> toggle(ZorphyField<HtmConversion, dynamic> field) {
    return _dataSource.toggle(field);
  }
}
