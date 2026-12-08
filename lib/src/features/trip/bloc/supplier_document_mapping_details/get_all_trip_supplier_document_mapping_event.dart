
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_document_mapping_details/get_all_trip_supplier_document_mapping_req.dart';
abstract class GetAllTripSupplierDocumentMappingEvent
    extends Equatable {
  const GetAllTripSupplierDocumentMappingEvent();

  @override
  List<Object?> get props => [];
}

class FetchTripSupplierDocumentMappingEvent
    extends GetAllTripSupplierDocumentMappingEvent {
  final GetAllTripSupplierDocumentMappingReq request;

  const FetchTripSupplierDocumentMappingEvent({
    required this.request,
  });

  @override
  List<Object?> get props => [request];
}
