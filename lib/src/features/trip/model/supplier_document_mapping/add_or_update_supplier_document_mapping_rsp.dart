import 'package:json_annotation/json_annotation.dart';

part 'add_or_update_supplier_document_mapping_rsp.g.dart';

@JsonSerializable()
class AddOrUpdateSupplierDocumentMappingRsp {
  final String? sTag;
  final String? sExtraInfo;
  final SupplierDocumentMappingStatus? status;

  AddOrUpdateSupplierDocumentMappingRsp({
    this.sTag,
    this.sExtraInfo,
    this.status,
  });

  factory AddOrUpdateSupplierDocumentMappingRsp.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$AddOrUpdateSupplierDocumentMappingRspFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AddOrUpdateSupplierDocumentMappingRspToJson(this);
}

@JsonSerializable()
class SupplierDocumentMappingStatus {
  final int? jStatusCode;
  final String? sResponseText;

  SupplierDocumentMappingStatus({
    this.jStatusCode,
    this.sResponseText,
  });

  factory SupplierDocumentMappingStatus.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$SupplierDocumentMappingStatusFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SupplierDocumentMappingStatusToJson(this);
}