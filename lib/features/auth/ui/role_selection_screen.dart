import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/app_user.dart';
import '../repositories/user_repository.dart';
import '../providers/auth_provider.dart';
import '../providers/user_provider.dart';

class RoleSelectionScreen extends ConsumerWidget {
  const RoleSelectionScreen({super.key});

  void _selectRole(BuildContext context, WidgetRef ref, String role) async {
    final authUser = ref.read(authStateProvider).value;
    if (authUser != null) {
      final appUser = AppUser(
        uid: authUser.uid,
        email: authUser.email ?? '',
        role: role,
      );

      // Show loading...
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()),
      );

      await ref.read(userRepositoryProvider).saveUser(appUser);
      ref.invalidate(appUserProvider);

      if (context.mounted) {
        context.pop(); // pop dialog
        context.go('/home'); // Force go to home after refresh
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Your Role')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Are you a Vendor or a Customer?',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () => _selectRole(context, ref, 'vendor'),
                icon: const Icon(Icons.store),
                label: const Text('I am a Vendor (Admin)', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () => _selectRole(context, ref, 'customer'),
                icon: const Icon(Icons.shopping_bag),
                label: const Text('I am a Customer', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
