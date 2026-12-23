import 'package:gl_mobile_app/src/core/network/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gl_mobile_app/src/core/network/api_repository.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_document_mapping_details/get_all_trip_supplier_document_mapping_bloc.dart';
import 'package:gl_mobile_app/src/core/network/api_rest_client.dart';
import 'package:gl_mobile_app/src/core/network/api_repository.dart';
import 'package:gl_mobile_app/src/core/session/auth_gate.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_bloc.dart';
import 'package:gl_mobile_app/src/features/authentication/bloc/authentication/authenticate_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/file_upload/file_upload_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_document_mapping/supplier_document_mapping_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/document_type/document_type_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_skip_reason/add_supplier_skip_reason_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MilkRunApp());
}

class MilkRunApp extends StatelessWidget {
  const MilkRunApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(hours: 5),
        sendTimeout: const Duration(seconds: 30),
      ),
    );

    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseBody: true,
      ),
    );

    final apiClient = ApiRestClient(dio);
    final apiRepository = ApiRepository(apiClient);

    return RepositoryProvider<ApiRepository>.value(
      value: apiRepository,
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthenticateBloc>(
            create: (_) => AuthenticateBloc(apiRepository),
          ),

          BlocProvider<UpdateTripAndSupplierPickupBloc>(
            create: (_) => UpdateTripAndSupplierPickupBloc(apiRepository),
          ),

          BlocProvider<FileUploadBloc>(
            create: (_) => FileUploadBloc(apiRepository),
          ),
          BlocProvider<GetAllTripSupplierDocumentMappingBloc>(
            create: (context) => GetAllTripSupplierDocumentMappingBloc(
              context.read<ApiRepository>(),
            ),
          ),

          BlocProvider<SupplierDocumentMappingBloc>(
            create: (_) => SupplierDocumentMappingBloc(apiRepository),
          ),

          BlocProvider<DocumentTypeBloc>(
            create: (_) => DocumentTypeBloc(apiRepository),
          ),

          BlocProvider<GetAllPickupDropDelayReasonsBloc>(
            create: (context) => GetAllPickupDropDelayReasonsBloc(
              context.read<ApiRepository>(),
            ),
          ),
          BlocProvider<AddOrUpdatePickupDropDelayReasonMappingBloc>(
            create: (context) => AddOrUpdatePickupDropDelayReasonMappingBloc(
              apiRepository: context.read<ApiRepository>(),
            ),
          ),

          BlocProvider<AddSupplierSkipReasonBloc>(
            create: (context) => AddSupplierSkipReasonBloc(
              context.read<ApiRepository>(),
            ),
          ),

        ],
        child: MaterialApp(
          title : 'GLPL KBL MilkRun',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF10466B),
            ),
            scaffoldBackgroundColor: const Color(0xFFF4F7FA),
          ),
          home: const AuthGate(),
        ),
      ),
    );
  }
}
