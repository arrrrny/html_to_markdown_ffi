// Adapted from the zfa v7 generated contract for the zuraffa 8 migration:
// v8 removed the untyped `QueryParams`/`UpdateParams`/`ToggleParams` and the
// ephemeral `UseCase` base (zuraffa#2176, zuraffa_codegen#123), so the
// repository carries the conversion request and the entity's own patch/field
// types directly.
import 'package:html_to_markdown_ffi_platform/html_to_markdown_ffi_platform.dart'
    show Visitor;
import 'package:zorphy_annotation/zorphy_annotation.dart' show ZorphyField;

import '../entities/htm_conversion/htm_conversion.dart';

abstract class HtmConversionRepository {
  Future<HtmConversion> get(HtmConversion request, {Visitor? visitor});
  Future<HtmConversion> update(HtmConversionPatch patch);
  Future<HtmConversion> toggle(ZorphyField<HtmConversion, dynamic> field);
}
