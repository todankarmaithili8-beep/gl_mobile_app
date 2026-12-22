import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gl_mobile_app/src/core/session/session_manager.dart';
import 'package:gl_mobile_app/src/core/network/api_repository.dart';

import 'package:gl_mobile_app/src/features/authentication/ui/login_screen.dart';
import 'package:gl_mobile_app/src/features/trip/ui/profile_screen.dart';
import 'package:gl_mobile_app/src/features/trip/ui/trip_details_screen.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/get_all_trip_plans_and_trips/get_all_trip_plans_and_trips_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/get_all_trip_plans_and_trips/get_all_trip_plans_and_trips_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/get_all_trip_plans_and_trips/get_all_trip_plans_and_trips_state.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/get_trip_supplier_details/get_trip_supplier_details_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/get_trip_supplier_details/get_trip_supplier_details_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/get_trip_supplier_details/get_trip_supplier_details_state.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_state.dart';

import 'package:gl_mobile_app/src/features/trip/model/get_library/get_library_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/get_library/get_library_rsp.dart';
import 'package:gl_mobile_app/src/features/trip/model/get_trip_supplier_details/get_trip_supplier_details_req.dart';
import 'package:gl_mobile_app/src/features/trip/model/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_req.dart';

class TripListScreen extends StatefulWidget {
  final ApiRepository apiRepository;
  final String suidSession;
  final String username;
  final String vehicleNumber;

  const TripListScreen({
    super.key,
    required this.apiRepository,
    required this.suidSession,
    required this.username,
    required this.vehicleNumber,
  });

  static const Color primaryBlue = Color(0xFF10466B);
  static const Color pageBackground = Color(0xFFF4F7FA);

  @override
  State<TripListScreen> createState() => _TripListScreenState();
}

class _TripListScreenState extends State<TripListScreen> {
  GetLibraryRsp? libraryResponse;

  Map<String, dynamic> tripActionEnums = {};

  String? _pendingTripId;
  int? _pendingAction;
  bool _isRefreshing = false;

