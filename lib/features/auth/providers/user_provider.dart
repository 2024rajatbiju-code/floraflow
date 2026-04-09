import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_provider.dart';
import '../repositories/user_repository.dart';
import '../models/app_user.dart';

final appUserProvider = FutureProvider<AppUser?>((ref) async {
  final authUser = ref.watch(authStateProvider).value;
  if (authUser == null) return null;

  return ref.watch(userRepositoryProvider).getUser(authUser.uid);
});
