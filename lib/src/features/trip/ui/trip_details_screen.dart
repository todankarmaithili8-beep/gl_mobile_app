
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gl_mobile_app/src/features/trip/model/get_trip_supplier_details/get_trip_supplier_details_rsp.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/get_trip_supplier_details/get_trip_supplier_details_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/get_trip_supplier_details/get_trip_supplier_details_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/get_trip_supplier_details/get_trip_supplier_details_state.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/update_trip_and_supplier_pickup/update_trip_and_supplier_pickup_state.dart';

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
  final String estimatedTime;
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
    required this.estimatedTime,
    required this.vehicleNo,
    required this.tripActionEnums,
    required this.isTripStarted,
    required this.onSupplierAction,
  });

  static const Color primaryBlue = Color(0xFF10466B);
  static const Color pageBackground = Color(0xFFF4F7FA);
  static const Color cardGreen = Color(0xFF6F9F7A);

  @override
  State<TripDetailsScreen> createState() =>
      _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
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
      ),

      body: BlocListener<
          UpdateTripAndSupplierPickupBloc,
          UpdateTripAndSupplierPickupState>(
        listener: (context, state) {
          if (state is UpdateTripAndSupplierPickupSuccess) {
            // Refresh supplier details after successful Pickup/Drop action.
            _retrySupplierDetails();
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
                value: widget.estimatedTime,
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

    // Each supplier must use its own unique details ID.
    final supplierDetailsId =
        supplier.suidTripSupplierDetails?.trim() ?? '';

    final startAction = _getEnumValue(
      widget.tripActionEnums['BIT_PICKUPSTART'],
    );

    final endAction = _getEnumValue(
      widget.tripActionEnums['BIT_PICKUPEND'],
    );

    final actionLabel = isPickup ? 'Pickup' : 'Drop';

    // Start is considered complete when both start timestamps exist.
    final hasStarted =
        supplier.dtArrivalStart != null &&
        supplier.dtPickupStart != null;

    // End is considered complete when both end timestamps exist.
    final hasEnded =
        supplier.dtDeparture != null &&
        supplier.dtPickupEnd != null;

    // Supplier actions are allowed only after Trip Start.
    final canStart = widget.isTripStarted &&
        !hasStarted &&
        !hasEnded &&
        supplierDetailsId.isNotEmpty &&
        startAction != null;

    // End is allowed only after the same supplier's Start.
    final canEnd = widget.isTripStarted &&
        hasStarted &&
        !hasEnded &&
        supplierDetailsId.isNotEmpty &&
        endAction != null;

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
          Text(
            'Supplier $index',
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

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

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: canStart
                      ? () {
                          widget.onSupplierAction(
                            supplierDetailsId: supplierDetailsId,
                            action: startAction!,
                          );
                        }
                      : null,
                  icon: const Icon(Icons.play_arrow),
                  label: Text(
                    hasStarted
                        ? '$actionLabel Started'
                        : '$actionLabel Start',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        TripDetailsScreen.primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 13,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: ElevatedButton.icon(
                  onPressed: canEnd
                      ? () {
                          widget.onSupplierAction(
                            supplierDetailsId: supplierDetailsId,
                            action: endAction!,
                          );
                        }
                      : null,
                  icon: const Icon(Icons.stop),
                  label: Text(
                    hasEnded
                        ? '$actionLabel Completed'
                        : '$actionLabel End',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        TripDetailsScreen.cardGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 13,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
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
