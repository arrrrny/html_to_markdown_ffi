// Adapted from the zfa v7 generated datasource contract for the zuraffa 8
// migration: the v8 kernel removed `QueryParams`/`UpdateParams`/`ToggleParams`
// and the `Loggable`/`FailureHandler` mixins (zuraffa#2176).
import 'package:html_to_markdown_ffi_platform/html_to_markdown_ffi_platform.dart'
    show Visitor;
import 'package:zorphy_annotation/zorphy_annotation.dart' show ZorphyField;

import '../../../domain/entities/htm_conversion/htm_conversion.dart';

abstract class HtmConversionDataSource {
  Future<HtmConversion> get(HtmConversion request, {Visitor? visitor});
  Future<HtmConversion> update(HtmConversionPatch patch);
  Future<HtmConversion> toggle(ZorphyField<HtmConversion, dynamic> field);
}
