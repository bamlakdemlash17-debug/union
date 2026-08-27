import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'services/auth_service.dart';
import 'services/notification_service.dart';
import 'screens/splash_screen.dart';
import 'utils/theme.dart';
import 'utils/constants.dart';

bool firebaseAvailable = false;

bool _hasRealFirebaseConfig() {
  try {
    final options = DefaultFirebaseOptions.currentPlatform;
    final apiKey = options.apiKey;
    // Detect placeholder values
    if (apiKey.startsWith('YOUR_') || apiKey.contains('PLACEHOLDER')) {
      return false;
    }
    return true;
  } catch (e) {
    return false;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (_hasRealFirebaseConfig()) {
    try {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
      await NotificationService().initialize();
      firebaseAvailable = true;
    } catch (e) {
      debugPrint('Firebase init failed, running in demo mode: $e');
      firebaseAvailable = false;
    }
  } else {
    debugPrint('Firebase not configured, running in demo mode');
    firebaseAvailable = false;
  }

  runApp(const UnionAcademyApp());
}

class UnionAcademyApp extends StatelessWidget {
  const UnionAcademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
      ],
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
      ),
    );
  }
}
