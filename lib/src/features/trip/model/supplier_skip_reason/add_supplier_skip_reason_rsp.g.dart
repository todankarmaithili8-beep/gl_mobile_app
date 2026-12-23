// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_supplier_skip_reason_rsp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddSupplierSkipReasonRes _$AddSupplierSkipReasonResFromJson(
  Map<String, dynamic> json,
) => AddSupplierSkipReasonRes(
  sTag: json['sTag'] as String?,
  sExtraInfo: json['sExtraInfo'] as String?,
  status: json['status'] == null
      ? null
      : AddSupplierSkipReasonStatus.fromJson(
          json['status'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$AddSupplierSkipReasonResToJson(
  AddSupplierSkipReasonRes instance,
) => <String, dynamic>{
  'sTag': instance.sTag,
  'sExtraInfo': instance.sExtraInfo,
  'status': instance.status,
};

AddSupplierSkipReasonStatus _$AddSupplierSkipReasonStatusFromJson(
  Map<String, dynamic> json,
) => AddSupplierSkipReasonStatus(
  jStatusCode: (json['jStatusCode'] as num?)?.toInt(),
  sResponseText: json['sResponseText'] as String?,
);

Map<String, dynamic> _$AddSupplierSkipReasonStatusToJson(
  AddSupplierSkipReasonStatus instance,
) => <String, dynamic>{
  'jStatusCode': instance.jStatusCode,
  'sResponseText': instance.sResponseText,
};
