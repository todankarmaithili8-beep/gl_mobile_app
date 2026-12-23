
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:gl_mobile_app/src/features/trip/model/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_rsp.dart';
import 'package:gl_mobile_app/src/features/trip/model/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_rsp.dart';
import 'package:gl_mobile_app/src/features/trip/model/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_req.dart';
import 'package:gl_mobile_app/src/features/authentication/model/authenticate/authenticate_req.dart';
import 'package:gl_mobile_app/src/features/authentication/model/authenticate/authenticate_rsp.dart';
import 'package:gl_mobile_app/src/features/authentication/model/login/login_req.dart';
import 'package:gl_mobile_app/src/features/authentication/model/login/login_rsp.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_skip_reason/add_supplier_skip_reason_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_skip_reason/add_supplier_skip_reason_rsp.dart';

import 'package:gl_mobile_app/src/features/trip/model/document_type/get_all_document_type_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/document_type/get_all_document_type_rsp.dart';

import 'package:gl_mobile_app/src/features/trip/model/file_upload/file_upload_rsp.dart';

import 'package:gl_mobile_app/src/features/trip/model/get_all_trip_plans_and_trips/get_all_trip_plans_and_trips_rsp.dart';

import 'package:gl_mobile_app/src/features/trip/model/get_library/get_library_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/get_library/get_library_rsp.dart';

import 'package:gl_mobile_app/src/features/trip/model/get_trip_supplier_details/get_trip_supplier_details_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/get_trip_supplier_details/get_trip_supplier_details_rsp.dart';

import 'package:gl_mobile_app/src/features/trip/model/supplier_document_mapping/add_or_update_supplier_document_mapping_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_document_mapping/add_or_update_supplier_document_mapping_rsp.dart';

import 'package:gl_mobile_app/src/features/trip/model/supplier_document_mapping_details/get_all_trip_supplier_document_mapping_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_document_mapping_details/get_all_trip_supplier_document_mapping_rsp.dart';

import 'package:gl_mobile_app/src/features/trip/model/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_rsp.dart';

part 'api_rest_client.g.dart';

@RestApi(baseUrl: 'https://glplkmilkrun.giplapp.in')
abstract class ApiRestClient {
  factory ApiRestClient(Dio dio, {String? baseUrl}) = _ApiRestClient;

  @POST('/gl/api/Auth/Authenticate')
  Future<AuthResponse> authenticate(
    @Body() AuthenticateReq req,
  );

  @POST('/gl/api/Auth/Login')
  Future<LoginRsp> login(
    @Header('sClientAppID') String clientAppID,
    @Header('sClientAppHash') String clientAppHash,
    @Header('sAuthToken') String authToken,
    @Body() LoginReq req,
  );

  @POST('/gl/api/Auth/GetLibrary')
  Future<GetLibraryRsp> getLibrary(
    @Body() GetLibraryReq req,
  );

  @POST('/gl/api/Trip/GetAllTripPlansAndTrips')
  @MultiPart()
  Future<GetAllTripPlansAndTripsRsp> getAllTripPlansAndTrips({
    @Part(name: 'fPagination') String? fPagination,
    @Part(name: 'sFilter') String? sFilter,
    @Part(name: 'jPageNumber') String? jPageNumber,
    @Part(name: 'jCount') String? jCount,
    @Part(name: 'sSorting') String? sSorting,
    @Part(name: 'fWithOutDispatched') String? fWithOutDispatched,
    @Part(name: 'suidSession') required String suidSession,
    @Part(name: 'sTag') String? sTag,
    @Part(name: 'sTimeZone') String? sTimeZone,
  });

  @MultiPart()
  @POST('/gl/api/FileUpload/Save')
  Future<FileUploadRsp> saveUploadedFile(
    @Part(name: 'formFiles') File formFile,
    @Part(name: 'bFileType') int bFileType,
    @Part(name: 'suidLineItem') String suidLineItem,
    @Part(name: 'suidProcessStep') String suidProcessStep,
    @Part(name: 'suidSession') String suidSession,
    @Part(name: 'sTag') String sTag,
    @Part(name: 'sTimeZone') String sTimeZone,
  );

  @POST('/gl/api/Trip/UpdateTripAndSupplierPickup')
  Future<UpdateTripAndSupplierPickupRsp> updateTripAndSupplierPickup(
    @Body() UpdateTripAndSupplierPickupReq req,
  );

  @POST('/gl/api/Trip/GetTripSupplierDetails')
  Future<GetTripSupplierDetailsRsp> getTripSupplierDetails(
    @Body() GetTripSupplierDetailsReq req,
  );

  // Add / Update Supplier Document Mapping
  @POST('/gl/api/Document/AddOrUpdateTripSupplierDocumentMapping')
  Future<AddOrUpdateSupplierDocumentMappingRsp>
      addOrUpdateSupplierDocumentMapping(
    @Body() AddOrUpdateSupplierDocumentMappingReq request,
  );

  // Get All Document Types
  @POST('/gl/api/Document/GetAllDocumentTypes')
  Future<GetAllDocumentTypesRsp> getAllDocumentTypes(
    @Body() GetAllDocumentTypesReq request,
  );

  // Get Supplier Document Mapping Details
  @POST('/gl/api/Document/GetAllTripSupplierDocumentMapping')
  Future<GetAllTripSupplierDocumentMappingRsp>
      getAllTripSupplierDocumentMapping(
    @Body() GetAllTripSupplierDocumentMappingReq request,
  );

//   pickupdropdelayed
// Get All Pickup Drop Delay Reasons
  @POST('/gl/api/reason/getallpickupdropdelayreasons')
  Future<GetAllPickupDropDelayReasonsRsp>
  getAllPickupDropDelayReasons(
      @Body() GetAllPickupDropDelayReasonsReq request,
      );
  // Add / Update Pickup Drop Delay Reason Mapping
  @POST('/gl/api/Reason/AddOrUpdatePickupDropDelayReasonMapping')
  Future<AddOrUpdatePickupDropDelayReasonMappingRes>
  addOrUpdatePickupDropDelayReasonMapping(
      @Body() AddOrUpdatePickupDropDelayReasonMappingReq request,
      );

  @POST('/gl/api/Trip/AddSupplierSkipReason')
  Future<AddSupplierSkipReasonRes> addSupplierSkipReason(
      @Body() AddSupplierSkipReasonReq request,
      );
}
