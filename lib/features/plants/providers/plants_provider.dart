import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/plant_repository.dart';
import '../models/plant.dart';
import '../../auth/providers/user_provider.dart';

// Stream of all plants (for customers)
final allPlantsProvider = StreamProvider<List<Plant>>((ref) {
  return ref.watch(plantRepositoryProvider).getPlants();
});

// Stream of plants for the logged-in vendor
final vendorPlantsProvider = StreamProvider<List<Plant>>((ref) {
  final user = ref.watch(appUserProvider).value;
  if (user == null || user.role != 'vendor') {
    return Stream.value([]);
  }
  return ref.watch(plantRepositoryProvider).getPlantsByVendor(user.uid);
});
