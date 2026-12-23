import 'package:equatable/equatable.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_skip_reason/add_supplier_skip_reason_rsp.dart';

abstract class AddSupplierSkipReasonState extends Equatable {
  const AddSupplierSkipReasonState();

  @override
  List<Object?> get props => [];
}

class AddSupplierSkipReasonInitial
    extends AddSupplierSkipReasonState {}

class AddSupplierSkipReasonLoading
    extends AddSupplierSkipReasonState {}

class AddSupplierSkipReasonSuccess
    extends AddSupplierSkipReasonState {
  final AddSupplierSkipReasonRes response;

  const AddSupplierSkipReasonSuccess(this.response);

  @override
  List<Object?> get props => [response];
}

class AddSupplierSkipReasonFailure
    extends AddSupplierSkipReasonState {
  final String message;

  const AddSupplierSkipReasonFailure(this.message);

  @override
  List<Object?> get props => [message];
}