import 'package:equatable/equatable.dart';
import 'package:gl_mobile_app/src/features/trip/model/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_rsp.dart';

abstract class AddOrUpdatePickupDropDelayReasonMappingState
    extends Equatable {
  const AddOrUpdatePickupDropDelayReasonMappingState();

  @override
  List<Object?> get props => [];
}

class AddOrUpdatePickupDropDelayReasonMappingInitial
    extends AddOrUpdatePickupDropDelayReasonMappingState {
  const AddOrUpdatePickupDropDelayReasonMappingInitial();
}

class AddOrUpdatePickupDropDelayReasonMappingLoading
    extends AddOrUpdatePickupDropDelayReasonMappingState {
  const AddOrUpdatePickupDropDelayReasonMappingLoading();
}

class AddOrUpdatePickupDropDelayReasonMappingSuccess
    extends AddOrUpdatePickupDropDelayReasonMappingState {
  final AddOrUpdatePickupDropDelayReasonMappingRes response;

  const AddOrUpdatePickupDropDelayReasonMappingSuccess(this.response);

  @override
  List<Object?> get props => [response];
}

class AddOrUpdatePickupDropDelayReasonMappingFailure
    extends AddOrUpdatePickupDropDelayReasonMappingState {
  final String message;

  const AddOrUpdatePickupDropDelayReasonMappingFailure(this.message);

  @override
  List<Object?> get props => [message];
}
