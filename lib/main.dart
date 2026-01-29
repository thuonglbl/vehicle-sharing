import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'src/core/router.dart';
import 'src/core/theme.dart';
import 'src/data/repositories/mock_vehicle_repository.dart';
import 'src/data/providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Repository (Mock Data / Hive)
  final repository = MockVehicleRepository();
  await repository.init();

  runApp(
    ProviderScope(
      overrides: [
        vehicleRepositoryProvider.overrideWithValue(repository),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Vehicle Sharing',
      theme: AppTheme.lightTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
