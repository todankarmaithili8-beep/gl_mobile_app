
import 'package:json_annotation/json_annotation.dart';

part 'get_all_trip_supplier_document_mapping_req.g.dart';

@JsonSerializable()
class GetAllTripSupplierDocumentMappingReq {
  final String sTag;
  final String sTimeZone;
  final String suidSession;
  final bool fPagination;
  final String sFilter;
  final int jPageNumber;
  final int jCount;
  final String sSorting;
  final bool fWithOutDispatched;

  GetAllTripSupplierDocumentMappingReq({
    required this.sTag,
    required this.sTimeZone,
    required this.suidSession,
    required this.fPagination,
    required this.sFilter,
    required this.jPageNumber,
    required this.jCount,
    required this.sSorting,
    required this.fWithOutDispatched,
  });

  factory GetAllTripSupplierDocumentMappingReq.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$GetAllTripSupplierDocumentMappingReqFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllTripSupplierDocumentMappingReqToJson(this);
}
