import 'dart:io';
import 'package:gl_mobile_app/src/core/network/api_constants.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_skip_reason/add_supplier_skip_reason_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_skip_reason/add_supplier_skip_reason_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_skip_reason/add_supplier_skip_reason_state.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_skip_reason/add_supplier_skip_reason_req.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_state.dart';
import 'package:gl_mobile_app/src/features/trip/model/add_update_pickup_drop_delay_reason/add_update_pickup_drop_delay_reason_mapping_req.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart' as file_picker;
import 'package:gl_mobile_app/src/features/trip/bloc/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_state.dart';

import 'package:gl_mobile_app/src/features/trip/model/pickup_drop_delay_reasons/get_all_pickup_drop_delay_reasons_req.dart';
import 'package:gl_mobile_app/src/features/trip/ui/skip_supplier_screen.dart';

import 'package:gl_mobile_app/src/core/session/session_manager.dart';
import 'package:gl_mobile_app/src/features/trip/ui/view_supplier_details_screen.dart';

import 'package:gl_mobile_app/src/features/trip/model/document_type/get_all_document_type_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/get_trip_supplier_details/get_trip_supplier_details_rsp.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_document_mapping/add_or_update_supplier_document_mapping_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_req.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/get_trip_supplier_details/get_trip_supplier_details_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/get_trip_supplier_details/get_trip_supplier_details_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/get_trip_supplier_details/get_trip_supplier_details_state.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_event.dart';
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
  final bool isTripEnded;
  final DateTime? dtActualStart;
  final DateTime? dtActualEnd;

  final Function({required int action}) onTripAction;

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
    required this.isTripEnded,
    this.dtActualStart,
    this.dtActualEnd,
    required this.onSupplierAction,
    required this.onTripAction,
  });

  static const Color primaryBlue = Color(0xFF10466B);
  static const Color pageBackground = Color(0xFFF4F7FA);
  static const Color cardGreen = Color(0xFF6F9F7A);

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
  late bool _localIsTripStarted;
  late bool _localIsTripEnded;

  DateTime? _localDtActualStart;
  DateTime? _localDtActualEnd;

  int? _pendingAction;

  bool _isLastActionPickup = true;
  bool _isRefreshing = false;

// Local skip state. API integration can be added later.
  final Set<String> _skippedSupplierIds = {};
  String? _pendingSkipSupplierId;

