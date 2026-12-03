
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gl_mobile_app/src/core/network/api_repository.dart';
import 'package:gl_mobile_app/src/core/session/session_manager.dart';
import 'package:gl_mobile_app/src/features/authentication/ui/login_screen.dart';
import 'package:gl_mobile_app/src/features/trip/ui/bottom_navigation_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late Future<Map<String, dynamic>?> _sessionFuture;

  @override
  void initState() {
    super.initState();
    _sessionFuture = _loadSession();
  }

  Future<Map<String, dynamic>?> _loadSession() async {
    final isValid = await SessionManager.isSessionValid();

    if (!isValid) {
      return null;
    }

    final session = await SessionManager.getSession();
    final username = await SessionManager.getUsername();
    final vehicleNumber = await SessionManager.getVehicleNumber();

    if (session == null || session.isEmpty) {
      return null;
    }

    return {
      'session': session,
      'username': username ?? '',
      'vehicleNumber': vehicleNumber ?? '',
    };
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>?>(
      future: _sessionFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError) {
          return const LoginScreen();
        }

        final savedData = snapshot.data;

        if (savedData == null) {
          return const LoginScreen();
        }

        return BottomNavigationScreen(
          apiRepository: context.read<ApiRepository>(),
          suidSession: savedData['session'] as String,
          username: savedData['username'] as String,
          vehicleNumber: savedData['vehicleNumber'] as String,
        );
      },
    );
  }
}
