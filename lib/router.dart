import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/auth/providers/user_provider.dart';
import 'features/auth/ui/login_screen.dart';
import 'features/auth/ui/signup_screen.dart';
import 'features/auth/ui/role_selection_screen.dart';
import 'features/plants/ui/plant_list_screen.dart';
import 'features/plants/ui/plant_detail_screen.dart';
import 'features/vendor/ui/vendor_home_screen.dart';
import 'features/vendor/ui/add_plant_screen.dart';
import 'features/vendor/ui/vendor_orders_screen.dart';
import 'features/plants/models/plant.dart';
import 'features/cart/ui/cart_screen.dart';
import 'features/orders/ui/orders_screen.dart';
import 'features/orders/ui/checkout_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);
  final appUserState = ref.watch(appUserProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      if (authState.isLoading || authState.hasError) return null;

      final isAuth = authState.value != null;
      final isLoggingIn = state.matchedLocation == '/login' || state.matchedLocation == '/signup';

      if (!isAuth && !isLoggingIn) return '/login';
      if (isAuth && appUserState.isLoading) return null;

      if (isAuth) {
        final appUser = appUserState.value;
        final needsRole = appUser == null;

        if (needsRole && state.matchedLocation != '/role-selection') {
          return '/role-selection';
        }
        if (!needsRole && (isLoggingIn || state.matchedLocation == '/role-selection')) {
          return '/home';
        }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/role-selection',
        builder: (context, state) => const RoleSelectionScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) {
          return Consumer(
            builder: (context, ref, _) {
              final user = ref.watch(appUserProvider).value;
              if (user?.role == 'vendor') {
                return const VendorHomeScreen();
              } else {
                return const PlantListScreen();
              }
            }
          );
        },
      ),
      GoRoute(
        path: '/add-plant',
        builder: (context, state) => const AddPlantScreen(),
      ),
      GoRoute(
        path: '/plant-detail',
        builder: (context, state) {
          final plant = state.extra as Plant;
          return PlantDetailScreen(plant: plant);
        },
      ),
      GoRoute(
        path: '/cart',
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: '/orders',
        builder: (context, state) => const CustomerOrdersScreen(),
      ),
      GoRoute(
        path: '/orders/checkout',
        builder: (context, state) => const CheckoutScreen(),
      ),
      GoRoute(
        path: '/vendor-orders',
        builder: (context, state) => const VendorOrdersScreen(),
      ),
    ],
  );
});