  late String _selectedDate;

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }

  @override
  void initState() {
    super.initState();

    _selectedDate = _formatDate(DateTime.now());

    _getTripActivityLibrary();
  }

  void _loadTrips(BuildContext context) {
    context.read<GetAllTripPlansAndTripsBloc>().add(
      GetAllTripPlansAndTripsRequested(
        suidSession: widget.suidSession,
        selectedDate: _selectedDate,
      ),
    );
  }

  void _triggerRefreshWithTimeout() {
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

  void _clearPendingAction() {
    _pendingTripId = null;
    _pendingAction = null;
  }

  Future<void> _getTripActivityLibrary() async {
    try {
      final request = GetLibraryReq(
        sTag: 'TripActivity',
        sTimeZone: 'Asia/Kolkata',
        suidSession: widget.suidSession,
      );

      final response = await widget.apiRepository.getLibrary(request);

      if (!mounted) return;

      if (response.data == null || response.data!.isEmpty) {
        debugPrint('GetLibrary: Empty response data');
        return;
      }

      final decodedData = jsonDecode(response.data!);

      final library = Map<String, dynamic>.from(
        decodedData['Library'] ?? {},
      );

      final tripAction = Map<String, dynamic>.from(
        library['TripAction'] ?? {},
      );

      setState(() {
        libraryResponse = response;
        tripActionEnums = tripAction;
      });

      debugPrint('TripAction Enums: $tripActionEnums');

      debugPrint(
        'BIT_TRIPSTARTED: ${_getEnumValue(tripActionEnums['BIT_TRIPSTARTED'])}',
      );

      debugPrint(
        'BIT_TRIPEND: ${_getEnumValue(tripActionEnums['BIT_TRIPEND'])}',
      );

      debugPrint(
        'BIT_PICKUPSTART: ${_getEnumValue(tripActionEnums['BIT_PICKUPSTART'])}',
      );

      debugPrint(
        'BIT_PICKUPEND: ${_getEnumValue(tripActionEnums['BIT_PICKUPEND'])}',
      );

      debugPrint('GetLibrary Status: ${response.status?.sResponseText}');
    } catch (e) {
      debugPrint('GetLibrary API Error: $e');
    }
  }

  void _openProfileScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (profileContext) => ProfileScreen(
          userName: widget.username,
          employeeId: '',
          email: '',
          mobileNumber: '',
          onLogout: () async {
            try {
              debugPrint('Logout callback called');

              await SessionManager.clearSession();

              debugPrint('Session cleared successfully');

              if (!mounted) return;

              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
                    (route) => false,
              );
            } catch (e, stackTrace) {
              debugPrint('Logout Error: $e');
              debugPrint('$stackTrace');

              if (!mounted) return;

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Logout failed. Please try again.'),
                ),
              );
            }
          },
        ),
      ),
    );
  }

  void _updateTripAction({
    required BuildContext context,
    required String tripId,
    required int action,
    String? supplierDetailsId,
  }) {
    if (tripId.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Trip ID is missing'),
        ),
      );
      return;
    }

    final tripStartedValue =
    _getEnumValue(tripActionEnums['BIT_TRIPSTARTED']);

    final tripEndValue =
    _getEnumValue(tripActionEnums['BIT_TRIPEND']);

    final pickupStartValue =
    _getEnumValue(tripActionEnums['BIT_PICKUPSTART']);

    final pickupEndValue =
    _getEnumValue(tripActionEnums['BIT_PICKUPEND']);

    final isValidAction = action == tripStartedValue ||
        action == tripEndValue ||
        action == pickupStartValue ||
        action == pickupEndValue;

    if (!isValidAction) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Trip action value is not available'),
        ),
      );
      return;
    }

    // Supplier action from Trip Details screen.
    if (supplierDetailsId != null &&
        supplierDetailsId.trim().isNotEmpty) {
      _sendUpdateTripRequest(
        context: context,
        tripId: tripId,
        action: action,
        supplierDetailsId: supplierDetailsId.trim(),
      );
      return;
    }

    // IMPORTANT: Keep these values until Update API success/failure.
    _pendingTripId = tripId;
    _pendingAction = action;

    debugPrint('Pending Trip ID: $_pendingTripId');
    debugPrint('Pending Trip Action: $_pendingAction');

    context.read<GetTripSupplierDetailsBloc>().add(
      FetchTripSupplierDetails(suidTrip: tripId),
    );
  }

  void _sendUpdateTripRequest({
    required BuildContext context,
    required String tripId,
    required int action,
    required String supplierDetailsId,
  }) {
    if (supplierDetailsId.trim().isEmpty) {
      _clearPendingAction();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Supplier Details ID is missing'),
        ),
      );
      return;
    }

    final tripStartedValue =
    _getEnumValue(tripActionEnums['BIT_TRIPSTARTED']);

    final tripEndValue =
    _getEnumValue(tripActionEnums['BIT_TRIPEND']);

    final pickupStartValue =
    _getEnumValue(tripActionEnums['BIT_PICKUPSTART']);

    final pickupEndValue =
    _getEnumValue(tripActionEnums['BIT_PICKUPEND']);

    final isTripStart = action == tripStartedValue;
    final isTripEnd = action == tripEndValue;
    final isPickupStart = action == pickupStartValue;
    final isPickupEnd = action == pickupEndValue;

    final currentTime = DateTime.now().toUtc().toIso8601String();

    final request = UpdateTripAndSupplierPickupReq(
      sTag: 'TripActivity',
      sTimeZone: 'Asia/Kolkata',
      suidSession: widget.suidSession,
      suidTrip: tripId,
      jTripAction: action,
      dtActualStart: isTripStart ? currentTime : null,
      dtActualEnd: isTripEnd ? currentTime : null,
      suidTripSupplierDetails: supplierDetailsId,
      dtArrivalStart: isPickupStart ? currentTime : null,
      dtPickupStart: isPickupStart ? currentTime : null,
      dtDeparture: isPickupEnd ? currentTime : null,
      dtPickupEnd: isPickupEnd ? currentTime : null,
    );

    debugPrint('========== UPDATE TRIP REQUEST ==========');
    debugPrint('Trip ID: $tripId');
    debugPrint('Supplier Details ID: $supplierDetailsId');
    debugPrint('Trip Action (jTripAction): $action');
    debugPrint('Update Trip Request: ${jsonEncode(request.toJson())}');
    debugPrint('=========================================');

    context.read<UpdateTripAndSupplierPickupBloc>().add(
      UpdateTripAndSupplierPickupRequested(request: request),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => GetAllTripPlansAndTripsBloc(widget.apiRepository)
            ..add(
              GetAllTripPlansAndTripsRequested(
                suidSession: widget.suidSession,
                selectedDate: _selectedDate,
              ),
            ),
        ),
        BlocProvider<GetTripSupplierDetailsBloc>(
          create: (_) => GetTripSupplierDetailsBloc(
            getTripSupplierDetails: (suidTrip) {
              final request = GetTripSupplierDetailsReq(
                sTag: 'TripActivity',
                sTimeZone: 'Asia/Kolkata',
                suidSession: widget.suidSession,
                suidTrip: suidTrip,
              );

              return widget.apiRepository.getTripSupplierDetails(request);
            },
          ),
        ),
        BlocProvider(
          create: (_) =>
              UpdateTripAndSupplierPickupBloc(widget.apiRepository),
        ),
      ],
      child: Builder(
        builder: (context) {
          return Stack(
            children: [
              Scaffold(
                backgroundColor: TripListScreen.pageBackground,
                appBar: AppBar(
                  backgroundColor: TripListScreen.primaryBlue,
                  foregroundColor: Colors.white,
                  title: const Text(
                    'Milk Run Trips',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  actions: [
                    IconButton(
                      tooltip: 'Refresh trips',
                      icon: const Icon(
                        Icons.refresh,
                        size: 28,
                      ),
                      onPressed: () {
                        _loadTrips(context);
                      },
                    ),
                  ],
                ),
                body: MultiBlocListener(
                  listeners: [
                    BlocListener<
                        GetAllTripPlansAndTripsBloc,
                        GetAllTripPlansAndTripsState>(
                      listener: (context, state) {
                        if (_isRefreshing &&
                            (state is GetAllTripPlansAndTripsSuccess ||
                                state is GetAllTripPlansAndTripsFailure)) {
                          setState(() {
                            _isRefreshing = false;
                          });
                        }
                      },
                    ),
                    BlocListener<
                        GetTripSupplierDetailsBloc,
                        GetTripSupplierDetailsState>(
                      listener: (context, state) {
                        if (state is GetTripSupplierDetailsSuccess) {
                          final tripId = _pendingTripId;
                          final action = _pendingAction;

                          if (tripId == null || action == null) return;

                          final suppliers = state.supplierDetails;

                          // Do NOT clear _pendingAction or _pendingTripId here.
                          // They are required by Update API success listener.

                          if (suppliers.isEmpty) {
                            _clearPendingAction();

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'No supplier details available for this trip.',
                                ),
                              ),
                            );
                            return;
                          }

                          final tripEndValue =
                          _getEnumValue(tripActionEnums['BIT_TRIPEND']);

                          if (action == tripEndValue) {
                            final hasCompletedPickup = suppliers.any((supplier) {
                              return supplier.bPickup == true &&
                                  supplier.dtArrivalStart != null &&
                                  supplier.dtPickupStart != null &&
                                  supplier.dtDeparture != null &&
                                  supplier.dtPickupEnd != null;
                            });

                            final hasCompletedDrop = suppliers.any((supplier) {
                              return supplier.bPickup == false &&
                                  supplier.dtArrivalStart != null &&
                                  supplier.dtPickupStart != null &&
                                  supplier.dtDeparture != null &&
                                  supplier.dtPickupEnd != null;
                            });

                            if (!hasCompletedPickup || !hasCompletedDrop) {
                              _clearPendingAction();

                              String message;

                              if (!hasCompletedPickup && !hasCompletedDrop) {
                                message =
                                'Complete at least one Pickup and one Drop before ending the trip';
                              } else if (!hasCompletedPickup) {
                                message =
                                'Complete at least one Pickup Start and Pickup End before ending the trip';
                              } else {
                                message =
                                'Complete at least one Drop Start and Drop End before ending the trip';
                              }

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(message),
                                  duration: const Duration(seconds: 4),
                                ),
                              );

                              return;
                            }
                          }

                          String? supplierDetailsId;

                          for (final supplier in suppliers) {
                            final id =
                            supplier.suidTripSupplierDetails?.trim();

                            if (id != null && id.isNotEmpty) {
                              supplierDetailsId = id;
                              break;
                            }
                          }

                          if (supplierDetailsId == null) {
                            _clearPendingAction();

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Supplier Details ID not found.',
                                ),
                              ),
                            );
                            return;
                          }

                          _sendUpdateTripRequest(
                            context: context,
                            tripId: tripId,
                            action: action,
                            supplierDetailsId: supplierDetailsId,
                          );
                        }

                        if (state is GetTripSupplierDetailsFailure) {
                          final hasPendingAction =
                              _pendingTripId != null &&
                                  _pendingAction != null;

                          _clearPendingAction();

                          if (hasPendingAction) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(state.message),
                              ),
                            );
                          }
                        }
                      },
                    ),

                    BlocListener<
                        UpdateTripAndSupplierPickupBloc,
                        UpdateTripAndSupplierPickupState>(
                      listener: (context, state) {
                        if (state is UpdateTripAndSupplierPickupSuccess) {
                          final completedAction = _pendingAction;

                          final tripStartedValue =
                          _getEnumValue(tripActionEnums['BIT_TRIPSTARTED']);

                          final tripEndValue =
                          _getEnumValue(tripActionEnums['BIT_TRIPEND']);

                          _clearPendingAction();

                          if (completedAction == tripStartedValue ||
                              completedAction == tripEndValue) {
                            String message = completedAction == tripStartedValue
                                ? 'Trip Started Successfully'
                                : 'Trip Ended Successfully';

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(message),
                                duration: const Duration(seconds: 3),
                              ),
                            );
                          }

                          _triggerRefreshWithTimeout();
                          _loadTrips(context);
                        }

                        if (state is UpdateTripAndSupplierPickupFailure) {
                          _clearPendingAction();

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(state.message),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                  child: BlocBuilder<
                      GetAllTripPlansAndTripsBloc,
                      GetAllTripPlansAndTripsState>(
                    builder: (context, state) {
                      if (state is GetAllTripPlansAndTripsSuccess) {
                        return _TripListContent(
                          trips: state.response.data ?? [],
                          username: widget.username,
                          tripActionEnums: tripActionEnums,
                          onTripAction: _updateTripAction,
                          onProfileTap: _openProfileScreen,
                          selectedDate: _selectedDate,
                          onDateChanged: (date) {
                            setState(() {
                              _selectedDate = date;
                            });

                            context
                                .read<GetAllTripPlansAndTripsBloc>()
                                .add(
                              GetAllTripPlansAndTripsRequested(
                                suidSession: widget.suidSession,
                                selectedDate: date,
                              ),
                            );
                          },
                        );
                      }

                      if (state is GetAllTripPlansAndTripsFailure) {
                        return Center(
                          child: Text(
                            state.message,
                            style: const TextStyle(fontSize: 16),
                          ),
                        );
                      }

                      return const Center(
                        child: Text(
                          'Loading trips...',
                          style: TextStyle(fontSize: 18),
                        ),
                      );
                    },
                  ),
                ),
              ),
              if (_isRefreshing)
                const Stack(
                  children: [
                    ModalBarrier(
                      dismissible: false,
                      color: Color.fromRGBO(0, 0, 0, 0.2),
                    ),
                    Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }
}

