// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_or_update_supplier_document_mapping_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddOrUpdateSupplierDocumentMappingReq
_$AddOrUpdateSupplierDocumentMappingReqFromJson(Map<String, dynamic> json) =>
    AddOrUpdateSupplierDocumentMappingReq(
      sTag: json['sTag'] as String,
      sTimeZone: json['sTimeZone'] as String,
      suidSession: json['suidSession'] as String,
      suidTripSupplierDetails: json['suidTripSupplierDetails'] as String,
      liDocuments: (json['liDocuments'] as List<dynamic>)
          .map((e) => SupplierDocument.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AddOrUpdateSupplierDocumentMappingReqToJson(
  AddOrUpdateSupplierDocumentMappingReq instance,
) => <String, dynamic>{
  'sTag': instance.sTag,
  'sTimeZone': instance.sTimeZone,
  'suidSession': instance.suidSession,
  'suidTripSupplierDetails': instance.suidTripSupplierDetails,
  'liDocuments': instance.liDocuments,
};

SupplierDocument _$SupplierDocumentFromJson(Map<String, dynamic> json) =>
    SupplierDocument(
      suidDocumentType: json['suidDocumentType'] as String,
      sFilePath: json['sFilePath'] as String,
      suidTripSupplierDocumentMap:
          json['suidTripSupplierDocumentMap'] as String,
      fDelete: json['fDelete'] as bool,
    );

Map<String, dynamic> _$SupplierDocumentToJson(SupplierDocument instance) =>
    <String, dynamic>{
      'suidDocumentType': instance.suidDocumentType,
      'sFilePath': instance.sFilePath,
      'suidTripSupplierDocumentMap': instance.suidTripSupplierDocumentMap,
      'fDelete': instance.fDelete,
    };
