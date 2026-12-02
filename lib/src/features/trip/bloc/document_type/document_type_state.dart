
import 'package:equatable/equatable.dart';
import 'package:gl_mobile_app/src/features/trip/model/document_type/get_all_document_type_rsp.dart';

abstract class DocumentTypeState extends Equatable {
  const DocumentTypeState();

  @override
  List<Object?> get props => [];
}

class DocumentTypeInitial extends DocumentTypeState {
  const DocumentTypeInitial();
}

class DocumentTypeLoading extends DocumentTypeState {
  const DocumentTypeLoading();
}

class DocumentTypeSuccess extends DocumentTypeState {
  final GetAllDocumentTypesRsp response;

  const DocumentTypeSuccess(this.response);

  @override
  List<Object?> get props => [response];
}

class DocumentTypeFailure extends DocumentTypeState {
  final String message;

  const DocumentTypeFailure(this.message);

  @override
  List<Object?> get props => [message];
}
