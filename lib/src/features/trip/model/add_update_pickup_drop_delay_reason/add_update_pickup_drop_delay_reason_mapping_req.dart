
class AddOrUpdatePickupDropDelayReasonMappingReq {
  String? sTag;
  String? sTimeZone;
  String? suidSession;
  String? suidSupplierDetails;
  List<PickupDropDelayReasonMapping>? liPickupDropDelayReasons;

  AddOrUpdatePickupDropDelayReasonMappingReq({
    this.sTag,
    this.sTimeZone,
    this.suidSession,
    this.suidSupplierDetails,
    this.liPickupDropDelayReasons,
  });

  Map<String, dynamic> toJson() {
    return {
      "sTag": sTag,
      "sTimeZone": sTimeZone,
      "suidSession": suidSession,
      "suidSupplierDetails": suidSupplierDetails,
      "liPickupDropDelayReasons":
      liPickupDropDelayReasons?.map((e) => e.toJson()).toList(),
    };
  }
}

class PickupDropDelayReasonMapping {
  String? suidPickupDropDelayReason;
  String? sPickupDropDelayReason;
  String? sReasonforDelay;
  String? sType;
  int? jType;

  PickupDropDelayReasonMapping({
    this.suidPickupDropDelayReason,
    this.sPickupDropDelayReason,
    this.sReasonforDelay,
    this.sType,
    this.jType,
  });

  Map<String, dynamic> toJson() {
    return {
      "suidPickupDropDelayReason": suidPickupDropDelayReason,
      "sPickupDropDelayReason": sPickupDropDelayReason,
      "sReasonforDelay": sReasonforDelay,
      "sType": sType,
      "jType": jType,
    };
  }
}