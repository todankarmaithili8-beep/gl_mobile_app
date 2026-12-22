// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_pickup_drop_delay_reasons_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllPickupDropDelayReasonsReq _$GetAllPickupDropDelayReasonsReqFromJson(
  Map<String, dynamic> json,
) => GetAllPickupDropDelayReasonsReq(
  sTag: json['sTag'] as String,
  sTimeZone: json['sTimeZone'] as String,
  suidSession: json['suidSession'] as String,
  fPagination: json['fPagination'] as bool,
  sFilter: json['sFilter'] as String,
  jPageNumber: (json['jPageNumber'] as num).toInt(),
  jCount: (json['jCount'] as num).toInt(),
  sSorting: json['sSorting'] as String,
  fWithOutDispatched: json['fWithOutDispatched'] as bool,
);

Map<String, dynamic> _$GetAllPickupDropDelayReasonsReqToJson(
  GetAllPickupDropDelayReasonsReq instance,
) => <String, dynamic>{
  'sTag': instance.sTag,
  'sTimeZone': instance.sTimeZone,
  'suidSession': instance.suidSession,
  'fPagination': instance.fPagination,
  'sFilter': instance.sFilter,
  'jPageNumber': instance.jPageNumber,
  'jCount': instance.jCount,
  'sSorting': instance.sSorting,
  'fWithOutDispatched': instance.fWithOutDispatched,
};