class _TripListContent extends StatefulWidget {
  final List<dynamic> trips;
  final String username;
  final Map<String, dynamic> tripActionEnums;
  final VoidCallback onProfileTap;
  final String selectedDate;
  final Function(String date) onDateChanged;

  final Function({
  required BuildContext context,
  required String tripId,
  required int action,
  String? supplierDetailsId,
  }) onTripAction;

  const _TripListContent({
    required this.trips,
    required this.username,
    required this.tripActionEnums,
    required this.onTripAction,
    required this.onProfileTap,
    required this.selectedDate,
    required this.onDateChanged,
  });

  @override
  State<_TripListContent> createState() => _TripListContentState();
}

class _TripListContentState extends State<_TripListContent> {
  int selectedFilter = 0;

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return "Good Morning,";
    } else if (hour >= 12 && hour < 17) {
      return "Good Afternoon,";
    } else if (hour >= 17 && hour < 21) {
      return "Good Evening,";
    } else {
      return "Good Night,";
    }
  }

  static const List<String> filters = [
    'All Trips',
    'Not Started',
    'Running',
    'Delayed',
    'Completed',
    'Delayed Completed',
  ];

  bool _matchesFilter(dynamic item) {
    if (selectedFilter == 0) return true;

    final trip = item.trip;
    final status = (trip?.sTripStatus ?? '').toLowerCase().trim();

    switch (selectedFilter) {
      case 1:
        return status.contains('not started') ||
            status.contains('pending') ||
            status.isEmpty;

      case 2:
        return trip?.dtActualStart != null &&
            trip?.dtActualEnd == null;

      case 3:
        return status.contains('delayed') &&
            !status.contains('completed');

      case 4:
        return status == 'completed' ||
            (status.contains('completed') &&
                !status.contains('delayed'));

      case 5:
        return status.contains('delayed completed');

      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final trips = widget.trips.where((item) {
      final tripId = item.trip?.suidTrip?.toString().trim();

      return tripId != null && tripId.isNotEmpty;
    }).toList();

    final filteredTrips = trips.where(_matchesFilter).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    getGreeting(),
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.username.isNotEmpty
                        ? widget.username
                        : 'Driver',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: TripListScreen.primaryBlue,
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: widget.onProfileTap,
              borderRadius: BorderRadius.circular(30),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFD6E2EC),
                  ),
                ),
                child: const Icon(
                  Icons.person_outline,
                  size: 30,
                  color: TripListScreen.primaryBlue,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        InkWell(
          onTap: () async {
            final parts = widget.selectedDate.split('/');

            final initialDate = DateTime(
              int.parse(parts[2]),
              int.parse(parts[1]),
              int.parse(parts[0]),
            );

            final pickedDate = await showDatePicker(
              context: context,
              initialDate: initialDate,
              firstDate: DateTime(2020),
              lastDate: DateTime(2100),
              helpText: 'Select Trip Date',
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: const ColorScheme.light(
                      primary: TripListScreen.primaryBlue,
                      onPrimary: Colors.white,
                      onSurface: Colors.black87,
                    ),
                  ),
                  child: child!,
                );
              },
            );

            if (pickedDate != null) {
              final day = pickedDate.day.toString().padLeft(2, '0');
              final month = pickedDate.month.toString().padLeft(2, '0');

              final selectedDate = '$day/$month/${pickedDate.year}';

              widget.onDateChanged(selectedDate);
            }
          },
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFD6E2EC),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_month,
                  color: TripListScreen.primaryBlue,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Selected Trip Date',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        widget.selectedDate,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: TripListScreen.primaryBlue,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.edit_calendar,
                  color: TripListScreen.primaryBlue,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFD6E2EC),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5F0F8),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.local_shipping,
                  color: TripListScreen.primaryBlue,
                  size: 34,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Selected Date Trips',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${trips.length}',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: TripListScreen.primaryBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final isSelected = selectedFilter == index;

              return ChoiceChip(
                label: Text(
                  filters[index],
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? Colors.white
                        : TripListScreen.primaryBlue,
                  ),
                ),
                selected: isSelected,
                showCheckmark: false,
                selectedColor: TripListScreen.primaryBlue,
                backgroundColor: Colors.white,
                side: BorderSide(
                  color: isSelected
                      ? TripListScreen.primaryBlue
                      : const Color(0xFFD0DCE6),
                ),
                onSelected: (_) {
                  setState(() {
                    selectedFilter = index;
                  });
                },
              );
            },
          ),
        ),

        const SizedBox(height: 18),

        Text(
          'Trip List (${filteredTrips.length})',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: TripListScreen.primaryBlue,
          ),
        ),

        const SizedBox(height: 12),

        if (filteredTrips.isEmpty)
          const Padding(
            padding: EdgeInsets.all(30),
            child: Center(
              child: Text(
                'No trips available for selected date',
                style: TextStyle(fontSize: 18),
              ),
            ),
          )
        else
          ...filteredTrips.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;

            final trip = item.trip;
            final plan = item.tripPlan;

            final tripId = trip?.suidTrip ?? '';
            final tripNumber = trip?.sTripId ?? '';
            final vehicleNo = trip?.sVehicleNumber ?? '';

            final from = trip?.sFromRegion ?? plan?.sFromRegion ?? 'From';
            final to = trip?.sToRegion ?? plan?.sToRegion ?? 'To';

            final status =
                trip?.sTripStatus ?? plan?.sTripType ?? 'Not Started';

            final startTime = trip?.sdtExpectedStartTime ?? '';
            final DateTime? expectedEndTime = trip?.dtExpectedEndTime;

            debugPrint('Trip ID: $tripId | API Status: "$status"');

            return _TripCard(
              tripNumber: tripNumber.isNotEmpty
                  ? tripNumber
                  : 'Trip ${index + 1}',
              from: from,
              to: to,
              status: status,
              startTime: startTime,
              dtExpectedEndTime: expectedEndTime,
              sTripId: tripId,
              sVehicleNumber: vehicleNo,
              tripActionEnums: widget.tripActionEnums,
              onTripAction: widget.onTripAction,
              dtActualStart: trip?.dtActualStart,
              dtActualEnd: trip?.dtActualEnd,
            );
          }),
      ],
    );
  }
}

