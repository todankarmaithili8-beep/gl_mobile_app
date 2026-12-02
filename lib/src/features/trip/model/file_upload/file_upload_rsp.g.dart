// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_upload_rsp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileUploadRsp _$FileUploadRspFromJson(Map<String, dynamic> json) =>
    FileUploadRsp(
      sTag: json['sTag'] as String?,
      sExtraInfo: json['sExtraInfo'] as String?,
      status: json['status'] == null
          ? null
          : FileUploadStatus.fromJson(json['status'] as Map<String, dynamic>),
      filePathList: (json['filePathList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$FileUploadRspToJson(FileUploadRsp instance) =>
    <String, dynamic>{
      'sTag': instance.sTag,
      'sExtraInfo': instance.sExtraInfo,
      'status': instance.status,
      'filePathList': instance.filePathList,
    };

FileUploadStatus _$FileUploadStatusFromJson(Map<String, dynamic> json) =>
    FileUploadStatus(
      jStatusCode: (json['jStatusCode'] as num?)?.toInt(),
      sResponseText: json['sResponseText'] as String?,
    );

Map<String, dynamic> _$FileUploadStatusToJson(FileUploadStatus instance) =>
    <String, dynamic>{
      'jStatusCode': instance.jStatusCode,
      'sResponseText': instance.sResponseText,
    };
