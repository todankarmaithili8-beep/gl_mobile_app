class AddOrUpdatePickupDropDelayReasonMappingRes {
  String? sTag;
  String? sExtraInfo;
  DelayReasonMappingStatus? status;

  AddOrUpdatePickupDropDelayReasonMappingRes({
    this.sTag,
    this.sExtraInfo,
    this.status,
  });

  factory AddOrUpdatePickupDropDelayReasonMappingRes.fromJson(
      Map<String, dynamic> json,
      ) {
    return AddOrUpdatePickupDropDelayReasonMappingRes(
      sTag: json['sTag'],
      sExtraInfo: json['sExtraInfo'],
      status: json['status'] != null
          ? DelayReasonMappingStatus.fromJson(json['status'])
          : null,
    );
  }
}

class DelayReasonMappingStatus {
  int? jStatusCode;
  String? sResponseText;

  DelayReasonMappingStatus({
    this.jStatusCode,
    this.sResponseText,
  });

  factory DelayReasonMappingStatus.fromJson(
      Map<String, dynamic> json,
      ) {
    return DelayReasonMappingStatus(
      jStatusCode: json['jStatusCode'],
      sResponseText: json['sResponseText'],
    );
  }
}