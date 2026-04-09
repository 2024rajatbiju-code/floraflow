import 'package:cloud_firestore/cloud_firestore.dart';
import '../features/plants/models/plant.dart';
import 'package:flutter/foundation.dart';

Future<void> seedLocalPlants() async {
  final firestore = FirebaseFirestore.instance;
  final plantsRef = firestore.collection('plants');

  // First, let's check if we already seeded to avoid duplicates.
  final existing = await plantsRef.where('vendorId', isEqualTo: 'seed_vendor_123').limit(1).get();
  if (existing.docs.isNotEmpty) {
    debugPrint("Database already seeded with default plants!");
    return;
  }

  final vendorId = 'seed_vendor_123';
  
  final seeds = [
    {
      'name': 'Tulsi (Holy Basil)',
      'price': 150.0,
      'stock': 50,
      'category': 'Medicinal',
      'careInstructions': {'Watering': 'Daily', 'Light': 'Full Sun'},
      'imageUrl': 'https://images.unsplash.com/photo-1507204965158-94fbdb99320e?auto=format&fit=crop&w=500&q=80'
    },
    {
      'name': 'Rose (Desi Gulab)',
      'price': 250.0,
      'stock': 30,
      'category': 'Flowering',
      'careInstructions': {'Watering': 'Moderate', 'Light': 'Direct Sunlight'},
      'imageUrl': 'https://images.unsplash.com/photo-1496062031456-07b8f162a322?auto=format&fit=crop&w=500&q=80' // Rose
    },
    {
      'name': 'Mogra (Jasmine)',
      'price': 200.0,
      'stock': 40,
      'category': 'Flowering',
      'careInstructions': {'Watering': 'Moderate', 'Light': 'Partial Shade'},
      'imageUrl': 'https://images.unsplash.com/photo-1543329973-1964f4ec8ec2?auto=format&fit=crop&w=500&q=80' // Jasmine/White flower
    },
    {
      'name': 'Aloe Vera',
      'price': 180.0,
      'stock': 60,
      'category': 'Succulent',
      'careInstructions': {'Watering': 'Low', 'Light': 'Bright Indirect'},
      'imageUrl': 'https://images.unsplash.com/photo-1596547609652-9cb5d8d8fc05?auto=format&fit=crop&w=500&q=80' // Aloe Vera
    },
    {
      'name': 'Money Plant (Pothos)',
      'price': 120.0,
      'stock': 100,
      'category': 'Indoor',
      'careInstructions': {'Watering': 'Moderate', 'Light': 'Low to Bright Indirect'},
      'imageUrl': 'https://images.unsplash.com/photo-1614594975525-e45190c55d40?auto=format&fit=crop&w=500&q=80' // Pothos/Money Plant
    },
    {
      'name': 'Hibiscus (Gudhal)',
      'price': 220.0,
      'stock': 25,
      'category': 'Flowering',
      'careInstructions': {'Watering': 'High', 'Light': 'Full Sun'},
      'imageUrl': 'https://images.unsplash.com/photo-1549419131-7292276cb056?auto=format&fit=crop&w=500&q=80' // Hibiscus
    },
    {
      'name': 'Neem Plant',
      'price': 300.0,
      'stock': 20,
      'category': 'Medicinal',
      'careInstructions': {'Watering': 'Moderate', 'Light': 'Full Sun'},
      'imageUrl': 'https://images.unsplash.com/photo-1611073898864-1da2ce6a0ca9?auto=format&fit=crop&w=500&q=80' // Neem leaves
    },
    {
      'name': 'Curry Leaves (Kadi Patta)',
      'price': 150.0,
      'stock': 45,
      'category': 'Herb',
      'careInstructions': {'Watering': 'Moderate', 'Light': 'Full Sun to Partial Shade'},
      'imageUrl': 'https://images.unsplash.com/photo-1596040033229-a9821ebd058d?auto=format&fit=crop&w=500&q=80' // Mint/Herb
    },
    {
      'name': 'Spider Plant',
      'price': 200.0,
      'stock': 35,
      'category': 'Indoor',
      'careInstructions': {'Watering': 'Moderate', 'Light': 'Bright Indirect'},
      'imageUrl': 'https://images.unsplash.com/photo-1618220179428-22790b46a011?auto=format&fit=crop&w=500&q=80' // Houseplant
    },
    {
      'name': 'Snake Plant',
      'price': 350.0,
      'stock': 15,
      'category': 'Indoor',
      'careInstructions': {'Watering': 'Low', 'Light': 'Low to Bright Indirect'},
      'imageUrl': 'https://images.unsplash.com/photo-1593482892290-f54927abae98?auto=format&fit=crop&w=500&q=80' // Snake plant
    },
    {
      'name': 'Areca Palm',
      'price': 500.0,
      'stock': 10,
      'category': 'Indoor',
      'careInstructions': {'Watering': 'Moderate', 'Light': 'Bright Indirect'},
      'imageUrl': 'https://images.unsplash.com/photo-1600411833196-d477bb0b8535?auto=format&fit=crop&w=500&q=80' // Palm
    },
    {
      'name': 'Marigold (Genda)',
      'price': 80.0,
      'stock': 80,
      'category': 'Flowering',
      'careInstructions': {'Watering': 'Moderate', 'Light': 'Full Sun'},
      'imageUrl': 'https://images.unsplash.com/photo-1502082553048-f009c37129b9?auto=format&fit=crop&w=500&q=80' // Marigold
    },
    {
      'name': 'Mint (Pudina)',
      'price': 60.0,
      'stock': 100,
      'category': 'Herb',
      'careInstructions': {'Watering': 'High', 'Light': 'Partial Shade'},
      'imageUrl': 'https://images.unsplash.com/photo-1600271886742-f049cd451bba?auto=format&fit=crop&w=500&q=80' // Mint
    },
    {
      'name': 'Lemongrass',
      'price': 110.0,
      'stock': 40,
      'category': 'Herb',
      'careInstructions': {'Watering': 'Moderate', 'Light': 'Full Sun'},
      'imageUrl': 'https://images.unsplash.com/photo-1582283186846-9f8df565017e?auto=format&fit=crop&w=500&q=80' // Grass/Lemongrass
    },
    {
      'name': 'Lucky Bamboo',
      'price': 250.0,
      'stock': 50,
      'category': 'Indoor',
      'careInstructions': {'Watering': 'Low (Change water weekly)', 'Light': 'Low to Moderate Indirect'},
      'imageUrl': 'https://images.unsplash.com/photo-1596781498687-73d74bf03a94?auto=format&fit=crop&w=500&q=80' // Bamboo
    }
  ];

  // Using a batch helps write them efficiently
  final batch = firestore.batch();
  for (final data in seeds) {
    final docRef = plantsRef.doc();
    final plant = Plant(
      id: docRef.id,
      vendorId: vendorId,
      name: data['name'] as String,
      price: data['price'] as double,
      stock: data['stock'] as int,
      category: data['category'] as String,
      careInstructions: data['careInstructions'] as Map<String, String>,
      imageUrl: data['imageUrl'] as String,
      createdAt: DateTime.now(),
    );
    batch.set(docRef, plant.toMap());
  }

  await batch.commit();
  debugPrint("Seeded 15 local plants successfully!");
}
