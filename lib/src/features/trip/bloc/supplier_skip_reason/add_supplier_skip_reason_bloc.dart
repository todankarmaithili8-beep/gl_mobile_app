import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gl_mobile_app/src/core/network/api_repository.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_skip_reason/add_supplier_skip_reason_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_skip_reason/add_supplier_skip_reason_state.dart';

class AddSupplierSkipReasonBloc extends Bloc<
    AddSupplierSkipReasonEvent,
    AddSupplierSkipReasonState> {
  final ApiRepository apiRepository;

  AddSupplierSkipReasonBloc(this.apiRepository)
      : super(AddSupplierSkipReasonInitial()) {
    on<AddSupplierSkipReasonRequested>((event, emit) async {
      emit(AddSupplierSkipReasonLoading());

      try {
        final response =
        await apiRepository.addSupplierSkipReason(event.request);

        if (response.status?.jStatusCode == 0) {
          emit(AddSupplierSkipReasonSuccess(response));
        } else {
          emit(AddSupplierSkipReasonFailure(
            response.status?.sResponseText ?? 'Skip failed',
          ));
        }
      } catch (e) {
        emit(AddSupplierSkipReasonFailure(e.toString()));
      }
    });
  }
}
