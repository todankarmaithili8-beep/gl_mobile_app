
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gl_mobile_app/src/core/network/api_repository.dart';
import 'package:gl_mobile_app/src/core/session/session_manager.dart';
import 'package:gl_mobile_app/src/features/authentication/ui/login_screen.dart';
import 'package:gl_mobile_app/src/features/trip/ui/trip_list_screen.dart';

import 'package:gl_mobile_app/src/features/trip/bloc/get_all_trip_plans_and_trips/get_all_trip_plans_and_trips_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/get_all_trip_plans_and_trips/get_all_trip_plans_and_trips_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/get_all_trip_plans_and_trips/get_all_trip_plans_and_trips_state.dart';

class BottomNavigationScreen extends StatefulWidget {
  final ApiRepository apiRepository;
  final String suidSession;
  final String username;
  final String vehicleNumber;

  const BottomNavigationScreen({
    super.key,
    required this.apiRepository,
    required this.suidSession,
    required this.username,
    required this.vehicleNumber,
  });

  @override
  State<BottomNavigationScreen> createState() =>
      _BottomNavigationScreenState();
}

class _BottomNavigationScreenState
    extends State<BottomNavigationScreen> {
  int _selectedIndex = 0;

  String _vehicleNumber = '';
  bool _isVehicleLoading = true;

  static const Color primaryBlue = Color(0xFF10466B);
  static const Color pageBackground = Color(0xFFF4F7FA);

  @override
  void initState() {
    super.initState();
    _fetchVehicleNumber();
  }

  Future<void> _fetchVehicleNumber() async {
    try {
      final bloc = GetAllTripPlansAndTripsBloc(widget.apiRepository);

      bloc.add(
        GetAllTripPlansAndTripsRequested(
          suidSession: widget.suidSession,
          selectedDate: null,
        ),
      );

      final response = await widget.apiRepository
          .getAllTripPlansAndTrips(
        suidSession: widget.suidSession,
        fPagination: 'false',
        jPageNumber: '1',
        jCount: '20',
        fWithOutDispatched: 'false',
        sTag: 'MilkRun',
        sTimeZone: 'Asia/Kolkata',
        sFilter: null,
      );

      if (!mounted) return;

      String vehicleNumber = widget.vehicleNumber.trim();

      if (response.status?.jStatusCode == 0) {
        for (final item in response.data ?? []) {
          final number = item.trip?.sVehicleNumber?.trim() ?? '';

          if (number.isNotEmpty) {
            vehicleNumber = number;
            break;
          }
        }
      }

      setState(() {
        _vehicleNumber = vehicleNumber;
        _isVehicleLoading = false;
      });
    } catch (e) {
      debugPrint('Vehicle Number API Error: $e');

      if (!mounted) return;

      setState(() {
        _vehicleNumber = widget.vehicleNumber;
        _isVehicleLoading = false;
      });
    }
  }

  Future<void> _logout() async {
    try {
      await SessionManager.clearSession();

      if (!mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
            (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Logout failed. Please try again.'),
        ),
      );
    }
  }

  Widget _buildHome() {
    return TripListScreen(
      apiRepository: widget.apiRepository,
      suidSession: widget.suidSession,
      username: widget.username,
      vehicleNumber: _vehicleNumber,
    );
  }

  Widget _buildNotifications() {
    return Scaffold(
      backgroundColor: pageBackground,
      appBar: AppBar(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        title: const Text('Notifications'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.notifications_none,
              size: 65,
              color: Colors.blueGrey,
            ),
            SizedBox(height: 12),
            Text(
              'No notifications yet',
              style: TextStyle(
                fontSize: 17,
                color: Colors.blueGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMore() {
    return Scaffold(
      backgroundColor: pageBackground,
      appBar: AppBar(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        title: const Text('More'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 25),
            const CircleAvatar(
              radius: 42,
              backgroundColor: Color(0xFFE5F0F8),
              child: Icon(
                Icons.person_outline,
                size: 48,
                color: primaryBlue,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              widget.username,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryBlue,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _isVehicleLoading
                  ? 'Vehicle No.: Loading...'
                  : 'Vehicle No.: ${_vehicleNumber.isNotEmpty ? _vehicleNumber : '--'}',
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 30),
            ListTile(
              leading: const Icon(
                Icons.person_outline,
                color: primaryBlue,
              ),
              title: const Text('Profile'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Profile details'),
                  ),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(
                Icons.logout,
                color: Colors.red,
              ),
              title: const Text(
                'Logout',
                style: TextStyle(color: Colors.red),
              ),
              onTap: _logout,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildHome(),
      _buildNotifications(),
      _buildMore(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        backgroundColor: Colors.white,
        selectedItemColor: primaryBlue,
        unselectedItemColor: Colors.blueGrey,
        selectedFontSize: 13,
        unselectedFontSize: 13,
        iconSize: 25,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Notification',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: 'More',
          ),
        ],
      ),
    );
  }
}
