import 'package:equatable/equatable.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_document_mapping/add_or_update_supplier_document_mapping_req.dart';

abstract class SupplierDocumentMappingEvent extends Equatable {
  const SupplierDocumentMappingEvent();

  @override
  List<Object?> get props => [];
}

class AddOrUpdateSupplierDocumentMappingEvent
    extends SupplierDocumentMappingEvent {
  final AddOrUpdateSupplierDocumentMappingReq request;

  const AddOrUpdateSupplierDocumentMappingEvent({
    required this.request,
  });

  @override
  List<Object?> get props => [request];
}