// Delay reasons are stored separately for each supplier card.
  final Map<String, Set<String>> _selectedDelayReasonIdsByCard = {};
  final Map<String, Map<String, String>> _selectedDelayReasonNamesByCard = {};

  @override
  void initState() {
    super.initState();

    _localIsTripStarted = widget.isTripStarted;
    _localIsTripEnded = widget.isTripEnded;

    _localDtActualStart = widget.dtActualStart ??
        (widget.isTripStarted ? DateTime.now() : null);

    _localDtActualEnd = widget.dtActualEnd ??
        (widget.isTripEnded ? DateTime.now() : null);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _retrySupplierDetails();
    });
  }

  @override
  void didUpdateWidget(covariant TripDetailsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.isTripStarted != widget.isTripStarted) {
      _localIsTripStarted = widget.isTripStarted;
    }

    if (oldWidget.isTripEnded != widget.isTripEnded) {
      _localIsTripEnded = widget.isTripEnded;
    }

    if (oldWidget.dtActualStart != widget.dtActualStart) {
      _localDtActualStart = widget.dtActualStart;
    }

    if (oldWidget.dtActualEnd != widget.dtActualEnd) {
      _localDtActualEnd = widget.dtActualEnd;
    }
  }

  Future<void> _handleSkipSupplier(
      TripSupplierDetailModel supplier,
      ) async {
    final supplierDetailsId =
        supplier.suidTripSupplierDetails?.trim() ?? '';

    if (supplierDetailsId.isEmpty) return;

    if (_skippedSupplierIds.contains(supplierDetailsId)) {
      return;
    }

    final reason = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => SkipSupplierScreen(
          supplierName: supplier.sSupplierName ?? '',
        ),
      ),
    );

    if (!mounted || reason == null || reason.trim().isEmpty) {
      return;
    }

    final sessionId = await SessionManager.getSession();

    if (!mounted) return;

    if (sessionId == null || sessionId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Session not found. Please login again.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    _pendingSkipSupplierId = supplierDetailsId;

    final request = AddSupplierSkipReasonReq(
      sTag: 'TripActivity',
      sTimeZone: 'Asia/Kolkata',
      suidSession: sessionId,
      suidTripSupplierDetails: supplierDetailsId,
      sSkipReason: reason.trim(),
    );

    context.read<AddSupplierSkipReasonBloc>().add(
      AddSupplierSkipReasonRequested(request),
    );
  }

  Future<void>

  _handleTripAction(int action) async {

    if (!mounted) return;

    if (_localIsTripEnded || _localDtActualEnd != null) {
      return;
    }

    _pendingAction = action;

    try {
      final sessionId = await SessionManager.getSession();


      if (!mounted) return;

      if (sessionId == null || sessionId.isEmpty) {
        _pendingAction = null;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Session not found. Please login again.'),
          ),
        );

        return;
      }

      String? supplierDetailsId;

      final supplierState =
          context.read<GetTripSupplierDetailsBloc>().state;

      if (supplierState is GetTripSupplierDetailsSuccess &&
          supplierState.supplierDetails.isNotEmpty) {
        supplierDetailsId = supplierState
            .supplierDetails.first.suidTripSupplierDetails
            ?.trim();
      }

      if (supplierDetailsId == null || supplierDetailsId.isEmpty) {
        _pendingAction = null;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Supplier details not loaded yet. Please wait or refresh.',
            ),
          ),
        );

        return;
      }

      final tripStartedValue =
      _getEnumValue(widget.tripActionEnums['BIT_TRIPSTARTED']);

      final tripEndValue =
      _getEnumValue(widget.tripActionEnums['BIT_TRIPEND']);

      final isTripStart = action == tripStartedValue;
      final isTripEnd = action == tripEndValue;
      if (isTripEnd) {
        final supplierState =
            context.read<GetTripSupplierDetailsBloc>().state;

        if (supplierState is! GetTripSupplierDetailsSuccess ||
            supplierState.supplierDetails.isEmpty) {
          _pendingAction = null;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Supplier details not loaded.'),
              backgroundColor: Colors.red,
            ),
          );

          return;
        }

        final suppliers = supplierState.supplierDetails;

        final hasCompletedPickup = suppliers.any((supplier) =>
        supplier.bPickup == true &&
            supplier.dtArrivalStart != null &&
            supplier.dtPickupStart != null &&
            supplier.dtDeparture != null &&
            supplier.dtPickupEnd != null);

        final hasCompletedDrop = suppliers.any((supplier) =>
        supplier.bPickup == false &&
            supplier.dtArrivalStart != null &&
            supplier.dtPickupStart != null &&
            supplier.dtDeparture != null &&
            supplier.dtPickupEnd != null);

        if (!hasCompletedPickup || !hasCompletedDrop) {
          _pendingAction = null;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                  'Complete at least one Pickup and one Drop before ending the trip.'
              ),
              backgroundColor: Colors.red,
            ),
          );

          return;
        }
      }

      final currentTime = DateTime.now().toUtc().toIso8601String();

      final request = UpdateTripAndSupplierPickupReq(
        sTag: 'TripActivity',
        sTimeZone: 'Asia/Kolkata',
        suidSession: sessionId,
        suidTrip: widget.tripId,
        jTripAction: action,
        dtActualStart: isTripStart ? currentTime : null,
        dtActualEnd: isTripEnd ? currentTime : null,
        suidTripSupplierDetails: supplierDetailsId,
      );

      context.read<UpdateTripAndSupplierPickupBloc>().add(
        UpdateTripAndSupplierPickupRequested(
          request: request,
        ),
      );
    } catch (e) {
      _pendingAction = null;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Trip action failed: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _startSupplierAction({
    required TripSupplierDetailModel supplier,
    required int action,
  }) async {
    if (!mounted) return;

    if (_localIsTripEnded || _localDtActualEnd != null) {
      return;
    }

    final supplierDetailsId =
        supplier.suidTripSupplierDetails?.trim() ?? '';

    if (supplierDetailsId.isEmpty) return;

// Skipped supplier can still perform Pickup Start / Pickup End.

    _pendingAction = action;
    _isLastActionPickup = supplier.bPickup == true;

    try {
      final sessionId = await SessionManager.getSession();

      if (!mounted) return;

      if (sessionId == null || sessionId.isEmpty) {
        _pendingAction = null;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Session not found. Please login again.'),
          ),
        );

        return;
      }

      final pickupStartValue =
      _getEnumValue(widget.tripActionEnums['BIT_PICKUPSTART']);

      final pickupEndValue =
      _getEnumValue(widget.tripActionEnums['BIT_PICKUPEND']);

      final isPickupStart = action == pickupStartValue;
      final isPickupEnd = action == pickupEndValue;

      final currentTime = DateTime.now().toUtc().toIso8601String();

      final request = UpdateTripAndSupplierPickupReq(
        sTag: 'TripActivity',
        sTimeZone: 'Asia/Kolkata',
        suidSession: sessionId,
        suidTrip: widget.tripId,
        jTripAction: action,
        suidTripSupplierDetails: supplierDetailsId,
        dtArrivalStart: isPickupStart
            ? currentTime
            : supplier.dtArrivalStart?.toIso8601String(),
        dtPickupStart: isPickupStart
            ? currentTime
            : supplier.dtPickupStart?.toIso8601String(),
        dtDeparture: isPickupEnd ? currentTime : null,
        dtPickupEnd: isPickupEnd ? currentTime : null,
      );

      context.read<UpdateTripAndSupplierPickupBloc>().add(
        UpdateTripAndSupplierPickupRequested(
          request: request,
        ),
      );
    } catch (e) {
      _pendingAction = null;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Supplier action failed: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _retrySupplierDetails() {
    if (!mounted) return;

    context.read<GetTripSupplierDetailsBloc>().add(
      FetchTripSupplierDetails(
        suidTrip: widget.tripId,
      ),
    );
  }

  Future<void> _showDelayReasonDropdown(String supplierCardId) async {
    final selectedReasonIds =
    _selectedDelayReasonIdsByCard.putIfAbsent(supplierCardId, () => <String>{});
    final selectedReasonNames =
    _selectedDelayReasonNamesByCard.putIfAbsent(supplierCardId, () => <String, String>{});
    final sessionId = await SessionManager.getSession();

    if (!mounted) return;

    if (sessionId == null || sessionId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Session not found. Please login again.'),
        ),
      );
      return;
    }

    context.read<GetAllPickupDropDelayReasonsBloc>().add(
      FetchPickupDropDelayReasonsEvent(
        request: GetAllPickupDropDelayReasonsReq(
          sTag: '',
          sTimeZone: 'Asia/Kolkata',
          suidSession: sessionId,
          fPagination: false,
          sFilter: '',
          jPageNumber: 1,
          jCount: 100,
          sSorting: '',
          fWithOutDispatched: true,
        ),
      ),
    );

    String searchQuery = '';

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, setDialogState) {
            return AlertDialog(
              title: const Text('Select Delay Reasons'),
              content: SizedBox(
                width: double.maxFinite,
                height: 420,
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Search delay reasons...',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: searchQuery.isNotEmpty
                            ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            setDialogState(() {
                              searchQuery = '';
                            });
                          },
                        )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                      onChanged: (value) {
                        setDialogState(() {
                          searchQuery = value;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: BlocBuilder<
                          GetAllPickupDropDelayReasonsBloc,
                          GetAllPickupDropDelayReasonsState>(
                        builder: (context, state) {
                          if (state is GetAllPickupDropDelayReasonsLoading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }

                          if (state is GetAllPickupDropDelayReasonsFailure) {
                            return Center(child: Text(state.message));
                          }

                          if (state is GetAllPickupDropDelayReasonsSuccess) {
                            final reasons = state.response.data ?? [];
                            final delayReasonOptions = reasons.where((item) {
                              final id = item.suidPickupDropDelayReason ?? '';
                              final name = item.sPickupDropDelayReason ?? '';

                              return id.isNotEmpty &&
                                  name.toLowerCase().contains(
                                    searchQuery.trim().toLowerCase(),
                                  );
                            }).toList();

                            if (delayReasonOptions.isEmpty) {
                              return const Center(
                                child: Text('No delay reasons found.'),
                              );
                            }

                            return ListView.builder(
                              itemCount: delayReasonOptions.length,
                              itemBuilder: (context, index) {
                                final item = delayReasonOptions[index];
                                final reasonId = item.suidPickupDropDelayReason!;
                                final reasonName = item.sPickupDropDelayReason ?? '';
                                final isSelected = selectedReasonIds.contains(reasonId);

                                return CheckboxListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  controlAffinity: ListTileControlAffinity.leading,
                                  value: isSelected,
                                  title: Text(
                                    reasonName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  subtitle: item.sReasonforDelay?.isNotEmpty == true
                                      ? Text(item.sReasonforDelay!)
                                      : null,
                                  onChanged: (checked) {
                                    setDialogState(() {
                                      if (checked == true) {
                                        selectedReasonIds.add(reasonId);
                                        selectedReasonNames[reasonId] = reasonName;
                                      } else {
                                        selectedReasonIds.remove(reasonId);
                                        selectedReasonNames.remove(reasonId);
                                      }
                                    });
                                  },
                                );
                              },
                            );
                          }

                          return const Center(
                            child: Text('Loading delay reasons...'),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final reasonsState =
                        context.read<GetAllPickupDropDelayReasonsBloc>().state;

                    if (reasonsState is! GetAllPickupDropDelayReasonsSuccess) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Delay reasons are not loaded yet.'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    final availableReasons = reasonsState.response.data ?? [];
                    final selectedReasons = availableReasons.where((item) {
                      final id = item.suidPickupDropDelayReason ?? '';
                      return selectedReasonIds.contains(id);
                    }).map((item) {
                      final dynamic delayReason = item;
                      return PickupDropDelayReasonMapping(
                        suidPickupDropDelayReason:
                        item.suidPickupDropDelayReason ?? '',
                        sPickupDropDelayReason:
                        item.sPickupDropDelayReason ?? '',
                        sReasonforDelay: item.sReasonforDelay ?? '',
                        sType: delayReason.sType?.toString() ?? '',
                        jType: (delayReason.jType as num?)?.toInt() ?? 0,
                      );
                    }).toList();

                    final request =
                    AddOrUpdatePickupDropDelayReasonMappingReq(
                      sTag: 'TripActivity',
                      sTimeZone: 'Asia/Kolkata',
                      suidSession: sessionId,
                      suidSupplierDetails: supplierCardId,
                      liPickupDropDelayReasons: selectedReasons,
                    );

                    context
                        .read<AddOrUpdatePickupDropDelayReasonMappingBloc>()
                        .add(
                      AddOrUpdatePickupDropDelayReasonMappingRequested(
                        request,
                      ),
                    );

                    debugPrint(
                      'Saving delay reasons for supplier card $supplierCardId: '
                          '${selectedReasonIds.toList()}',
                    );

                    Navigator.pop(dialogContext);

                    if (mounted) {
                      setState(() {});
                    }
                  },
                  child: Text(
                    'Done (${selectedReasonIds.length})',
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _triggerRefreshWithTimeout() {
    if (!mounted) return;

    setState(() {
      _isRefreshing = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted && _isRefreshing) {
        setState(() {
          _isRefreshing = false;
        });
      }
    });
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
          if (_isRefreshing)
            const Padding(
              padding: EdgeInsets.all(14),
              child: SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              ),
            ),
          IconButton(
            onPressed: _retrySupplierDetails,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Pickup Status',
          ),
        ],
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<
              AddSupplierSkipReasonBloc,
              AddSupplierSkipReasonState>(
            listener: (context, state) {
              if (state is AddSupplierSkipReasonSuccess) {
                final supplierId = _pendingSkipSupplierId;
                _pendingSkipSupplierId = null;

                if (supplierId != null && mounted) {
                  setState(() {
                    _skippedSupplierIds.add(supplierId);
                  });
                }

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Supplier Skipped Successfully'),
                    backgroundColor: TripDetailsScreen.primaryBlue,
                  ),
                );

                _retrySupplierDetails();
              } else if (state is AddSupplierSkipReasonFailure) {
                _pendingSkipSupplierId = null;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          ),
          BlocListener<
              GetTripSupplierDetailsBloc,
              GetTripSupplierDetailsState>(
            listener: (context, state) {
              if (_isRefreshing &&
                  (state is GetTripSupplierDetailsSuccess ||
                      state is GetTripSupplierDetailsFailure)) {
                setState(() {
                  _isRefreshing = false;
                });
              }
            },
          ),
          BlocListener<
              UpdateTripAndSupplierPickupBloc,
              UpdateTripAndSupplierPickupState>(
            listener: (context, state) {
              if (state is UpdateTripAndSupplierPickupSuccess) {
                final completedAction = _pendingAction;
                _pendingAction = null;

                final startAction = _getEnumValue(
                  widget.tripActionEnums['BIT_PICKUPSTART'],
                );

                final endAction = _getEnumValue(
                  widget.tripActionEnums['BIT_PICKUPEND'],
                );

                final startTrip = _getEnumValue(
                  widget.tripActionEnums['BIT_TRIPSTARTED'],
                );

                final endTrip = _getEnumValue(
                  widget.tripActionEnums['BIT_TRIPEND'],
                );

                setState(() {
                  if (completedAction == startTrip) {
                    _localIsTripStarted = true;
                    _localDtActualStart = DateTime.now();
                  } else if (completedAction == endTrip) {
                    _localIsTripStarted = true;
                    _localIsTripEnded = true;
                    _localDtActualEnd = DateTime.now();
                  }
                });

                String message = 'Action completed successfully';

                if (completedAction == startAction) {
                  message = _isLastActionPickup
                      ? 'Pickup Started Successfully'
                      : 'Drop Started Successfully';
                } else if (completedAction == endAction) {
                  message = _isLastActionPickup
                      ? 'Pickup Ended Successfully'
                      : 'Drop Ended Successfully';
                } else if (completedAction == startTrip) {
                  message = 'Trip Started Successfully';
                } else if (completedAction == endTrip) {
                  message = 'Trip Ended Successfully';
                } else {
                  message = state.response.status?.sResponseText ??
                      message;
                }

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                    backgroundColor: TripDetailsScreen.primaryBlue,
                  ),
                );

                _triggerRefreshWithTimeout();
                _retrySupplierDetails();
              }

              if (state is UpdateTripAndSupplierPickupFailure) {
                _pendingAction = null;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          ),
          BlocListener<
              AddOrUpdatePickupDropDelayReasonMappingBloc,
              AddOrUpdatePickupDropDelayReasonMappingState>(
            listener: (context, state) {
              if (state is AddOrUpdatePickupDropDelayReasonMappingSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      state.response.status?.sResponseText ??
                          'Delay reasons saved successfully',
                    ),
                    backgroundColor: TripDetailsScreen.primaryBlue,
                  ),
                );
              } else if (state is AddOrUpdatePickupDropDelayReasonMappingFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          ),
        ],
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
                title: 'Estimated Start Time',
                value: widget.startTime,
              ),
              _buildDetailCard(
                icon: Icons.timer_outlined,
                title: 'Estimated End Time',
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
                        padding: EdgeInsets.all(20),
                        child: Text(
                          'Loading supplier details...',
                          style: TextStyle(
                            fontSize: 15,
                            color: TripDetailsScreen.primaryBlue,
                            fontWeight: FontWeight.w500,
                          ),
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
                          suppliers,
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
    final isCompleted =
        _localDtActualEnd != null || _localIsTripEnded;

    final isNotStarted =
        (_localDtActualStart == null && !_localIsTripStarted) &&
            !isCompleted;

    final buttonText = isCompleted
        ? 'Completed'
        : isNotStarted
        ? 'Start Trip'
        : 'End Trip';

    final actionKey = isNotStarted
        ? 'BIT_TRIPSTARTED'
        : 'BIT_TRIPEND';

    final buttonAction =
    _getEnumValue(widget.tripActionEnums[actionKey]);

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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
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
                    isCompleted
                        ? 'Completed'
                        : !isNotStarted
                        ? 'Trip Started'
                        : widget.status,
                    style: const TextStyle(
                      color: TripDetailsScreen.primaryBlue,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 125,
            child: ElevatedButton.icon(
              onPressed: isCompleted || buttonAction == null
                  ? null
                  : () => _handleTripAction(buttonAction),
              icon: Icon(
                !isNotStarted ? Icons.stop : Icons.play_arrow,
              ),
              label: Text(buttonText),
              style: ElevatedButton.styleFrom(
                backgroundColor: !isNotStarted
                    ? TripDetailsScreen.cardGreen
                    : TripDetailsScreen.primaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 12,
                ),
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
      List<TripSupplierDetailModel> allSuppliers,
      ) {
    final int supplierPickupStatus =
        int.tryParse(supplier.jSupplierPickupstatus?.toString() ?? '0') ?? 0;

// Delayed Completed bit
    final bool isDelayedCompleted = supplierPickupStatus == 32;

    final isPickup = supplier.bPickup == true;

    final supplierDetailsId =
        supplier.suidTripSupplierDetails?.trim() ?? '';

    final isSkipped = _skippedSupplierIds.contains(supplierDetailsId);

    final startAction =
    _getEnumValue(widget.tripActionEnums['BIT_PICKUPSTART']);

    final endAction =
    _getEnumValue(widget.tripActionEnums['BIT_PICKUPEND']);

    final actionLabel = isPickup ? 'Pickup' : 'Drop';

    final hasStarted =
        supplier.dtArrivalStart != null &&
            supplier.dtPickupStart != null;

    final hasEnded =
        supplier.dtDeparture != null &&
            supplier.dtPickupEnd != null;

    final arePreviousSuppliersCompleted =
    allSuppliers.take(index - 1).every((item) {
      final itemId = item.suidTripSupplierDetails?.trim() ?? '';

      if (_skippedSupplierIds.contains(itemId)) {
        return true;
      }

      final started =
          item.dtArrivalStart != null && item.dtPickupStart != null;

      final ended =
          item.dtDeparture != null && item.dtPickupEnd != null;

      return started && ended;
    });

    final isAnySupplierInProgress = allSuppliers.any((item) {
      final itemId = item.suidTripSupplierDetails?.trim() ?? '';

      if (_skippedSupplierIds.contains(itemId)) {
        return false;
      }

      final started =
          item.dtArrivalStart != null && item.dtPickupStart != null;

      final ended =
          item.dtDeparture != null && item.dtPickupEnd != null;

      return started && !ended;
    });

    final isTripActive =
        (_localIsTripStarted || _localDtActualStart != null) &&
            !_localIsTripEnded &&
            _localDtActualEnd == null;

    final canStart =
        isTripActive &&
            supplierDetailsId.isNotEmpty &&
            !hasStarted &&
            !hasEnded &&
            startAction != null &&
            (isSkipped ||
                (arePreviousSuppliersCompleted &&
                    !isAnySupplierInProgress));

    final canEnd =
        isTripActive &&
            supplierDetailsId.isNotEmpty &&
            hasStarted &&
            !hasEnded &&
            endAction != null &&
            (isSkipped || arePreviousSuppliersCompleted);

    final canSkip =
        isPickup &&
            isTripActive &&
            arePreviousSuppliersCompleted &&
            !hasStarted &&
            !hasEnded &&
            !isSkipped &&
            supplierDetailsId.isNotEmpty;

    final buttonAction = !hasStarted
        ? startAction
        : !hasEnded
        ? endAction
        : null;

    final canPress = hasEnded
        ? false
        : !hasStarted
        ? canStart
        : canEnd;

    final buttonText = hasEnded
        ? '$actionLabel Completed'
        : !hasStarted
        ? '$actionLabel Start'
        : '$actionLabel End';

    final buttonIcon = hasEnded
        ? Icons.done
        : !hasStarted
        ? Icons.play_arrow
        : Icons.stop;

    final buttonColor = !hasStarted
        ? TripDetailsScreen.primaryBlue
        : TripDetailsScreen.cardGreen;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFDFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSkipped
              ? Colors.orange.shade400
              : TripDetailsScreen.cardGreen,
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
// Supplier name + compact Skip button in top-right.
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$index.',
                style: const TextStyle(
                  fontSize: 18,
                  color: TripDetailsScreen.primaryBlue,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      supplier.sSupplierName?.isNotEmpty == true
                          ? supplier.sSupplierName!
                          : '--',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: TripDetailsScreen.primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      supplier.sAddress?.isNotEmpty == true
                          ? supplier.sAddress!
                          : '--',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                    if (isDelayedCompleted) ...[
                      const SizedBox(height: 6),
                      InkWell(

                        onTap: () => _showDelayReasonDropdown(supplierDetailsId),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Delayed',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 5),
                              Icon(
                                Icons.arrow_drop_down,
                                color: Colors.red,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (isPickup)
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: SizedBox(
                    height: 36,
                    child: OutlinedButton(
                      onPressed: canSkip
                          ? () => _handleSkipSupplier(supplier)
                          : null,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: isSkipped
                            ? Colors.green
                            : Colors.deepOrange,
                        side: BorderSide(
                          color: isSkipped
                              ? Colors.green
                              : Colors.deepOrange.shade300,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        isSkipped ? 'Skipped' : 'Skip',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),

          if (isSkipped) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Pickup Skipped',
                style: TextStyle(
                  color: Colors.deepOrange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],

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

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: canPress && buttonAction != null
                  ? () => _startSupplierAction(
                supplier: supplier,
                action: buttonAction,
              )
                  : null,
              icon: Icon(buttonIcon),
              label: Text(buttonText),
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor,
                foregroundColor: Colors.white,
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
                    builder: (context) =>
                        ViewSupplierDetailsScreen(
                          supplierDetailsId: supplierDetailsId,
                          supplierName:
                          supplier.sSupplierName ?? '',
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

                  final validPaths =
                  filePaths.where((path) => path.isNotEmpty).toList();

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
                      backgroundColor: TripDetailsScreen.primaryBlue,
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
                              mappingState
                              is SupplierDocumentMappingLoading ||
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
                                      return const Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 12,
                                        ),
                                        child: Text(
                                          'Loading document types...',
                                          style: TextStyle(
                                            color: TripDetailsScreen
                                                .primaryBlue,
                                          ),
                                        ),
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
                                                    suidSession:
                                                    sessionId,
                                                    sTag: '',
                                                    sTimeZone:
                                                    'Asia/Kolkata',
                                                    fPagination: false,
                                                    sFilter: '',
                                                    jPageNumber: 0,
                                                    jCount: 0,
                                                    sSorting: '',
                                                    fWithoutDispatched:
                                                    true,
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
                                        decoration:
                                        const InputDecoration(
                                          border: OutlineInputBorder(),
                                          hintText:
                                          'Select Document Type',
                                          contentPadding:
                                          EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 10,
                                          ),
                                        ),
                                        items: documentTypes
                                            .where(
                                              (item) =>
                                          item.suidDocumentType
                                              ?.isNotEmpty ??
                                              false,
                                        )
                                            .map(
                                              (item) =>
                                              DropdownMenuItem<String>(
                                                value:
                                                item.suidDocumentType,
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

                                      if (result != null && result.isNotEmpty) {
                                        setDialogState(() {
                                          for (final pickedFile in result) {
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

                                      if (source ==
                                          ImageSource.gallery) {
                                        final images = await imagePicker
                                            .pickMultiImage();

                                        if (!mounted) return;

                                        if (images.isNotEmpty) {
                                          setDialogState(() {
                                            for (final image
                                            in images) {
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
                                if (selectedFiles.isNotEmpty) ...[
                                  const SizedBox(height: 15),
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
                                          color: TripDetailsScreen.primaryBlue,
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
                                                overflow:
                                                TextOverflow.ellipsis,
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
                                if (isBusy) ...[
                                  const SizedBox(height: 16),
                                  Center(
                                    child: Text(
                                      isMappingRequestSent
                                          ? 'Saving document details...'
                                          : 'Uploading document ${currentUploadIndex + 1} of ${selectedFiles.length}...',
                                      style: const TextStyle(
                                        color: TripDetailsScreen.primaryBlue,
                                        fontWeight: FontWeight.w500,
                                      ),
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

    final hour =
    dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;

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