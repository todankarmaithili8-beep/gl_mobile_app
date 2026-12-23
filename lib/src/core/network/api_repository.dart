
import 'dart:io';
import 'package:gl_mobile_app/src/features/trip/model/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_req.dart';

import 'package:gl_mobile_app/src/features/trip/model/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_rsp.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_skip_reason/add_supplier_skip_reason_req.dart';

import 'package:gl_mobile_app/src/features/trip/model/supplier_skip_reason/add_supplier_skip_reason_rsp.dart';
import 'package:gl_mobile_app/src/core/network/api_rest_client.dart';
import 'package:gl_mobile_app/src/features/trip/model/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_rsp.dart';

import 'package:gl_mobile_app/src/features/authentication/model/authenticate/authenticate_req.dart';
import 'package:gl_mobile_app/src/features/authentication/model/authenticate/authenticate_rsp.dart';
import 'package:gl_mobile_app/src/features/authentication/model/login/login_req.dart';
import 'package:gl_mobile_app/src/features/authentication/model/login/login_rsp.dart';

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

class ApiRepository {
  final ApiRestClient _apiRestClient;

  ApiRepository(this._apiRestClient);

  Future<AuthResponse> authenticate(AuthenticateReq request) async {
    return await _apiRestClient.authenticate(request);
  }

  Future<LoginRsp?> login(
    LoginReq loginReq, {
    required String authToken,
    required String clientAppID,
    required String clientAppHash,
  }) async {
    return await _apiRestClient.login(
      clientAppID,
      clientAppHash,
      authToken,
      loginReq,
    );
  }

  Future<GetLibraryRsp> getLibrary(GetLibraryReq request) async {
    return await _apiRestClient.getLibrary(request);
  }

  Future<GetAllTripPlansAndTripsRsp> getAllTripPlansAndTrips({
    required String suidSession,
    String? fPagination,
    String? sFilter,
    String? jPageNumber,
    String? jCount,
    String? sSorting,
    String? fWithOutDispatched,
    String? sTag,
    String? sTimeZone,
  }) async {
    return await _apiRestClient.getAllTripPlansAndTrips(
      suidSession: suidSession,
      fPagination: fPagination,
      sFilter: sFilter,
      jPageNumber: jPageNumber,
      jCount: jCount,
      sSorting: sSorting,
      fWithOutDispatched: fWithOutDispatched,
      sTag: sTag,
      sTimeZone: sTimeZone,
    );
  }

  // File Upload
  Future<FileUploadRsp> saveUploadedFile({
    required File formFile,
    required int bFileType,
    required String suidLineItem,
    required String suidProcessStep,
    required String suidSession,
    required String sTag,
    required String sTimeZone,
  }) async {
    return await _apiRestClient.saveUploadedFile(
      formFile,
      bFileType,
      suidLineItem,
      suidProcessStep,
      suidSession,
      sTag,
      sTimeZone,
    );
  }

  // Supplier Document Mapping - Add / Update
  Future<AddOrUpdateSupplierDocumentMappingRsp>
      addOrUpdateSupplierDocumentMapping(
    AddOrUpdateSupplierDocumentMappingReq request,
  ) async {
    return await _apiRestClient.addOrUpdateSupplierDocumentMapping(
      request,
    );
  }

  // Supplier Document Mapping Details - Get All
  Future<GetAllTripSupplierDocumentMappingRsp>
      getAllTripSupplierDocumentMapping(
    GetAllTripSupplierDocumentMappingReq request,
  ) async {
    return await _apiRestClient.getAllTripSupplierDocumentMapping(
      request,
    );
  }

  Future<UpdateTripAndSupplierPickupRsp> updateTripAndSupplierPickup(
    UpdateTripAndSupplierPickupReq request,
  ) async {
    return await _apiRestClient.updateTripAndSupplierPickup(request);
  }

  Future<GetTripSupplierDetailsRsp> getTripSupplierDetails(
    GetTripSupplierDetailsReq request,
  ) async {
    return await _apiRestClient.getTripSupplierDetails(request);
  }

  Future<GetAllDocumentTypesRsp> getAllDocumentTypes(
    GetAllDocumentTypesReq request,
  ) async {
    return await _apiRestClient.getAllDocumentTypes(request);
  }

//   pickupdropdelayed
  Future<GetAllPickupDropDelayReasonsRsp>
  getAllPickupDropDelayReasons(
      GetAllPickupDropDelayReasonsReq request,
      ) async {
    return await _apiRestClient.getAllPickupDropDelayReasons(request);
  }
  // Pickup Drop Delay Reason Mapping - Add / Update
  Future<AddOrUpdatePickupDropDelayReasonMappingRes>
  addOrUpdatePickupDropDelayReasonMapping(
      AddOrUpdatePickupDropDelayReasonMappingReq request,
      ) async {
    return await _apiRestClient.addOrUpdatePickupDropDelayReasonMapping(
      request,
    );
  }
  Future<AddSupplierSkipReasonRes> addSupplierSkipReason(
      AddSupplierSkipReasonReq request,
      ) async {
    return await _apiRestClient.addSupplierSkipReason(request);
  }
}
