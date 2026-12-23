import 'package:equatable/equatable.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_skip_reason/add_supplier_skip_reason_req.dart';

abstract class AddSupplierSkipReasonEvent extends Equatable {
  const AddSupplierSkipReasonEvent();

  @override
  List<Object?> get props => [];
}

class AddSupplierSkipReasonRequested
    extends AddSupplierSkipReasonEvent {
  final AddSupplierSkipReasonReq request;

  const AddSupplierSkipReasonRequested(this.request);

  @override
  List<Object?> get props => [request];
}
