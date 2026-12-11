
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart' as file_picker;
import 'package:gl_mobile_app/src/features/trip/ui/view_supplier_details_screen.dart';
import 'package:gl_mobile_app/src/core/session/session_manager.dart';

import 'package:gl_mobile_app/src/features/trip/model/document_type/get_all_document_type_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/get_trip_supplier_details/get_trip_supplier_details_rsp.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_document_mapping/add_or_update_supplier_document_mapping_req.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/get_trip_supplier_details/get_trip_supplier_details_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/get_trip_supplier_details/get_trip_supplier_details_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/get_trip_supplier_details/get_trip_supplier_details_state.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_state.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/document_type/document_type_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/document_type/document_type_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/document_type/document_type_state.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/file_upload/file_upload_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/file_upload/file_upload_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/file_upload/file_upload_state.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/supplier_document_mapping/supplier_document_mapping_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_document_mapping/supplier_document_mapping_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_document_mapping/supplier_document_mapping_state.dart';

enum TripAction {
  start(1),
  end(2),
  pickupStart(4),
  pickupEnd(8);

  const TripAction(this.value);

  final int value;
}

class TripDetailsScreen extends StatefulWidget {
  final String tripId;
  final String tripNo;
  final String status;
  final String location;
  final String startTime;
  final DateTime? dtExpectedEndTime;
  final String vehicleNo;
  final Map<String, dynamic> tripActionEnums;
  final bool isTripStarted;

  final Function({
    required String supplierDetailsId,
    required int action,
  }) onSupplierAction;

  const TripDetailsScreen({
    super.key,
    required this.tripId,
    required this.tripNo,
    required this.status,
    required this.location,
    required this.startTime,
    this.dtExpectedEndTime,
    required this.vehicleNo,
    required this.tripActionEnums,
    required this.isTripStarted,
    required this.onSupplierAction,
  });

  static const Color primaryBlue = Color(0xFF10466B);
  static const Color pageBackground = Color(0xFFF4F7FA);
  static const Color cardGreen = Color(0xFF6F9F7A);

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
  final Set<String> _loadingActions = {};

  bool _isSupplierActionPending = false;

  String _actionKey(String supplierDetailsId, int action) {
    return '${supplierDetailsId}_$action';
  }

  bool _isActionLoading(String supplierDetailsId, int action) {
    return _loadingActions.contains(
      _actionKey(supplierDetailsId, action),
    );
  }

  void _startSupplierAction({
    required String supplierDetailsId,
    required int action,
  }) {
    if (!mounted) return;

    final key = _actionKey(supplierDetailsId, action);

    if (_loadingActions.contains(key)) return;

    setState(() {
      _loadingActions.add(key);
      _isSupplierActionPending = true;
    });

    try {
      widget.onSupplierAction(
        supplierDetailsId: supplierDetailsId,
        action: action,
      );
    } catch (e) {
      _clearActionLoaders();
    }
  }

