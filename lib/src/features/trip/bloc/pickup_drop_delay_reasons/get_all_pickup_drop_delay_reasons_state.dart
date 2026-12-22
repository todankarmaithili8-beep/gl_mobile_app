
import 'package:equatable/equatable.dart';

import 'package:gl_mobile_app/src/features/trip/model/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_rsp.dart';

abstract class GetAllPickupDropDelayReasonsState extends Equatable {
  const GetAllPickupDropDelayReasonsState();

  @override
  List<Object?> get props => [];
}

class GetAllPickupDropDelayReasonsInitial
    extends GetAllPickupDropDelayReasonsState {
  const GetAllPickupDropDelayReasonsInitial();
}

class GetAllPickupDropDelayReasonsLoading
    extends GetAllPickupDropDelayReasonsState {
  const GetAllPickupDropDelayReasonsLoading();
}

class GetAllPickupDropDelayReasonsSuccess
    extends GetAllPickupDropDelayReasonsState {
  final GetAllPickupDropDelayReasonsRsp response;

  const GetAllPickupDropDelayReasonsSuccess(this.response);

  @override
  List<Object?> get props => [response];
}

class GetAllPickupDropDelayReasonsFailure
    extends GetAllPickupDropDelayReasonsState {
  final String message;

  const GetAllPickupDropDelayReasonsFailure(this.message);

  @override
  List<Object?> get props => [message];
}

