import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();

  factory AudioService() {
    return _instance;
  }

  AudioService._internal();

  final AudioPlayer _audioPlayer = AudioPlayer();
  static const String _prefCustomSoundPath = 'custom_sound_path';
  static const String _prefUseCustomSound = 'use_custom_sound';
  static const String _prefSoundVolume = 'sound_volume';

  /// Initialize audio player
  Future<void> initialize() async {
    try {
      print('✓ Audio service initialized');
    } catch (e) {
      print('✗ Error initializing audio service: $e');
    }
  }

  /// Play notification sound
  Future<void> playNotificationSound() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final useCustomSound = prefs.getBool(_prefUseCustomSound) ?? false;
      final customSoundPath = prefs.getString(_prefCustomSoundPath);
      final volume = prefs.getDouble(_prefSoundVolume) ?? 1.0;

      String soundSource = 'assets/sounds/adhan_default.mp3';

      // Use custom sound if selected and exists
      if (useCustomSound && customSoundPath != null && customSoundPath.isNotEmpty) {
        soundSource = customSoundPath;
        print('🔊 Playing custom sound: $customSoundPath');
      } else {
        print('🔊 Playing default Adhan sound');
      }

      // Set volume
      await _audioPlayer.setVolume(volume);

      // Play sound
      if (soundSource.startsWith('assets/')) {
        await _audioPlayer.setAsset(soundSource);
      } else {
        // Custom file from device storage
        await _audioPlayer.setFilePath(soundSource);
      }

      await _audioPlayer.play();
      print('✓ Notification sound playing');
    } catch (e) {
      print('✗ Error playing notification sound: $e');
    }
  }

  /// Stop playing sound
  Future<void> stopSound() async {
    try {
      await _audioPlayer.stop();
      print('✓ Sound stopped');
    } catch (e) {
      print('✗ Error stopping sound: $e');
    }
  }

  /// Set custom sound file path
  Future<void> setCustomSoundPath(String path) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefCustomSoundPath, path);
      print('✓ Custom sound path saved: $path');
    } catch (e) {
      print('✗ Error saving custom sound path: $e');
    }
  }

  /// Get current custom sound path
  Future<String?> getCustomSoundPath() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_prefCustomSoundPath);
    } catch (e) {
      print('✗ Error getting custom sound path: $e');
      return null;
    }
  }

  /// Toggle use custom sound
  Future<void> setUseCustomSound(bool useCustom) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_prefUseCustomSound, useCustom);
      print('✓ Use custom sound: $useCustom');
    } catch (e) {
      print('✗ Error setting use custom sound: $e');
    }
  }

  /// Get whether using custom sound
  Future<bool> isUsingCustomSound() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_prefUseCustomSound) ?? false;
    } catch (e) {
      print('✗ Error getting use custom sound: $e');
      return false;
    }
  }

  /// Set notification sound volume (0.0 - 1.0)
  Future<void> setSoundVolume(double volume) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final clampedVolume = volume.clamp(0.0, 1.0);
      await prefs.setDouble(_prefSoundVolume, clampedVolume);
      print('✓ Sound volume set to: $clampedVolume');
    } catch (e) {
      print('✗ Error setting sound volume: $e');
    }
  }

  /// Get current sound volume
  Future<double> getSoundVolume() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getDouble(_prefSoundVolume) ?? 1.0;
    } catch (e) {
      print('✗ Error getting sound volume: $e');
      return 1.0;
    }
  }

  /// Get all audio preferences
  Future<Map<String, dynamic>> getAudioSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return {
        'useCustomSound': prefs.getBool(_prefUseCustomSound) ?? false,
        'customSoundPath': prefs.getString(_prefCustomSoundPath),
        'soundVolume': prefs.getDouble(_prefSoundVolume) ?? 1.0,
      };
    } catch (e) {
      print('✗ Error getting audio settings: $e');
      return {
        'useCustomSound': false,
        'customSoundPath': null,
        'soundVolume': 1.0,
      };
    }
  }

  /// Dispose audio player
  Future<void> dispose() async {
    try {
      await _audioPlayer.dispose();
      print('✓ Audio service disposed');
    } catch (e) {
      print('✗ Error disposing audio service: $e');
    }
  }
}
