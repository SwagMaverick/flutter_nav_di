import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_nav_di/auth/auth_service.dart';
import 'package:flutter_nav_di/core/di/injection.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final AuthService _authService = getIt<AuthService>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Profile screen'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                _authService.setAuthenticated(true);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('You are now authenticated.')),
                );
              },
              child: const Text('Authenticate'),
            ),
          ],
        ),
      ),
    );
  }
}
