

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gl_mobile_app/src/core/network/api_repository.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_state.dart';

class GetAllPickupDropDelayReasonsBloc extends Bloc<
    GetAllPickupDropDelayReasonsEvent,
    GetAllPickupDropDelayReasonsState> {
  final ApiRepository apiRepository;

  GetAllPickupDropDelayReasonsBloc(this.apiRepository)
      : super(const GetAllPickupDropDelayReasonsInitial()) {
    on<FetchPickupDropDelayReasonsEvent>(_onFetchPickupDropDelayReasons);
  }

  Future<void> _onFetchPickupDropDelayReasons(
      FetchPickupDropDelayReasonsEvent event,
      Emitter<GetAllPickupDropDelayReasonsState> emit,
      ) async {
    emit(const GetAllPickupDropDelayReasonsLoading());

    try {
      final response =
      await apiRepository.getAllPickupDropDelayReasons(event.request);

      if (response.status?.jStatusCode == 0) {
        emit(GetAllPickupDropDelayReasonsSuccess(response));
      } else {
        emit(
          GetAllPickupDropDelayReasonsFailure(
            response.status?.sResponseText ?? 'Unable to fetch delay reasons',
          ),
        );
      }
    } catch (e) {
      emit(GetAllPickupDropDelayReasonsFailure(e.toString()));
    }
  }
}
