import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:field_service/auth/role_dashboard_router.dart';
import 'package:field_service/Screens/Splashscreen/splash.dart';
import 'package:field_service/firebase_options.dart';
import 'package:field_service/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _showSplash = true;

  void _onSplashComplete() {
    if (mounted) {
      setState(() => _showSplash = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Field Service',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: _showSplash
          ? FluxLoadingScreen(onComplete: _onSplashComplete)
          : const AuthStateRouter(),
    );
  }
}
