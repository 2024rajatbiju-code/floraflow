import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../plants/providers/plants_provider.dart';
import '../../auth/providers/auth_provider.dart';

class VendorHomeScreen extends ConsumerWidget {
  const VendorHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plantsAsyncValue = ref.watch(vendorPlantsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.receipt_long),
            onPressed: () => context.push('/vendor-orders'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(authNotifierProvider.notifier).signOut();
            },
          )
        ],
      ),
      body: plantsAsyncValue.when(
        data: (plants) {
          if (plants.isEmpty) {
            return const Center(child: Text('No plants added yet. Tap + to add one.'));
          }
          return ListView.builder(
            itemCount: plants.length,
            itemBuilder: (context, index) {
              final plant = plants[index];
              return ListTile(
                leading: Image.network(plant.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
                title: Text(plant.name),
                subtitle: Text('\$${plant.price.toStringAsFixed(2)} | Stock: ${plant.stock}'),
                trailing: const Icon(Icons.chevron_right),
                // Tap to view/edit could be added later
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/add-plant'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
