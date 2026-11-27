import 'package:flutter/material.dart';
import 'package:flutter_run_tracker_app/screens/splash_screen_ui.dart';
import 'package:flutter_run_tracker_app/screens/home_screen_ui.dart';
import 'package:flutter_run_tracker_app/screens/add_run_ui.dart';
import 'package:flutter_run_tracker_app/core/supabase_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.init();
  runApp(const RunTrackerApp());
}

class RunTrackerApp extends StatelessWidget {
  const RunTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Run Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreenUi(),
        '/home': (context) => const HomeScreenUi(),
        '/add': (context) => const AddRunUi(),
      },
    );
  }
}
