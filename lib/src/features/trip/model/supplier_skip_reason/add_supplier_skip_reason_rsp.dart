import 'package:json_annotation/json_annotation.dart';

part 'add_supplier_skip_reason_rsp.g.dart';
@JsonSerializable()
class AddSupplierSkipReasonRes {
  String? sTag;
  String? sExtraInfo;
  AddSupplierSkipReasonStatus? status;

  AddSupplierSkipReasonRes({
    this.sTag,
    this.sExtraInfo,
    this.status,
  });

  factory AddSupplierSkipReasonRes.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$AddSupplierSkipReasonResFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AddSupplierSkipReasonResToJson(this);
}

@JsonSerializable()
class AddSupplierSkipReasonStatus {
  int? jStatusCode;
  String? sResponseText;

  AddSupplierSkipReasonStatus({
    this.jStatusCode,
    this.sResponseText,
  });

  factory AddSupplierSkipReasonStatus.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$AddSupplierSkipReasonStatusFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AddSupplierSkipReasonStatusToJson(this);
}