class _TripCard extends StatelessWidget {
  final String tripNumber;
  final String from;
  final String to;
  final String status;
  final String startTime;
  final DateTime? dtExpectedEndTime;
  final DateTime? dtActualStart;
  final DateTime? dtActualEnd;
  final String sTripId;
  final String sVehicleNumber;
  final Map<String, dynamic> tripActionEnums;

  final Function({
  required BuildContext context,
  required String tripId,
  required int action,
  String? supplierDetailsId,
  }) onTripAction;

  const _TripCard({
    required this.tripNumber,
    required this.from,
    required this.to,
    required this.status,
    required this.startTime,
    this.dtExpectedEndTime,
    required this.tripActionEnums,
    required this.onTripAction,
    this.sTripId = '',
    this.sVehicleNumber = '',
    this.dtActualStart,
    this.dtActualEnd,
  });

  static const Color cardGreen = Color(0xFF6F9F7A);
  static const Color primaryBlue = TripListScreen.primaryBlue;

  int? _getEnumValue(dynamic value) {
    if (value is int) return value;

    return int.tryParse(value?.toString() ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final isCompleted = dtActualEnd != null;
    final isNotStarted = dtActualStart == null && !isCompleted;

    final buttonText = isCompleted
        ? 'Completed'
        : isNotStarted
        ? 'Start Trip'
        : 'End Trip';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFDFC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: cardGreen,
          width: 1.5,
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 100,
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 16,
              ),
              decoration: const BoxDecoration(
                border: Border(
                  right: BorderSide(
                    color: Color(0xFFD5E2D7),
                    width: 1.2,
                  ),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Trip No.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF58735E),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tripNumber,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: primaryBlue,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 4, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$from → $to',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Vehicle No.: ${sVehicleNumber.isNotEmpty ? sVehicleNumber : '--'}',
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Status: $status',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Start: ${startTime.isNotEmpty ? startTime : '--:--'}',
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 10),

                    ElevatedButton(
                      onPressed: isCompleted
                          ? null
                          : () {
                        final actionKey = isNotStarted
                            ? 'BIT_TRIPSTARTED'
                            : 'BIT_TRIPEND';

                        final action = _getEnumValue(
                          tripActionEnums[actionKey],
                        );

                        if (action == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '$actionKey value not available',
                              ),
                            ),
                          );
                          return;
                        }

