// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_pickup_drop_delay_reasons_rsp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllPickupDropDelayReasonsRsp _$GetAllPickupDropDelayReasonsRspFromJson(
  Map<String, dynamic> json,
) => GetAllPickupDropDelayReasonsRsp(
  sTag: json['sTag'] as String?,
  sExtraInfo: json['sExtraInfo'] as String?,
  status: json['status'] == null
      ? null
      : PickupDropDelayReasonStatus.fromJson(
          json['status'] as Map<String, dynamic>,
        ),
  data: (json['data'] as List<dynamic>?)
      ?.map(
        (e) => PickupDropDelayReasonModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  fPagination: json['fPagination'] as bool?,
  jAvailableRecords: (json['jAvailableRecords'] as num?)?.toInt(),
  jPageNumber: (json['jPageNumber'] as num?)?.toInt(),
  objAdditionalData: json['objAdditionalData'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$GetAllPickupDropDelayReasonsRspToJson(
  GetAllPickupDropDelayReasonsRsp instance,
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

PickupDropDelayReasonStatus _$PickupDropDelayReasonStatusFromJson(
  Map<String, dynamic> json,
) => PickupDropDelayReasonStatus(
  jStatusCode: (json['jStatusCode'] as num?)?.toInt(),
  sResponseText: json['sResponseText'] as String?,
);

Map<String, dynamic> _$PickupDropDelayReasonStatusToJson(
  PickupDropDelayReasonStatus instance,
) => <String, dynamic>{
  'jStatusCode': instance.jStatusCode,
  'sResponseText': instance.sResponseText,
};

PickupDropDelayReasonModel _$PickupDropDelayReasonModelFromJson(
  Map<String, dynamic> json,
) => PickupDropDelayReasonModel(
  suidPickupDropDelayReason: json['suidPickupDropDelayReason'] as String?,
  sPickupDropDelayReason: json['sPickupDropDelayReason'] as String?,
  sReasonforDelay: json['sReasonforDelay'] as String?,
  sType: json['sType'] as String?,
  jType: (json['jType'] as num?)?.toInt(),
);

Map<String, dynamic> _$PickupDropDelayReasonModelToJson(
  PickupDropDelayReasonModel instance,
) => <String, dynamic>{
  'suidPickupDropDelayReason': instance.suidPickupDropDelayReason,
  'sPickupDropDelayReason': instance.sPickupDropDelayReason,
  'sReasonforDelay': instance.sReasonforDelay,
  'sType': instance.sType,
  'jType': instance.jType,
};
