import 'package:json_annotation/json_annotation.dart';

part 'add_or_update_supplier_document_mapping_req.g.dart';

@JsonSerializable()
class AddOrUpdateSupplierDocumentMappingReq {
  final String sTag;
  final String sTimeZone;
  final String suidSession;
  final String suidTripSupplierDetails;
  final List<SupplierDocument> liDocuments;

  AddOrUpdateSupplierDocumentMappingReq({
    required this.sTag,
    required this.sTimeZone,
    required this.suidSession,
    required this.suidTripSupplierDetails,
    required this.liDocuments,
  });

  factory AddOrUpdateSupplierDocumentMappingReq.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$AddOrUpdateSupplierDocumentMappingReqFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AddOrUpdateSupplierDocumentMappingReqToJson(this);
}

@JsonSerializable()
class SupplierDocument {
  final String suidDocumentType;
  final String sFilePath;
  final String suidTripSupplierDocumentMap;
  final bool fDelete;

  SupplierDocument({
    required this.suidDocumentType,
    required this.sFilePath,
    required this.suidTripSupplierDocumentMap,
    required this.fDelete,
  });

  factory SupplierDocument.fromJson(Map<String, dynamic> json) =>
      _$SupplierDocumentFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierDocumentToJson(this);
}