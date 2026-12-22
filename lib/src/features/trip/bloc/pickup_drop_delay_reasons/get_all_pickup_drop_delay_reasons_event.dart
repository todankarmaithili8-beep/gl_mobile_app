
import 'package:equatable/equatable.dart';

import 'package:gl_mobile_app/src/features/trip/model/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_req.dart';

abstract class GetAllPickupDropDelayReasonsEvent extends Equatable {
  const GetAllPickupDropDelayReasonsEvent();

  @override
  List<Object?> get props => [];
}

class FetchPickupDropDelayReasonsEvent
    extends GetAllPickupDropDelayReasonsEvent {
  final GetAllPickupDropDelayReasonsReq request;

  const FetchPickupDropDelayReasonsEvent({
    required this.request,
  });

  @override
  List<Object?> get props => [request];
}

