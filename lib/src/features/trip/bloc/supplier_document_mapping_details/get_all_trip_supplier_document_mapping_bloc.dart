
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gl_mobile_app/src/core/network/api_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gl_mobile_app/src/core/network/api_repository.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_document_mapping_details/get_all_trip_supplier_document_mapping_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_document_mapping_details/get_all_trip_supplier_document_mapping_state.dart';

class GetAllTripSupplierDocumentMappingBloc extends Bloc<
    GetAllTripSupplierDocumentMappingEvent,
    GetAllTripSupplierDocumentMappingState> {
  final ApiRepository apiRepository;

  GetAllTripSupplierDocumentMappingBloc(this.apiRepository)
      : super(const GetAllTripSupplierDocumentMappingInitial()) {
    on<FetchTripSupplierDocumentMappingEvent>(
      _onFetchTripSupplierDocumentMapping,
    );
  }

  Future<void> _onFetchTripSupplierDocumentMapping(
    FetchTripSupplierDocumentMappingEvent event,
    Emitter<GetAllTripSupplierDocumentMappingState> emit,
  ) async {
    emit(const GetAllTripSupplierDocumentMappingLoading());

    try {
      final response =
          await apiRepository.getAllTripSupplierDocumentMapping(
        event.request,
      );

      if (response.status?.jStatusCode == 0) {
        emit(GetAllTripSupplierDocumentMappingSuccess(response));
      } else {
        emit(
          GetAllTripSupplierDocumentMappingFailure(
            response.status?.sResponseText ??
                'Unable to fetch supplier documents',
          ),
        );
      }
    } catch (e) {
      emit(GetAllTripSupplierDocumentMappingFailure(e.toString()));
    }
  }
}
