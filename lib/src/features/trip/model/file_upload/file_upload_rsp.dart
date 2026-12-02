import 'package:json_annotation/json_annotation.dart';

part 'file_upload_rsp.g.dart';

@JsonSerializable()
class FileUploadRsp {
  final String? sTag;
  final String? sExtraInfo;
  final FileUploadStatus? status;
  final List<String>? filePathList;

  FileUploadRsp({
    this.sTag,
    this.sExtraInfo,
    this.status,
    this.filePathList,
  });

  factory FileUploadRsp.fromJson(Map<String, dynamic> json) =>
      _$FileUploadRspFromJson(json);

  Map<String, dynamic> toJson() => _$FileUploadRspToJson(this);
}

@JsonSerializable()
class FileUploadStatus {
  final int? jStatusCode;
  final String? sResponseText;

  FileUploadStatus({
    this.jStatusCode,
    this.sResponseText,
  });

  factory FileUploadStatus.fromJson(Map<String, dynamic> json) =>
      _$FileUploadStatusFromJson(json);

  Map<String, dynamic> toJson() => _$FileUploadStatusToJson(this);
}