import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/plant.dart';
import '../../cart/providers/cart_provider.dart';

class PlantDetailScreen extends ConsumerWidget {
  final Plant plant;
  const PlantDetailScreen({super.key, required this.plant});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text(plant.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(plant.imageUrl, height: 300, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(plant.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      Text('\$${plant.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Chip(label: Text(plant.category)),
                  const SizedBox(height: 16),
                  const Text('Care Instructions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ListTile(
                    leading: const Icon(Icons.water_drop, color: Colors.blue),
                    title: const Text('Watering'),
                    subtitle: Text(plant.careInstructions['Watering'] ?? 'Not specified'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.wb_sunny, color: Colors.orange),
                    title: const Text('Sunlight'),
                    subtitle: Text(plant.careInstructions['Light'] ?? 'Not specified'),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        ref.read(cartProvider.notifier).addPlant(plant);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${plant.name} added to cart!')));
                      },
                      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                      child: const Text('Add to Cart', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
