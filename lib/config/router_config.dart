import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/config/routes_constants.dart';
import 'package:getx_clean_arch_template/features/home/presentation/pages/home_page.dart';
import 'package:go_router/go_router.dart';

/// Router configuration
final appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [GoRoute(path: AppRoutes.home, builder: (context, state) => const HomePage())],
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text('Route not found: ${state.uri}'))),
);
