import 'package:equatable/equatable.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_document_mapping/add_or_update_supplier_document_mapping_rsp.dart';

abstract class SupplierDocumentMappingState extends Equatable {
  const SupplierDocumentMappingState();

  @override
  List<Object?> get props => [];
}

class SupplierDocumentMappingInitial
    extends SupplierDocumentMappingState {
  const SupplierDocumentMappingInitial();
}

class SupplierDocumentMappingLoading
    extends SupplierDocumentMappingState {
  const SupplierDocumentMappingLoading();
}

class SupplierDocumentMappingSuccess
    extends SupplierDocumentMappingState {
  final AddOrUpdateSupplierDocumentMappingRsp response;

  const SupplierDocumentMappingSuccess(this.response);

  @override
  List<Object?> get props => [response];
}

class SupplierDocumentMappingFailure
    extends SupplierDocumentMappingState {
  final String message;

  const SupplierDocumentMappingFailure(this.message);

  @override
  List<Object?> get props => [message];
}