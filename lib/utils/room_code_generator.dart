import 'dart:math';
import '../utils/constants.dart';

/// Utility to generate unique room codes
class RoomCodeGenerator {
  static final Random _random = Random();

  /// Generate a random 6-digit room code
  static String generate() {
    final code = _random.nextInt(900000) + 100000; // 100000 to 999999
    return code.toString();
  }

  /// Validate a room code format
  static bool isValid(String code) {
    if (code.length != AppConstants.roomCodeLength) return false;
    return int.tryParse(code) != null;
  }

  /// Format a room code for display (e.g., "123-456")
  static String format(String code) {
    if (code.length != 6) return code;
    return '${code.substring(0, 3)}-${code.substring(3)}';
  }

  /// Remove formatting from a room code
  static String unformat(String code) {
    return code.replaceAll('-', '').replaceAll(' ', '');
  }
}
