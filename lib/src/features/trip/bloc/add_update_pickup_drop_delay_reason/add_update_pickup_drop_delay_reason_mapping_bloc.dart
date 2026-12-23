
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gl_mobile_app/src/core/network/api_repository.dart';
import 'package:gl_mobile_app/src/features/trip/model/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_rsp.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_state.dart';


class AddOrUpdatePickupDropDelayReasonMappingBloc extends Bloc<
    AddOrUpdatePickupDropDelayReasonMappingEvent,
    AddOrUpdatePickupDropDelayReasonMappingState> {
  final ApiRepository apiRepository;

  AddOrUpdatePickupDropDelayReasonMappingBloc({
    required this.apiRepository,
  }) : super(
    const AddOrUpdatePickupDropDelayReasonMappingInitial(),
  ) {
    on<AddOrUpdatePickupDropDelayReasonMappingRequested>(
      _onAddOrUpdatePickupDropDelayReasonMapping,
    );
  }

  Future<void> _onAddOrUpdatePickupDropDelayReasonMapping(
      AddOrUpdatePickupDropDelayReasonMappingRequested event,
      Emitter<AddOrUpdatePickupDropDelayReasonMappingState> emit,
      ) async {
    emit(
      const AddOrUpdatePickupDropDelayReasonMappingLoading(),
    );

    try {
      final response =
      await apiRepository.addOrUpdatePickupDropDelayReasonMapping(
        event.request,
      );

      if (response.status?.jStatusCode == 0) {
        emit(
          AddOrUpdatePickupDropDelayReasonMappingSuccess(response),
        );
      } else {
        emit(
          AddOrUpdatePickupDropDelayReasonMappingFailure(
            response.status?.sResponseText ??
                'Failed to save delay reasons',
          ),
        );
      }
    } catch (e) {
      emit(
        AddOrUpdatePickupDropDelayReasonMappingFailure(e.toString()),
      );
    }
  }
}
