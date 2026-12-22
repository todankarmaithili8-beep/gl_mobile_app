
import 'package:json_annotation/json_annotation.dart';

part 'get_all_pickup_drop_delay_reasons_rsp.g.dart';

@JsonSerializable()
class GetAllPickupDropDelayReasonsRsp {
  final String? sTag;
  final String? sExtraInfo;
  final PickupDropDelayReasonStatus? status;
  final List<PickupDropDelayReasonModel>? data;
  final bool? fPagination;
  final int? jAvailableRecords;
  final int? jPageNumber;
  final Map<String, dynamic>? objAdditionalData;

  GetAllPickupDropDelayReasonsRsp({
    this.sTag,
    this.sExtraInfo,
    this.status,
    this.data,
    this.fPagination,
    this.jAvailableRecords,
    this.jPageNumber,
    this.objAdditionalData,
  });

  factory GetAllPickupDropDelayReasonsRsp.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$GetAllPickupDropDelayReasonsRspFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllPickupDropDelayReasonsRspToJson(this);
}

@JsonSerializable()
class PickupDropDelayReasonStatus {
  final int? jStatusCode;
  final String? sResponseText;

  PickupDropDelayReasonStatus({
    this.jStatusCode,
    this.sResponseText,
  });

  factory PickupDropDelayReasonStatus.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$PickupDropDelayReasonStatusFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PickupDropDelayReasonStatusToJson(this);
}

@JsonSerializable()
class PickupDropDelayReasonModel {
  final String? suidPickupDropDelayReason;
  final String? sPickupDropDelayReason;
  final String? sReasonforDelay;
  final String? sType;
  final int? jType;

  PickupDropDelayReasonModel({
    this.suidPickupDropDelayReason,
    this.sPickupDropDelayReason,
    this.sReasonforDelay,
    this.sType,
    this.jType,
  });

  factory PickupDropDelayReasonModel.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$PickupDropDelayReasonModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PickupDropDelayReasonModelToJson(this);
}
