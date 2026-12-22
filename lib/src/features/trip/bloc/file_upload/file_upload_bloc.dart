import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gl_mobile_app/src/core/network/api_repository.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/file_upload/file_upload_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/file_upload/file_upload_state.dart';

class FileUploadBloc extends Bloc<FileUploadEvent, FileUploadState> {
  final ApiRepository apiRepository;

  FileUploadBloc(this.apiRepository)
      : super(const FileUploadInitial()) {
    on<SaveUploadedFileEvent>(_onSaveUploadedFile);
  }

  Future<void> _onSaveUploadedFile(
    SaveUploadedFileEvent event,
    Emitter<FileUploadState> emit,
  ) async {
    emit(const FileUploadLoading());

    try {
      final response = await apiRepository.saveUploadedFile(
        formFile: event.formFile,
        bFileType: event.bFileType,
        suidLineItem: event.suidLineItem,
        suidProcessStep: event.suidProcessStep,
        suidSession: event.suidSession,
        sTag: event.sTag,
        sTimeZone: event.sTimeZone,
      );


      if (response.status?.jStatusCode == 0 &&
          (response.filePathList?.isNotEmpty ?? false)) {
        emit(FileUploadSuccess(response));
      } else {
        emit(
          FileUploadFailure(
            response.status?.sResponseText ?? 'File upload failed',
          ),
        );
      }
    } on DioException catch (e) {
      print('UPLOAD STATUS: ${e.response?.statusCode}');
      print('UPLOAD RESPONSE: ${e.response?.data}');
      print('UPLOAD REQUEST DATA: ${e.requestOptions.data}');

      emit(
        FileUploadFailure(
          e.response?.data.toString() ??
              e.message ??
              'File upload failed',
        ),
      );
    } catch (e) {
      print('UPLOAD ERROR: $e');
      emit(FileUploadFailure(e.toString()));
    }
  }
}