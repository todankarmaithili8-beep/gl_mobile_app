// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_document_type_rsp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllDocumentTypesRsp _$GetAllDocumentTypesRspFromJson(
  Map<String, dynamic> json,
) => GetAllDocumentTypesRsp(
  sTag: json['sTag'] as String?,
  sExtraInfo: json['sExtraInfo'] as String?,
  status: json['status'] == null
      ? null
      : DocumentTypeStatus.fromJson(json['status'] as Map<String, dynamic>),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => DocumentTypeModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  fPagination: json['fPagination'] as bool?,
  jAvailableRecords: (json['jAvailableRecords'] as num?)?.toInt(),
  jPageNumber: (json['jPageNumber'] as num?)?.toInt(),
  objAdditionalData: json['objAdditionalData'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$GetAllDocumentTypesRspToJson(
  GetAllDocumentTypesRsp instance,
) => <String, dynamic>{
  'sTag': instance.sTag,
  'sExtraInfo': instance.sExtraInfo,
  'status': instance.status,
  'data': instance.data,
  'fPagination': instance.fPagination,
  'jAvailableRecords': instance.jAvailableRecords,
  'jPageNumber': instance.jPageNumber,
  'objAdditionalData': instance.objAdditionalData,
};

DocumentTypeStatus _$DocumentTypeStatusFromJson(Map<String, dynamic> json) =>
    DocumentTypeStatus(
      jStatusCode: (json['jStatusCode'] as num?)?.toInt(),
      sResponseText: json['sResponseText'] as String?,
    );

Map<String, dynamic> _$DocumentTypeStatusToJson(DocumentTypeStatus instance) =>
    <String, dynamic>{
      'jStatusCode': instance.jStatusCode,
      'sResponseText': instance.sResponseText,
    };

DocumentTypeModel _$DocumentTypeModelFromJson(Map<String, dynamic> json) =>
    DocumentTypeModel(
      suidDocumentType: json['suidDocumentType'] as String?,
      sDocumentType: json['sDocumentType'] as String?,
      sDescription: json['sDescription'] as String?,
    );

Map<String, dynamic> _$DocumentTypeModelToJson(DocumentTypeModel instance) =>
    <String, dynamic>{
      'suidDocumentType': instance.suidDocumentType,
      'sDocumentType': instance.sDocumentType,
      'sDescription': instance.sDescription,
    };
