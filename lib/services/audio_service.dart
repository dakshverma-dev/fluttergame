import 'package:audioplayers/audioplayers.dart';
import '../utils/constants.dart';

/// Service to manage audio playback (narration and ambience)
class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _narrationPlayer = AudioPlayer();
  final AudioPlayer _ambiencePlayer = AudioPlayer();

  bool _isNarrationPlaying = false;
  bool _isAmbiencePlaying = false;

  /// Initialize audio players
  Future<void> initialize() async {
    await _narrationPlayer.setVolume(AppConstants.narrationVolume);
    await _ambiencePlayer.setVolume(AppConstants.ambienceVolume);
    await _ambiencePlayer.setReleaseMode(ReleaseMode.loop);
  }

  /// Play narration audio
  Future<void> playNarration(String audioUrl, {bool isAsset = true}) async {
    try {
      await _narrationPlayer.stop();
      
      if (isAsset) {
        await _narrationPlayer.play(AssetSource(audioUrl));
      } else {
        await _narrationPlayer.play(UrlSource(audioUrl));
      }
      
      _isNarrationPlaying = true;

      // Duck ambience when narration plays
      if (_isAmbiencePlaying) {
        await _ambiencePlayer.setVolume(AppConstants.ambienceVolume * 0.3);
      }
    } catch (e) {
      print('Error playing narration: $e');
    }
  }

  /// Play background ambience
  Future<void> playAmbience(String audioUrl, {bool isAsset = true}) async {
    try {
      await _ambiencePlayer.stop();
      
      if (isAsset) {
        await _ambiencePlayer.play(AssetSource(audioUrl));
      } else {
        await _ambiencePlayer.play(UrlSource(audioUrl));
      }
      
      _isAmbiencePlaying = true;
    } catch (e) {
      print('Error playing ambience: $e');
    }
  }

  /// Pause narration
  Future<void> pauseNarration() async {
    await _narrationPlayer.pause();
    _isNarrationPlaying = false;
  }

  /// Resume narration
  Future<void> resumeNarration() async {
    await _narrationPlayer.resume();
    _isNarrationPlaying = true;
    
    // Duck ambience again
    if (_isAmbiencePlaying) {
      await _ambiencePlayer.setVolume(AppConstants.ambienceVolume * 0.3);
    }
  }

  /// Stop narration
  Future<void> stopNarration() async {
    await _narrationPlayer.stop();
    _isNarrationPlaying = false;
    
    // Restore ambience volume
    if (_isAmbiencePlaying) {
      await _ambiencePlayer.setVolume(AppConstants.ambienceVolume);
    }
  }

  /// Stop ambience
  Future<void> stopAmbience() async {
    await _ambiencePlayer.stop();
    _isAmbiencePlaying = false;
  }

  /// Stop all audio
  Future<void> stopAll() async {
    await stopNarration();
    await stopAmbience();
  }

  /// Get narration player state
  Stream<PlayerState> get narrationState => _narrationPlayer.onPlayerStateChanged;

  /// Get narration position
  Stream<Duration> get narrationPosition => _narrationPlayer.onPositionChanged;

  /// Get narration duration
  Future<Duration?> get narrationDuration => _narrationPlayer.getDuration();

  /// Set narration volume
  Future<void> setNarrationVolume(double volume) async {
    await _narrationPlayer.setVolume(volume);
  }

  /// Set ambience volume
  Future<void> setAmbienceVolume(double volume) async {
    await _ambiencePlayer.setVolume(volume);
  }

  /// Check if narration is playing
  bool get isNarrationPlaying => _isNarrationPlaying;

  /// Check if ambience is playing
  bool get isAmbiencePlaying => _isAmbiencePlaying;

  /// Dispose audio players
  void dispose() {
    _narrationPlayer.dispose();
    _ambiencePlayer.dispose();
  }
}
