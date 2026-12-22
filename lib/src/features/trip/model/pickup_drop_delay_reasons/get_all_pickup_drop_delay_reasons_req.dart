
import 'package:json_annotation/json_annotation.dart';

part 'get_all_pickup_drop_delay_reasons_req.g.dart';

@JsonSerializable()
class GetAllPickupDropDelayReasonsReq {
  final String sTag;
  final String sTimeZone;
  final String suidSession;
  final bool fPagination;
  final String sFilter;
  final int jPageNumber;
  final int jCount;
  final String sSorting;
  final bool fWithOutDispatched;

  GetAllPickupDropDelayReasonsReq({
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

  factory GetAllPickupDropDelayReasonsReq.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$GetAllPickupDropDelayReasonsReqFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllPickupDropDelayReasonsReqToJson(this);
}