                        onTripAction(
                          context: context,
                          tripId: sTripId,
                          action: action,
                        );
                      },
                      child: Text(buttonText),
                    ),
                  ],
                ),
              ),
            ),

            IconButton(
              onPressed: () {
                final updateTripBloc =
                context.read<UpdateTripAndSupplierPickupBloc>();

                final supplierDetailsBloc =
                context.read<GetTripSupplierDetailsBloc>();

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (detailsContext) => MultiBlocProvider(
                      providers: [
                        BlocProvider.value(
                          value: updateTripBloc,
                        ),
                        BlocProvider.value(
                          value: supplierDetailsBloc,
                        ),
                      ],
                      child: TripDetailsScreen(
                        tripId: sTripId,
                        tripNo: tripNumber,
                        status: status,
                        location: '$from → $to',
                        startTime: startTime,
                        dtExpectedEndTime: dtExpectedEndTime,
                        vehicleNo: sVehicleNumber,
                        tripActionEnums: tripActionEnums,
                        isTripStarted: dtActualStart != null,
                        isTripEnded: dtActualEnd != null,
                        dtActualStart: dtActualStart,
                        dtActualEnd: dtActualEnd,

                        onTripAction: ({required int action}) {
                          onTripAction(
                            context: detailsContext,
                            tripId: sTripId,
                            action: action,
                          );
                        },

                        onSupplierAction: ({
                          required String supplierDetailsId,
                          required int action,
                        }) {
                          onTripAction(
                            context: detailsContext,
                            tripId: sTripId,
                            action: action,
                            supplierDetailsId: supplierDetailsId,
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
              icon: const Icon(
                Icons.chevron_right,
                color: Color(0xFF2876B8),
                size: 30,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
