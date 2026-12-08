
import 'package:json_annotation/json_annotation.dart';

part 'get_all_trip_supplier_document_mapping_rsp.g.dart';

@JsonSerializable()
class GetAllTripSupplierDocumentMappingRsp {
  final String? sTag;
  final String? sExtraInfo;
  final GetAllSupplierDocumentMappingStatus? status;
  final List<GetAllSupplierDocumentMappingData>? data;
  final bool? fPagination;
  final int? jAvailableRecords;
  final int? jPageNumber;
  final Map<String, dynamic>? objAdditionalData;

  GetAllTripSupplierDocumentMappingRsp({
    this.sTag,
    this.sExtraInfo,
    this.status,
    this.data,
    this.fPagination,
    this.jAvailableRecords,
    this.jPageNumber,
    this.objAdditionalData,
  });

  factory GetAllTripSupplierDocumentMappingRsp.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$GetAllTripSupplierDocumentMappingRspFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllTripSupplierDocumentMappingRspToJson(this);
}

@JsonSerializable()
class GetAllSupplierDocumentMappingStatus {
  final int? jStatusCode;
  final String? sResponseText;

  GetAllSupplierDocumentMappingStatus({
    this.jStatusCode,
    this.sResponseText,
  });

  factory GetAllSupplierDocumentMappingStatus.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$GetAllSupplierDocumentMappingStatusFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllSupplierDocumentMappingStatusToJson(this);
}

@JsonSerializable()
class GetAllSupplierDocumentMappingData {
  final String? suidDocumentType;
  final String? sFilePath;
  final String? suidTripSupplierDocumentMap;
  final String? suidTripSupplierDetails;
  final String? sDocumentType;
  final String? sSupplier;
  final String? sTripId;
  final String? sSupplierName;

  GetAllSupplierDocumentMappingData({
    this.suidDocumentType,
    this.sFilePath,
    this.suidTripSupplierDocumentMap,
    this.suidTripSupplierDetails,
    this.sDocumentType,
    this.sSupplier,
    this.sTripId,
    this.sSupplierName,
  });

  factory GetAllSupplierDocumentMappingData.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$GetAllSupplierDocumentMappingDataFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllSupplierDocumentMappingDataToJson(this);
}
