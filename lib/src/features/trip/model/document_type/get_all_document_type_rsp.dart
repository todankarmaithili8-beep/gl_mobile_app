
import 'package:json_annotation/json_annotation.dart';

part 'get_all_document_type_rsp.g.dart';

@JsonSerializable()
class GetAllDocumentTypesRsp {
  final String? sTag;
  final String? sExtraInfo;
  final DocumentTypeStatus? status;
  final List<DocumentTypeModel>? data;
  final bool? fPagination;
  final int? jAvailableRecords;
  final int? jPageNumber;
  final Map<String, dynamic>? objAdditionalData;

  const GetAllDocumentTypesRsp({
    this.sTag,
    this.sExtraInfo,
    this.status,
    this.data,
    this.fPagination,
    this.jAvailableRecords,
    this.jPageNumber,
    this.objAdditionalData,
  });

  factory GetAllDocumentTypesRsp.fromJson(
    Map<String, dynamic> json,
  ) => _$GetAllDocumentTypesRspFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllDocumentTypesRspToJson(this);
}

@JsonSerializable()
class DocumentTypeStatus {
  final int? jStatusCode;
  final String? sResponseText;

  const DocumentTypeStatus({
    this.jStatusCode,
    this.sResponseText,
  });

  factory DocumentTypeStatus.fromJson(Map<String, dynamic> json) =>
      _$DocumentTypeStatusFromJson(json);

  Map<String, dynamic> toJson() =>
      _$DocumentTypeStatusToJson(this);
}

@JsonSerializable()
class DocumentTypeModel {
  final String? suidDocumentType;
  final String? sDocumentType;
  final String? sDescription;

  const DocumentTypeModel({
    this.suidDocumentType,
    this.sDocumentType,
    this.sDescription,
  });

  factory DocumentTypeModel.fromJson(Map<String, dynamic> json) =>
      _$DocumentTypeModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$DocumentTypeModelToJson(this);
}
