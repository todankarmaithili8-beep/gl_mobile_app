// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_rest_client.dart';

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _ApiRestClient implements ApiRestClient {
  _ApiRestClient(this._dio, {this.baseUrl, this.errorLogger}) {
    baseUrl ??= 'https://glplkmilkrun.giplapp.in';
  }

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<AuthResponse> authenticate(AuthenticateReq req) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(req.toJson());
    final _options = _setStreamType<AuthResponse>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/gl/api/Auth/Authenticate',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late AuthResponse _value;
    try {
      _value = AuthResponse.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<LoginRsp> login(
    String clientAppID,
    String clientAppHash,
    String authToken,
    LoginReq req,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'sClientAppID': clientAppID,
      r'sClientAppHash': clientAppHash,
      r'sAuthToken': authToken,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    _data.addAll(req.toJson());
    final _options = _setStreamType<LoginRsp>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/gl/api/Auth/Login',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late LoginRsp _value;
    try {
      _value = LoginRsp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<GetLibraryRsp> getLibrary(GetLibraryReq req) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(req.toJson());
    final _options = _setStreamType<GetLibraryRsp>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/gl/api/Auth/GetLibrary',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late GetLibraryRsp _value;
    try {
      _value = GetLibraryRsp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<GetAllTripPlansAndTripsRsp> getAllTripPlansAndTrips({
    String? fPagination,
    String? sFilter,
    String? jPageNumber,
    String? jCount,
    String? sSorting,
    String? fWithOutDispatched,
    required String suidSession,
    String? sTag,
    String? sTimeZone,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = FormData();
    if (fPagination != null) {
      _data.fields.add(MapEntry('fPagination', fPagination));
    }
    if (sFilter != null) {
      _data.fields.add(MapEntry('sFilter', sFilter));
    }
    if (jPageNumber != null) {
      _data.fields.add(MapEntry('jPageNumber', jPageNumber));
    }
    if (jCount != null) {
      _data.fields.add(MapEntry('jCount', jCount));
    }
    if (sSorting != null) {
      _data.fields.add(MapEntry('sSorting', sSorting));
    }
    if (fWithOutDispatched != null) {
      _data.fields.add(MapEntry('fWithOutDispatched', fWithOutDispatched));
    }
    _data.fields.add(MapEntry('suidSession', suidSession));
    if (sTag != null) {
      _data.fields.add(MapEntry('sTag', sTag));
    }
    if (sTimeZone != null) {
      _data.fields.add(MapEntry('sTimeZone', sTimeZone));
    }
    final _options = _setStreamType<GetAllTripPlansAndTripsRsp>(
      Options(
            method: 'POST',
            headers: _headers,
            extra: _extra,
            contentType: 'multipart/form-data',
          )
          .compose(
            _dio.options,
            '/gl/api/Trip/GetAllTripPlansAndTrips',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late GetAllTripPlansAndTripsRsp _value;
    try {
      _value = GetAllTripPlansAndTripsRsp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<FileUploadRsp> saveUploadedFile(
    File formFile,
    int bFileType,
    String suidLineItem,
    String suidProcessStep,
    String suidSession,
    String sTag,
    String sTimeZone,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.files.add(
      MapEntry(
        'formFiles',
        MultipartFile.fromFileSync(
          formFile.path,
          filename: formFile.path.split(Platform.pathSeparator).last,
        ),
      ),
    );
    _data.fields.add(MapEntry('bFileType', bFileType.toString()));
    _data.fields.add(MapEntry('suidLineItem', suidLineItem));
    _data.fields.add(MapEntry('suidProcessStep', suidProcessStep));
    _data.fields.add(MapEntry('suidSession', suidSession));
    _data.fields.add(MapEntry('sTag', sTag));
    _data.fields.add(MapEntry('sTimeZone', sTimeZone));
    final _options = _setStreamType<FileUploadRsp>(
      Options(
            method: 'POST',
            headers: _headers,
            extra: _extra,
            contentType: 'multipart/form-data',
          )
          .compose(
            _dio.options,
            '/gl/api/FileUpload/Save',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late FileUploadRsp _value;
    try {
      _value = FileUploadRsp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<UpdateTripAndSupplierPickupRsp> updateTripAndSupplierPickup(
    UpdateTripAndSupplierPickupReq req,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(req.toJson());
    final _options = _setStreamType<UpdateTripAndSupplierPickupRsp>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/gl/api/Trip/UpdateTripAndSupplierPickup',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late UpdateTripAndSupplierPickupRsp _value;
    try {
      _value = UpdateTripAndSupplierPickupRsp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<GetTripSupplierDetailsRsp> getTripSupplierDetails(
    GetTripSupplierDetailsReq req,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(req.toJson());
    final _options = _setStreamType<GetTripSupplierDetailsRsp>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/gl/api/Trip/GetTripSupplierDetails',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late GetTripSupplierDetailsRsp _value;
    try {
      _value = GetTripSupplierDetailsRsp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<AddOrUpdateSupplierDocumentMappingRsp>
  addOrUpdateSupplierDocumentMapping(
    AddOrUpdateSupplierDocumentMappingReq request,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(request.toJson());
    final _options = _setStreamType<AddOrUpdateSupplierDocumentMappingRsp>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/gl/api/Document/AddOrUpdateTripSupplierDocumentMapping',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late AddOrUpdateSupplierDocumentMappingRsp _value;
    try {
      _value = AddOrUpdateSupplierDocumentMappingRsp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<GetAllDocumentTypesRsp> getAllDocumentTypes(
    GetAllDocumentTypesReq request,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(request.toJson());
    final _options = _setStreamType<GetAllDocumentTypesRsp>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/gl/api/Document/GetAllDocumentTypes',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late GetAllDocumentTypesRsp _value;
    try {
      _value = GetAllDocumentTypesRsp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<GetAllTripSupplierDocumentMappingRsp>
  getAllTripSupplierDocumentMapping(
    GetAllTripSupplierDocumentMappingReq request,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(request.toJson());
    final _options = _setStreamType<GetAllTripSupplierDocumentMappingRsp>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/gl/api/Document/GetAllTripSupplierDocumentMapping',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late GetAllTripSupplierDocumentMappingRsp _value;
    try {
      _value = GetAllTripSupplierDocumentMappingRsp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<GetAllPickupDropDelayReasonsRsp> getAllPickupDropDelayReasons(
    GetAllPickupDropDelayReasonsReq request,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(request.toJson());
    final _options = _setStreamType<GetAllPickupDropDelayReasonsRsp>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/gl/api/reason/getallpickupdropdelayreasons',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late GetAllPickupDropDelayReasonsRsp _value;
    try {
      _value = GetAllPickupDropDelayReasonsRsp.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<AddOrUpdatePickupDropDelayReasonMappingRes>
  addOrUpdatePickupDropDelayReasonMapping(
    AddOrUpdatePickupDropDelayReasonMappingReq request,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(request.toJson());
    final _options = _setStreamType<AddOrUpdatePickupDropDelayReasonMappingRes>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/gl/api/Reason/AddOrUpdatePickupDropDelayReasonMapping',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late AddOrUpdatePickupDropDelayReasonMappingRes _value;
    try {
      _value = AddOrUpdatePickupDropDelayReasonMappingRes.fromJson(
        _result.data!,
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<AddSupplierSkipReasonRes> addSupplierSkipReason(
    AddSupplierSkipReasonReq request,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(request.toJson());
    final _options = _setStreamType<AddSupplierSkipReasonRes>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/gl/api/Trip/AddSupplierSkipReason',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late AddSupplierSkipReasonRes _value;
    try {
      _value = AddSupplierSkipReasonRes.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(String dioBaseUrl, String? baseUrl) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}

// dart format on
