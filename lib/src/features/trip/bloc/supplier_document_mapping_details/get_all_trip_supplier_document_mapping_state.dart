

import 'package:equatable/equatable.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_document_mapping_details/get_all_trip_supplier_document_mapping_rsp.dart';
abstract class GetAllTripSupplierDocumentMappingState
    extends Equatable {
  const GetAllTripSupplierDocumentMappingState();

  @override
  List<Object?> get props => [];
}

class GetAllTripSupplierDocumentMappingInitial
    extends GetAllTripSupplierDocumentMappingState {
  const GetAllTripSupplierDocumentMappingInitial();
}

class GetAllTripSupplierDocumentMappingLoading
    extends GetAllTripSupplierDocumentMappingState {
  const GetAllTripSupplierDocumentMappingLoading();
}

class GetAllTripSupplierDocumentMappingSuccess
    extends GetAllTripSupplierDocumentMappingState {
  final GetAllTripSupplierDocumentMappingRsp response;

  const GetAllTripSupplierDocumentMappingSuccess(this.response);

  @override
  List<Object?> get props => [response];
}

class GetAllTripSupplierDocumentMappingFailure
    extends GetAllTripSupplierDocumentMappingState {
  final String message;

  const GetAllTripSupplierDocumentMappingFailure(this.message);

  @override
  List<Object?> get props => [message];
}
