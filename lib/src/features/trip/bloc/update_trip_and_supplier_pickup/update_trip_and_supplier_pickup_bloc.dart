
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gl_mobile_app/src/core/network/api_repository.dart';

import 'update_trip_and_supplier_pickup_event.dart';
import 'update_trip_and_supplier_pickup_state.dart';

class UpdateTripAndSupplierPickupBloc
    extends Bloc<
        UpdateTripAndSupplierPickupEvent,
        UpdateTripAndSupplierPickupState> {
  final ApiRepository _apiRepository;

  UpdateTripAndSupplierPickupBloc(this._apiRepository)
      : super(const UpdateTripAndSupplierPickupInitial()) {
    on<UpdateTripAndSupplierPickupRequested>(_onRequested);
  }

  Future<void> _onRequested(
      UpdateTripAndSupplierPickupRequested event,
      Emitter<UpdateTripAndSupplierPickupState> emit,
      ) async {
    debugPrint('========== UPDATE TRIP API START ==========');
    debugPrint('API Event Received');

    emit(const UpdateTripAndSupplierPickupLoading());

    try {
      debugPrint('Sending API Request...');

      final response =
      await _apiRepository.updateTripAndSupplierPickup(
        event.request,
      );

      debugPrint('========== API RESPONSE ==========');
      debugPrint('Status Code: ${response.status?.jStatusCode}');
      debugPrint('Message: ${response.status?.sResponseText}');

      if (response.status?.jStatusCode == 0) {
        debugPrint('UPDATE TRIP API SUCCESS');

        emit(UpdateTripAndSupplierPickupSuccess(response));
      } else {
        debugPrint('UPDATE TRIP API FAILED');

        emit(
          UpdateTripAndSupplierPickupFailure(
            response.status?.sResponseText ??
                'Unable to update trip.',
          ),
        );
      }
    } on DioException catch (e, stackTrace) {
      debugPrint('========== DIO API ERROR ==========');
      debugPrint('Error: ${e.message}');
      debugPrint('Response: ${e.response?.data}');
      debugPrint('Status Code: ${e.response?.statusCode}');
      debugPrint('Stack Trace: $stackTrace');

      emit(
        UpdateTripAndSupplierPickupFailure(
          e.response?.data?.toString() ??
              e.message ??
              'Unknown API error',
        ),
      );
    } catch (e, stackTrace) {
      debugPrint('========== UNKNOWN ERROR ==========');
      debugPrint('$e');
      debugPrint('Stack Trace: $stackTrace');

      emit(
        UpdateTripAndSupplierPickupFailure(
          e.toString(),
        ),
      );
    }
  }
}
