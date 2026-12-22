
import 'package:equatable/equatable.dart';

abstract class GetAllTripPlansAndTripsEvent extends Equatable {
  const GetAllTripPlansAndTripsEvent();

  @override
  List<Object?> get props => [];
}

class GetAllTripPlansAndTripsRequested
    extends GetAllTripPlansAndTripsEvent {
  final String suidSession;
  final String? selectedDate;

  const GetAllTripPlansAndTripsRequested({
    required this.suidSession,
    this.selectedDate,
  });

  @override
  List<Object?> get props => [suidSession, selectedDate];
}
