// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_or_update_supplier_document_mapping_rsp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddOrUpdateSupplierDocumentMappingRsp
_$AddOrUpdateSupplierDocumentMappingRspFromJson(Map<String, dynamic> json) =>
    AddOrUpdateSupplierDocumentMappingRsp(
      sTag: json['sTag'] as String?,
      sExtraInfo: json['sExtraInfo'] as String?,
      status: json['status'] == null
          ? null
          : SupplierDocumentMappingStatus.fromJson(
              json['status'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$AddOrUpdateSupplierDocumentMappingRspToJson(
  AddOrUpdateSupplierDocumentMappingRsp instance,
) => <String, dynamic>{
  'sTag': instance.sTag,
  'sExtraInfo': instance.sExtraInfo,
  'status': instance.status,
};

SupplierDocumentMappingStatus _$SupplierDocumentMappingStatusFromJson(
  Map<String, dynamic> json,
) => SupplierDocumentMappingStatus(
  jStatusCode: (json['jStatusCode'] as num?)?.toInt(),
  sResponseText: json['sResponseText'] as String?,
);

Map<String, dynamic> _$SupplierDocumentMappingStatusToJson(
  SupplierDocumentMappingStatus instance,
) => <String, dynamic>{
  'jStatusCode': instance.jStatusCode,
  'sResponseText': instance.sResponseText,
};
