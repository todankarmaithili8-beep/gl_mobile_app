// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_document_type_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllDocumentTypesReq _$GetAllDocumentTypesReqFromJson(
  Map<String, dynamic> json,
) => GetAllDocumentTypesReq(
  fPagination: json['fPagination'] as bool?,
  sFilter: json['sFilter'] as String?,
  jPageNumber: (json['jPageNumber'] as num?)?.toInt(),
  jCount: (json['jCount'] as num?)?.toInt(),
  sSorting: json['sSorting'] as String?,
  fWithoutDispatched: json['fWithoutDispatched'] as bool?,
  suidSession: json['suidSession'] as String,
  sTag: json['sTag'] as String?,
  sTimeZone: json['sTimeZone'] as String?,
);

Map<String, dynamic> _$GetAllDocumentTypesReqToJson(
  GetAllDocumentTypesReq instance,
) => <String, dynamic>{
  'fPagination': instance.fPagination,
  'sFilter': instance.sFilter,
  'jPageNumber': instance.jPageNumber,
  'jCount': instance.jCount,
  'sSorting': instance.sSorting,
  'fWithoutDispatched': instance.fWithoutDispatched,
  'suidSession': instance.suidSession,
  'sTag': instance.sTag,
  'sTimeZone': instance.sTimeZone,
};