  void _clearActionLoaders() {
    if (!mounted) return;

    setState(() {
      _loadingActions.clear();
      _isSupplierActionPending = false;
    });
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _retrySupplierDetails();
    });
  }

  void _retrySupplierDetails() {
    if (!mounted) return;

    context.read<GetTripSupplierDetailsBloc>().add(
      FetchTripSupplierDetails(suidTrip: widget.tripId),
    );
  }

  int? _getEnumValue(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TripDetailsScreen.pageBackground,
      appBar: AppBar(
        backgroundColor: TripDetailsScreen.primaryBlue,
        foregroundColor: Colors.white,
        title: const Text(
          'Trip Details',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _retrySupplierDetails,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Pickup Status',
          ),
        ],
      ),
      body: BlocListener<
          UpdateTripAndSupplierPickupBloc,
          UpdateTripAndSupplierPickupState>(
        listener: (context, state) {
          if (state is UpdateTripAndSupplierPickupSuccess) {
            if (!_isSupplierActionPending) return;

            _clearActionLoaders();

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.response.status?.sResponseText ??
                      'Trip updated successfully',
                ),
                backgroundColor: Colors.green,
              ),
            );

            _retrySupplierDetails();
          }

          if (state is UpdateTripAndSupplierPickupFailure) {
            if (!_isSupplierActionPending) return;

            _clearActionLoaders();

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTripNumberCard(),
              const SizedBox(height: 22),

              const Text(
                'Trip Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: TripDetailsScreen.primaryBlue,
                ),
              ),

              const SizedBox(height: 12),

              _buildDetailCard(
                icon: Icons.location_on_outlined,
                title: 'Location',
                value: widget.location,
              ),

              _buildDetailCard(
                icon: Icons.access_time,
                title: 'Start Time',
                value: widget.startTime,
              ),

              _buildDetailCard(
                icon: Icons.timer_outlined,
                title: 'Estimated Time',
                value: _formatExpectedEndTime(
                  widget.dtExpectedEndTime,
                ),
              ),

              _buildDetailCard(
                icon: Icons.local_shipping_outlined,
                title: 'Vehicle Number',
                value: widget.vehicleNo,
              ),

              const SizedBox(height: 12),

              const Text(
                'Supplier Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: TripDetailsScreen.primaryBlue,
                ),
              ),

              const SizedBox(height: 12),

              BlocBuilder<
                  GetTripSupplierDetailsBloc,
                  GetTripSupplierDetailsState>(
                builder: (context, state) {
                  if (state is GetTripSupplierDetailsLoading) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(25),
                        child: CircularProgressIndicator(
                          color: TripDetailsScreen.primaryBlue,
                        ),
                      ),
                    );
                  }

                  if (state is GetTripSupplierDetailsSuccess) {
                    final suppliers = state.supplierDetails;

                    if (suppliers.isEmpty) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Text(
                            'No supplier details available',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      );
                    }

                    return Column(
                      children: List.generate(
                        suppliers.length,
                        (index) => _buildSupplierCard(
                          suppliers[index],
                          index + 1,
                        ),
                      ),
                    );
                  }

                  if (state is GetTripSupplierDetailsFailure) {
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.red.shade200,
                        ),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.error_outline,
                            color: Colors.red,
                            size: 35,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Unable to load supplier details',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            state.message,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: _retrySupplierDetails,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  return const Center(
                    child: Text('Supplier details not loaded'),
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTripNumberCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: TripDetailsScreen.cardGreen,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TRIP NUMBER',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.tripNo,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: TripDetailsScreen.primaryBlue,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE5F0F8),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              widget.status,
              style: const TextStyle(
                color: TripDetailsScreen.primaryBlue,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupplierCard(
    TripSupplierDetailModel supplier,
    int index,
  ) {
    final isPickup = supplier.bPickup == true;

    final supplierDetailsId =
        supplier.suidTripSupplierDetails?.trim() ?? '';

    final startAction = _getEnumValue(
      widget.tripActionEnums['BIT_PICKUPSTART'],
    );

    final endAction = _getEnumValue(
      widget.tripActionEnums['BIT_PICKUPEND'],
    );

    final actionLabel = isPickup ? 'Pickup' : 'Drop';

    final hasStarted =
        supplier.dtArrivalStart != null &&
        supplier.dtPickupStart != null;

    final hasEnded =
        supplier.dtDeparture != null &&
        supplier.dtPickupEnd != null;

    final canStart =
        widget.isTripStarted &&
        !hasStarted &&
        !hasEnded &&
        supplierDetailsId.isNotEmpty &&
        startAction != null;

    final canEnd =
        widget.isTripStarted &&
        hasStarted &&
        !hasEnded &&
        supplierDetailsId.isNotEmpty &&
        endAction != null;

    final isStartLoading = startAction != null &&
        _isActionLoading(supplierDetailsId, startAction);

    final isEndLoading = endAction != null &&
        _isActionLoading(supplierDetailsId, endAction);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFDFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: TripDetailsScreen.cardGreen,
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '$index',
                style: const TextStyle(
                  fontSize: 18,
                  color: TripDetailsScreen.primaryBlue,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      (supplier.sSupplierName?.isNotEmpty ?? false)
                          ? supplier.sSupplierName!
                          : '--',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: TripDetailsScreen.primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      (supplier.sAddress?.isNotEmpty ?? false)
                          ? supplier.sAddress!
                          : '--',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF2F7),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Start Time',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black54,
                      ),
                    ),
                    Text(
                      supplier.sPickupStartTime ?? '--',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: TripDetailsScreen.primaryBlue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(height: 1),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'End Time',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black54,
                      ),
                    ),
                    Text(
                      supplier.sPickupEnd ?? '--',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: TripDetailsScreen.primaryBlue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: canStart && !isStartLoading
                      ? () => _startSupplierAction(
                            supplierDetailsId: supplierDetailsId,
                            action: startAction!,
                          )
                      : null,
                  icon: isStartLoading
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.play_arrow),
                  label: Text(
                    isStartLoading
                        ? 'Please wait...'
                        : hasStarted
                            ? '$actionLabel Started'
                            : '$actionLabel Start',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: TripDetailsScreen.primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: ElevatedButton.icon(
                  onPressed: canEnd && !isEndLoading
                      ? () => _startSupplierAction(
                            supplierDetailsId: supplierDetailsId,
                            action: endAction!,
                          )
                      : null,
                  icon: isEndLoading
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.stop),
                  label: Text(
                    isEndLoading
                        ? 'Please wait...'
                        : hasEnded
                            ? '$actionLabel Completed'
                            : '$actionLabel End',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: TripDetailsScreen.cardGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: supplierDetailsId.isNotEmpty
                  ? () => _showUploadDocumentsDialog(
                        supplierDetailsId,
                      )
                  : null,
              icon: const Icon(Icons.upload_file),
              label: const Text('Upload Documents'),
              style: OutlinedButton.styleFrom(
                foregroundColor: TripDetailsScreen.primaryBlue,
                side: const BorderSide(
                  color: TripDetailsScreen.primaryBlue,
                ),
                padding: const EdgeInsets.symmetric(vertical: 13),
              ),
            ),
          ),
          const SizedBox(height: 10),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: supplierDetailsId.isNotEmpty
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ViewSupplierDetailsScreen(
                            supplierDetailsId: supplierDetailsId,
                            supplierName: supplier.sSupplierName ?? '',
                          ),
                        ),
                      );
                    }
                  : null,
              icon: const Icon(Icons.visibility_outlined),
              label: const Text('View Documents'),
              style: OutlinedButton.styleFrom(
                foregroundColor: TripDetailsScreen.primaryBlue,
                side: const BorderSide(
                  color: TripDetailsScreen.primaryBlue,
                ),
                padding: const EdgeInsets.symmetric(vertical: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showUploadDocumentsDialog(
    String supplierDetailsId,
  ) async {
    final sessionId = await SessionManager.getSession();

    if (!mounted) return;

    if (sessionId == null || sessionId.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Session not found. Please login again.'),
        ),
      );
      return;
    }

    context.read<DocumentTypeBloc>().add(
      FetchDocumentTypes(
        request: GetAllDocumentTypesReq(
          suidSession: sessionId,
          sTag: '',
          sTimeZone: 'Asia/Kolkata',
          fPagination: false,
          sFilter: '',
          jPageNumber: 0,
          jCount: 0,
          sSorting: '',
          fWithoutDispatched: true,
        ),
      ),
    );

    String? selectedDocumentTypeId;

    final List<File> selectedFiles = [];
    final List<String> selectedFileNames = [];
    final List<String> uploadedFilePaths = [];

    int currentUploadIndex = 0;
    int completedUploadCount = 0;

    bool isUploadSequenceStarted = false;
    bool isMappingRequestSent = false;

    final ImagePicker imagePicker = ImagePicker();

    void uploadNextFile(BuildContext blocContext) {
      if (currentUploadIndex >= selectedFiles.length) {
        if (completedUploadCount != selectedFiles.length ||
            uploadedFilePaths.isEmpty) {
          isUploadSequenceStarted = false;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Some files were not uploaded successfully.',
              ),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }

        if (isMappingRequestSent) return;

        isMappingRequestSent = true;

        blocContext.read<SupplierDocumentMappingBloc>().add(
          AddOrUpdateSupplierDocumentMappingEvent(
            request: AddOrUpdateSupplierDocumentMappingReq(
              sTag: '',
              sTimeZone: 'Asia/Kolkata',
              suidSession: sessionId,
              suidTripSupplierDetails: supplierDetailsId,
              liDocuments: uploadedFilePaths.map((path) {
                return SupplierDocument(
                  suidDocumentType: selectedDocumentTypeId!,
                  sFilePath: path,
                  suidTripSupplierDocumentMap: '',
                  fDelete: false,
                );
              }).toList(),
            ),
          ),
        );

        return;
      }

      blocContext.read<FileUploadBloc>().add(
        SaveUploadedFileEvent(
          formFile: selectedFiles[currentUploadIndex],
          bFileType: 0,
          suidLineItem: '',
          suidProcessStep: '',
          suidSession: sessionId,
          sTag: 'TripSupplierDocument',
          sTimeZone: 'Asia/Kolkata',
        ),
      );
    }

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return MultiBlocListener(
          listeners: [
            BlocListener<FileUploadBloc, FileUploadState>(
              listener: (listenerContext, state) {
                if (!isUploadSequenceStarted) return;

                if (state is FileUploadSuccess) {
                  final filePaths = state.response.filePathList;

                  if (filePaths == null || filePaths.isEmpty) {
                    isUploadSequenceStarted = false;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'File uploaded, but file path was not returned.',
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  final validPaths = filePaths
                      .where((path) => path.isNotEmpty)
                      .toList();

                  if (validPaths.isEmpty) {
                    isUploadSequenceStarted = false;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Invalid uploaded file path.'),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  uploadedFilePaths.addAll(validPaths);
                  completedUploadCount++;
                  currentUploadIndex++;

                  uploadNextFile(listenerContext);
                }

                if (state is FileUploadFailure) {
                  isUploadSequenceStarted = false;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'File upload failed: ${state.message}',
                      ),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
            ),

            BlocListener<
                SupplierDocumentMappingBloc,
                SupplierDocumentMappingState>(
              listener: (listenerContext, state) {
                if (!isMappingRequestSent) return;

                if (state is SupplierDocumentMappingSuccess) {
                  isMappingRequestSent = false;
                  isUploadSequenceStarted = false;

                  Navigator.pop(dialogContext);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        state.response.status?.sResponseText ??
                            'Documents uploaded successfully.',
                      ),
                      backgroundColor: Colors.green,
                    ),
                  );
                }

                if (state is SupplierDocumentMappingFailure) {
                  isMappingRequestSent = false;
                  isUploadSequenceStarted = false;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Document mapping failed: ${state.message}',
                      ),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
            ),
          ],
          child: StatefulBuilder(
            builder: (dialogStateContext, setDialogState) {
              return BlocBuilder<FileUploadBloc, FileUploadState>(
                builder: (context, uploadState) {
                  return BlocBuilder<
                      SupplierDocumentMappingBloc,
                      SupplierDocumentMappingState>(
                    builder: (context, mappingState) {
                      final isBusy =
                          uploadState is FileUploadLoading ||
                          mappingState is SupplierDocumentMappingLoading ||
                          isUploadSequenceStarted;

                      return AlertDialog(
                        title: const Text('Upload Documents'),
                        content: SizedBox(
                          width: double.maxFinite,
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Document Type',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                BlocBuilder<
                                    DocumentTypeBloc,
                                    DocumentTypeState>(
                                  builder: (context, state) {
                                    if (state is DocumentTypeLoading) {
                                      return const Center(
                                        child: CircularProgressIndicator(),
                                      );
                                    }

                                    if (state is DocumentTypeFailure) {
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            state.message,
                                            style: const TextStyle(
                                              color: Colors.red,
                                            ),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              context
                                                  .read<DocumentTypeBloc>()
                                                  .add(
                                                FetchDocumentTypes(
                                                  request:
                                                      GetAllDocumentTypesReq(
                                                    suidSession: sessionId,
                                                    sTag: '',
                                                    sTimeZone: 'Asia/Kolkata',
                                                    fPagination: false,
                                                    sFilter: '',
                                                    jPageNumber: 0,
                                                    jCount: 0,
                                                    sSorting: '',
                                                    fWithoutDispatched: true,
                                                  ),
                                                ),
                                              );
                                            },
                                            child: const Text('Retry'),
                                          ),
                                        ],
                                      );
                                    }

                                    if (state is DocumentTypeSuccess) {
                                      final documentTypes =
                                          state.response.data ?? [];

                                      if (documentTypes.isEmpty) {
                                        return const Text(
                                          'No document types available.',
                                        );
                                      }

                                      return DropdownButtonFormField<String>(
                                        value: documentTypes.any(
                                          (item) =>
                                              item.suidDocumentType ==
                                              selectedDocumentTypeId,
                                        )
                                            ? selectedDocumentTypeId
                                            : null,
                                        isExpanded: true,
                                        decoration: const InputDecoration(
                                          border: OutlineInputBorder(),
                                          hintText: 'Select Document Type',
                                          contentPadding:
                                              EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 10,
                                          ),
                                        ),
                                        items: documentTypes
                                            .where(
                                              (item) =>
                                                  item.suidDocumentType !=
                                                      null &&
                                                  item.suidDocumentType!
                                                      .isNotEmpty,
                                            )
                                            .map(
                                              (item) =>
                                                  DropdownMenuItem<String>(
                                                value: item.suidDocumentType,
                                                child: Text(
                                                  item.sDocumentType ?? '',
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            )
                                            .toList(),
                                        onChanged: isBusy
                                            ? null
                                            : (value) {
                                                setDialogState(() {
                                                  selectedDocumentTypeId =
                                                      value;
                                                });
                                              },
                                      );
                                    }

                                    return const Text(
                                      'Loading document types...',
                                    );
                                  },
                                ),

                                const SizedBox(height: 20),

                                const Text(
                                  'Select Files',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                // BROWSE MULTIPLE FILES
                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton.icon(
                                    onPressed: isBusy
                                        ? null
                                        : () async {
                                            final result =
                                                await file_picker.FilePicker
                                                    .pickFiles(
                                              type: file_picker.FileType.custom,
                                              allowedExtensions: [
                                                'pdf',
                                                'jpg',
                                                'jpeg',
                                                'png',
                                              ],
                                            );

                                            if (!mounted) return;

                                            if (result.isNotEmpty) {
                                              setDialogState(() {
                                                for (final pickedFile
                                                    in result) {
                                                  if (pickedFile.path == null) {
                                                    continue;
                                                  }

                                                  final alreadyAdded =
                                                      selectedFiles.any(
                                                    (file) =>
                                                        file.path ==
                                                        pickedFile.path,
                                                  );

                                                  if (!alreadyAdded) {
                                                    selectedFiles.add(
                                                      File(pickedFile.path!),
                                                    );
                                                    selectedFileNames.add(
                                                      pickedFile.name,
                                                    );
                                                  }
                                                }
                                              });
                                            }
                                          },
                                    icon: const Icon(Icons.folder_open),
                                    label: const Text('Browse Files'),
                                  ),
                                ),

                                const SizedBox(height: 10),



                                // CAMERA AND GALLERY
                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton.icon(
                                    onPressed: isBusy
                                        ? null
                                        : () async {
                                            final source =
                                                await showModalBottomSheet<
                                                    ImageSource>(
                                              context: dialogContext,
                                              builder: (bottomSheetContext) {
                                                return SafeArea(
                                                  child: Wrap(
                                                    children: [
                                                      ListTile(
                                                        leading: const Icon(
                                                          Icons.camera_alt,
                                                        ),
                                                        title: const Text(
                                                          'Open Camera',
                                                        ),
                                                        onTap: () {
                                                          Navigator.pop(
                                                            bottomSheetContext,
                                                            ImageSource.camera,
                                                          );
                                                        },
                                                      ),
                                                      ListTile(
                                                        leading: const Icon(
                                                          Icons.photo_library,
                                                        ),
                                                        title: const Text(
                                                          'Photos',
                                                        ),
                                                        onTap: () {
                                                          Navigator.pop(
                                                            bottomSheetContext,
                                                            ImageSource.gallery,
                                                          );
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            );

                                            if (source == null || !mounted) {
                                              return;
                                            }

                                            if (source == ImageSource.gallery) {
                                              final images = await imagePicker
                                                  .pickMultiImage();

                                              if (!mounted) return;

                                              if (images.isNotEmpty) {
                                                setDialogState(() {
                                                  for (final image in images) {
                                                    final alreadyAdded =
                                                        selectedFiles.any(
                                                      (file) =>
                                                          file.path ==
                                                          image.path,
                                                    );

                                                    if (!alreadyAdded) {
                                                      selectedFiles.add(
                                                        File(image.path),
                                                      );
                                                      selectedFileNames.add(
                                                        image.name,
                                                      );
                                                    }
                                                  }
                                                });
                                              }
                                            } else {
                                              final image =
                                                  await imagePicker.pickImage(
                                                source: ImageSource.camera,
                                              );

                                              if (!mounted) return;

                                              if (image != null) {
                                                setDialogState(() {
                                                  final alreadyAdded =
                                                      selectedFiles.any(
                                                    (file) =>
                                                        file.path == image.path,
                                                  );

                                                  if (!alreadyAdded) {
                                                    selectedFiles.add(
                                                      File(image.path),
                                                    );
                                                    selectedFileNames.add(
                                                      image.name,
                                                    );
                                                  }
                                                });
                                              }
                                            }
                                          },
                                    icon: const Icon(
                                      Icons.photo_library_outlined,
                                    ),
                                    label: const Text(
                                      'Open Camera / Gallery',
                                    ),
                                  ),
                                ),

                                // SELECTED FILES
                                if (selectedFiles.isNotEmpty) ...[
                                  const SizedBox(height: 16),

                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Selected Documents',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        '${selectedFiles.length} files',
                                        style: const TextStyle(
                                          color:
                                              TripDetailsScreen.primaryBlue,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 8),

                                  ...List.generate(
                                    selectedFiles.length,
                                    (index) {
                                      return Container(
                                        margin: const EdgeInsets.only(
                                          bottom: 8,
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFEAF2F7),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.insert_drive_file,
                                              color: TripDetailsScreen
                                                  .primaryBlue,
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                selectedFileNames[index],
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            IconButton(
                                              onPressed: isBusy
                                                  ? null
                                                  : () {
                                                      setDialogState(() {
                                                        selectedFiles
                                                            .removeAt(index);
                                                        selectedFileNames
                                                            .removeAt(index);
                                                      });
                                                    },
                                              icon: const Icon(
                                                Icons.close,
                                                color: Colors.red,
                                                size: 20,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ],

                                // UPLOAD PROGRESS
                                if (isBusy) ...[
                                  const SizedBox(height: 16),
                                  Center(
                                    child: Column(
                                      children: [
                                        const CircularProgressIndicator(),
                                        const SizedBox(height: 8),
                                        Text(
                                          isMappingRequestSent
                                              ? 'Saving document details...'
                                              : 'Uploading document '
                                                  '${currentUploadIndex + 1} of '
                                                  '${selectedFiles.length}...',
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        actions: [
                          ElevatedButton.icon(
                            onPressed: selectedFiles.isEmpty ||
                                    selectedDocumentTypeId == null ||
                                    isBusy
                                ? null
                                : () {
                                    uploadedFilePaths.clear();
                                    currentUploadIndex = 0;
                                    completedUploadCount = 0;
                                    isMappingRequestSent = false;
                                    isUploadSequenceStarted = true;

                                    setDialogState(() {});

                                    uploadNextFile(dialogStateContext);
                                  },
                            icon: const Icon(Icons.cloud_upload),
                            label: Text(
                              'Upload ${selectedFiles.length} Documents',
                            ),
                          ),

                          TextButton(
                            onPressed: isBusy
                                ? null
                                : () {
                                    Navigator.pop(dialogContext);
                                  },
                            child: const Text('Close'),
                          ),
                        ],
                      );
                    },
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  String _formatExpectedEndTime(DateTime? value) {
    if (value == null) return '';

    final dateTime = value.toLocal();
    final hour = dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = dateTime.hour >= 12 ? 'PM' : 'AM';
    final day = dateTime.day.toString().padLeft(2, '0');
    final month = dateTime.month.toString().padLeft(2, '0');

    return '$day-$month-${dateTime.year} '
        '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFDFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: TripDetailsScreen.cardGreen,
          width: 1.2,
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFE5F0F8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: TripDetailsScreen.primaryBlue,
              size: 27,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value.isNotEmpty ? value : '--',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: TripDetailsScreen.primaryBlue,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
