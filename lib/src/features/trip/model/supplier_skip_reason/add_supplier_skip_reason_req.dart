class AddSupplierSkipReasonReq {
  String sTag;
  String sTimeZone;
  String suidSession;
  String suidTripSupplierDetails;
  String sSkipReason;

  AddSupplierSkipReasonReq({
    required this.sTag,
    required this.sTimeZone,
    required this.suidSession,
    required this.suidTripSupplierDetails,
    required this.sSkipReason,
  });

  Map<String, dynamic> toJson() {
    return {
      'sTag': sTag,
      'sTimeZone': sTimeZone,
      'suidSession': suidSession,
      'suidTripSupplierDetails': suidTripSupplierDetails,
      'sSkipReason': sSkipReason,
    };
  }
}