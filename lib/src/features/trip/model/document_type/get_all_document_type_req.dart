
import 'package:json_annotation/json_annotation.dart';

part 'get_all_document_type_req.g.dart';

@JsonSerializable()
class GetAllDocumentTypesReq {
  final bool? fPagination;
  final String? sFilter;
  final int? jPageNumber;
  final int? jCount;
  final String? sSorting;
  final bool? fWithoutDispatched;
  final String suidSession;
  final String? sTag;
  final String? sTimeZone;

  const GetAllDocumentTypesReq({
    this.fPagination,
    this.sFilter,
    this.jPageNumber,
    this.jCount,
    this.sSorting,
    this.fWithoutDispatched,
    required this.suidSession,
    this.sTag,
    this.sTimeZone,
  });

  factory GetAllDocumentTypesReq.fromJson(
    Map<String, dynamic> json,
  ) => _$GetAllDocumentTypesReqFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllDocumentTypesReqToJson(this);
}
