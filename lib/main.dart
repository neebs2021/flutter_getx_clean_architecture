import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/config/router_config.dart';
import 'package:getx_clean_arch_template/config/service_locator.dart';
import 'package:getx_clean_arch_template/core/constants/app_strings.dart';
import 'package:getx_clean_arch_template/theme/dark_theme.dart';
import 'package:getx_clean_arch_template/theme/light_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize service locator and dependencies
  await ServiceLocator.init();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      title: AppStrings.appName,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,
    );
  }
}
