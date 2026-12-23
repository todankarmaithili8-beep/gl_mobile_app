
import 'package:equatable/equatable.dart';
import 'package:gl_mobile_app/src/features/trip/model/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_req.dart';

abstract class AddOrUpdatePickupDropDelayReasonMappingEvent
    extends Equatable {
  const AddOrUpdatePickupDropDelayReasonMappingEvent();

  @override
  List<Object?> get props => [];
}

class AddOrUpdatePickupDropDelayReasonMappingRequested
    extends AddOrUpdatePickupDropDelayReasonMappingEvent {
  final AddOrUpdatePickupDropDelayReasonMappingReq request;

  const AddOrUpdatePickupDropDelayReasonMappingRequested(this.request);

  @override
  List<Object?> get props => [request];
}