import 'package:equatable/equatable.dart';
import 'package:gl_mobile_app/src/features/trip/model/file_upload/file_upload_rsp.dart';

abstract class FileUploadState extends Equatable {
  const FileUploadState();

  @override
  List<Object?> get props => [];
}

class FileUploadInitial extends FileUploadState {
  const FileUploadInitial();
}

class FileUploadLoading extends FileUploadState {
  const FileUploadLoading();
}

class FileUploadSuccess extends FileUploadState {
  final FileUploadRsp response;

  const FileUploadSuccess(this.response);

  @override
  List<Object?> get props => [response];
}

class FileUploadFailure extends FileUploadState {
  final String message;

  const FileUploadFailure(this.message);

  @override
  List<Object?> get props => [message];
}