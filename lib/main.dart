import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'config/theme.dart';
import 'services/audio_service.dart';
import 'services/ad_service.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase (commented out for initial testing)
  // TODO: Add firebase_options.dart and uncomment
  // await Firebase.initializeApp();
  
  // Initialize services (commented out for initial testing)
  // await AudioService().initialize();
  // await AdService().initialize();
  
  runApp(
    const ProviderScope(
      child: WhispersInTheStaticApp(),
    ),
  );
}

class WhispersInTheStaticApp extends StatelessWidget {
  const WhispersInTheStaticApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Whispers in the Static',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
