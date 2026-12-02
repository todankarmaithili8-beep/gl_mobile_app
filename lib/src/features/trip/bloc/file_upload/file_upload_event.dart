
import 'dart:io';

import 'package:equatable/equatable.dart';

abstract class FileUploadEvent extends Equatable {
  const FileUploadEvent();

  @override
  List<Object?> get props => [];
}

class SaveUploadedFileEvent extends FileUploadEvent {
  final File formFile;
  final int bFileType;
  final String suidLineItem;
  final String suidProcessStep;
  final String suidSession;
  final String sTag;
  final String sTimeZone;

  const SaveUploadedFileEvent({
    required this.formFile,
    required this.bFileType,
    required this.suidLineItem,
    required this.suidProcessStep,
    required this.suidSession,
    required this.sTag,
    required this.sTimeZone,
  });

  @override
  List<Object?> get props => [
        formFile,
        bFileType,
        suidLineItem,
        suidProcessStep,
        suidSession,
        sTag,
        sTimeZone,
      ];
}
