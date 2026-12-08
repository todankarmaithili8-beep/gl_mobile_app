// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_trip_supplier_document_mapping_rsp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllTripSupplierDocumentMappingRsp
_$GetAllTripSupplierDocumentMappingRspFromJson(Map<String, dynamic> json) =>
    GetAllTripSupplierDocumentMappingRsp(
      sTag: json['sTag'] as String?,
      sExtraInfo: json['sExtraInfo'] as String?,
      status: json['status'] == null
          ? null
          : GetAllSupplierDocumentMappingStatus.fromJson(
              json['status'] as Map<String, dynamic>,
            ),
      data: (json['data'] as List<dynamic>?)
          ?.map(
            (e) => GetAllSupplierDocumentMappingData.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      fPagination: json['fPagination'] as bool?,
      jAvailableRecords: (json['jAvailableRecords'] as num?)?.toInt(),
      jPageNumber: (json['jPageNumber'] as num?)?.toInt(),
      objAdditionalData: json['objAdditionalData'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$GetAllTripSupplierDocumentMappingRspToJson(
  GetAllTripSupplierDocumentMappingRsp instance,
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

GetAllSupplierDocumentMappingStatus
_$GetAllSupplierDocumentMappingStatusFromJson(Map<String, dynamic> json) =>
    GetAllSupplierDocumentMappingStatus(
      jStatusCode: (json['jStatusCode'] as num?)?.toInt(),
      sResponseText: json['sResponseText'] as String?,
    );

Map<String, dynamic> _$GetAllSupplierDocumentMappingStatusToJson(
  GetAllSupplierDocumentMappingStatus instance,
) => <String, dynamic>{
  'jStatusCode': instance.jStatusCode,
  'sResponseText': instance.sResponseText,
};

GetAllSupplierDocumentMappingData _$GetAllSupplierDocumentMappingDataFromJson(
  Map<String, dynamic> json,
) => GetAllSupplierDocumentMappingData(
  suidDocumentType: json['suidDocumentType'] as String?,
  sFilePath: json['sFilePath'] as String?,
  suidTripSupplierDocumentMap: json['suidTripSupplierDocumentMap'] as String?,
  suidTripSupplierDetails: json['suidTripSupplierDetails'] as String?,
  sDocumentType: json['sDocumentType'] as String?,
  sSupplier: json['sSupplier'] as String?,
  sTripId: json['sTripId'] as String?,
  sSupplierName: json['sSupplierName'] as String?,
);

Map<String, dynamic> _$GetAllSupplierDocumentMappingDataToJson(
  GetAllSupplierDocumentMappingData instance,
) => <String, dynamic>{
  'suidDocumentType': instance.suidDocumentType,
  'sFilePath': instance.sFilePath,
  'suidTripSupplierDocumentMap': instance.suidTripSupplierDocumentMap,
  'suidTripSupplierDetails': instance.suidTripSupplierDetails,
  'sDocumentType': instance.sDocumentType,
  'sSupplier': instance.sSupplier,
  'sTripId': instance.sTripId,
  'sSupplierName': instance.sSupplierName,
};
