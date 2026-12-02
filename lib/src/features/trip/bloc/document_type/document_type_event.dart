
import 'package:equatable/equatable.dart';
import 'package:gl_mobile_app/src/features/trip/model/document_type/get_all_document_type_req.dart';

abstract class DocumentTypeEvent extends Equatable {
  const DocumentTypeEvent();

  @override
  List<Object?> get props => [];
}

class FetchDocumentTypes extends DocumentTypeEvent {
  final GetAllDocumentTypesReq request;

  const FetchDocumentTypes({required this.request});

  @override
  List<Object?> get props => [request];
}
