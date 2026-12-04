
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gl_mobile_app/src/core/network/api_repository.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/document_type/document_type_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/document_type/document_type_state.dart';

class DocumentTypeBloc
    extends Bloc<DocumentTypeEvent, DocumentTypeState> {
  final ApiRepository apiRepository;

  DocumentTypeBloc(this.apiRepository)
      : super(const DocumentTypeInitial()) {
    on<FetchDocumentTypes>(_onFetchDocumentTypes);
  }

  Future<void> _onFetchDocumentTypes(
    FetchDocumentTypes event,
    Emitter<DocumentTypeState> emit,
  ) async {
    emit(const DocumentTypeLoading());

    try {
      final response = await apiRepository.getAllDocumentTypes(
        event.request,
      );

      print('DOCUMENT TYPE STATUS: ${response.status?.jStatusCode}');
      print('DOCUMENT TYPE MESSAGE: ${response.status?.sResponseText}');
      print('DOCUMENT TYPE DATA: ${response.data}');

      if (response.status?.jStatusCode == 0) {
        emit(DocumentTypeSuccess(response));
      } else {
        emit(
          DocumentTypeFailure(
            response.status?.sResponseText ??
                'Unable to load document types',
          ),
        );
      }
    } catch (e, stackTrace) {
      print('DOCUMENT TYPE ERROR: $e');
      print(stackTrace);

      emit(DocumentTypeFailure(e.toString()));
    }
  }
}
