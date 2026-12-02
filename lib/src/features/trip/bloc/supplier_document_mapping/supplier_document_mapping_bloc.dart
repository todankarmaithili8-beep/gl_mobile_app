
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gl_mobile_app/src/core/network/api_repository.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_document_mapping/supplier_document_mapping_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_document_mapping/supplier_document_mapping_state.dart';

class SupplierDocumentMappingBloc
    extends Bloc<SupplierDocumentMappingEvent, SupplierDocumentMappingState> {
  final ApiRepository apiRepository;

  SupplierDocumentMappingBloc(this.apiRepository)
      : super(const SupplierDocumentMappingInitial()) {
    on<AddOrUpdateSupplierDocumentMappingEvent>(
      _onAddOrUpdateSupplierDocumentMapping,
    );
  }

  Future<void> _onAddOrUpdateSupplierDocumentMapping(
    AddOrUpdateSupplierDocumentMappingEvent event,
    Emitter<SupplierDocumentMappingState> emit,
  ) async {
    emit(const SupplierDocumentMappingLoading());

    try {
      final response =
          await apiRepository.addOrUpdateSupplierDocumentMapping(
        event.request,
      );

      if (response.status?.jStatusCode == 0) {
        emit(SupplierDocumentMappingSuccess(response));
      } else {
        emit(
          SupplierDocumentMappingFailure(
            response.status?.sResponseText ??
                'Supplier document mapping failed',
          ),
        );
      }
    } catch (e) {
      emit(SupplierDocumentMappingFailure(e.toString()));
    }
  }
}
