import 'package:flutter/material.dart';

/// App-wide constants for Whispers in the Static
class AppConstants {
  // Colors - Noir/Cyberpunk Aesthetic
  static const Color deepBlack = Color(0xFF0A0A0A);
  static const Color richBlack = Color(0xFF121212);
  static const Color neonCyan = Color(0xFF00F0FF);
  static const Color neonMagenta = Color(0xFFFF00FF);
  static const Color neonYellow = Color(0xFFFFFF00);
  static const Color warningRed = Color(0xFFFF3366);
  static const Color successGreen = Color(0xFF00FF88);
  static const Color subtleGray = Color(0xFF2A2A2A);
  static const Color textGray = Color(0xFFB0B0B0);
  
  // Animation Durations
  static const Duration cinematicZoomDuration = Duration(seconds: 45);
  static const Duration typewriterCharDelay = Duration(milliseconds: 60);
  static const Duration sceneTransitionDuration = Duration(milliseconds: 800);
  static const Duration choiceTimerDuration = Duration(seconds: 45);
  
  // Cinematic Scene Settings
  static const double cinematicZoomMin = 1.0;
  static const double cinematicZoomMax = 1.15;
  static const double filmGrainOpacity = 0.12;
  
  // Firebase Paths
  static const String firebaseRoomsPath = 'game_rooms';
  static const String firebaseSessionsPath = 'sessions';
  
  // AdMob Unit IDs (Replace with your actual IDs)
  static const String adMobInterstitialAndroid = 'ca-app-pub-3940256099942544/1033173712'; // Test ID
  static const String adMobInterstitialIOS = 'ca-app-pub-3940256099942544/4411468910'; // Test ID
  
  // Ad Frequency
  static const int adFrequencyScenes = 3; // Show ad every 3 scenes
  
  // Room Code
  static const int roomCodeLength = 6;
  
  // Audio
  static const double ambienceVolume = 0.3;
  static const double narrationVolume = 0.8;
}
