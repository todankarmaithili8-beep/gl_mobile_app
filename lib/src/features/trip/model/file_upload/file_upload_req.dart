import 'package:dio/dio.dart';

class FileUploadReq {
  final MultipartFile formFile;
  final int bFileType;
  final String suidLineItem;
  final String suidProcessStep;
  final String suidSession;
  final String sTag;
  final String sTimeZone;

  FileUploadReq({
    required this.formFile,
    required this.bFileType,
    required this.suidLineItem,
    required this.suidProcessStep,
    required this.suidSession,
    required this.sTag,
    required this.sTimeZone,
  });
}