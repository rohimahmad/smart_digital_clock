import 'package:flutter/material.dart';
import 'package:file_selector/file_selector.dart';
import '../services/audio_service.dart';

class AudioProvider extends ChangeNotifier {
  final AudioService _audioService = AudioService();
  
  bool _useCustomSound = false;
  String? _customSoundPath;
  double _soundVolume = 1.0;
  bool _isPlayingTestSound = false;

  // Getters
  bool get useCustomSound => _useCustomSound;
  String? get customSoundPath => _customSoundPath;
  double get soundVolume => _soundVolume;
  bool get isPlayingTestSound => _isPlayingTestSound;

  // Initialize provider with saved settings
  Future<void> initialize() async {
    try {
      final settings = await _audioService.getAudioSettings();
      _useCustomSound = settings['useCustomSound'] ?? false;
      _customSoundPath = settings['customSoundPath'];
      _soundVolume = settings['soundVolume'] ?? 1.0;
      notifyListeners();
      print('✓ Audio provider initialized');
    } catch (e) {
      print('✗ Error initializing audio provider: $e');
    }
  }

  // Set custom sound
  Future<void> setCustomSoundPath(String path) async {
    try {
      await _audioService.setCustomSoundPath(path);
      _customSoundPath = path;
      _useCustomSound = true;
      await _audioService.setUseCustomSound(true);
      notifyListeners();
      print('✓ Custom sound path updated: $path');
    } catch (e) {
      print('✗ Error setting custom sound: $e');
    }
  }

  // Toggle use custom sound
  Future<void> toggleUseCustomSound(bool useCustom) async {
    try {
      await _audioService.setUseCustomSound(useCustom);
      _useCustomSound = useCustom;
      notifyListeners();
      print('✓ Use custom sound toggled: $useCustom');
    } catch (e) {
      print('✗ Error toggling custom sound: $e');
    }
  }

  // Set sound volume
  Future<void> setSoundVolume(double volume) async {
    try {
      await _audioService.setSoundVolume(volume);
      _soundVolume = volume;
      notifyListeners();
      print('✓ Sound volume updated: $volume');
    } catch (e) {
      print('✗ Error setting sound volume: $e');
    }
  }

  // Play test sound
  Future<void> playTestSound() async {
    try {
      _isPlayingTestSound = true;
      notifyListeners();
      
      await _audioService.playNotificationSound();
      
      // Stop sound after 5 seconds
      await Future.delayed(const Duration(seconds: 5));
      
      _isPlayingTestSound = false;
      notifyListeners();
      print('✓ Test sound played');
    } catch (e) {
      print('✗ Error playing test sound: $e');
      _isPlayingTestSound = false;
      notifyListeners();
    }
  }

  // Get current sound name for display
  String getCurrentSoundName() {
    if (_useCustomSound && _customSoundPath != null) {
      // Extract filename from path
      return _customSoundPath!.split('/').last;
    }
    return 'Default Adhan Sound';
  }

  // Pick audio file from device
  Future<bool> pickAudioFile() async {
    try {
      final XFile? file = await openFile(
        acceptedTypeGroups: <XTypeGroup>[
          const XTypeGroup(
            label: 'Audio',
            extensions: <String>['mp3', 'm4a', 'wav', 'aac', 'flac'],
          ),
        ],
      );
      
      if (file != null) {
        await setCustomSoundPath(file.path);
        return true;
      }
      return false;
    } catch (e) {
      print('✗ Error picking audio file: $e');
      return false;
    }
  }

  // Dispose resources
  @override
  void dispose() {
    _audioService.dispose();
    super.dispose();
  }
}
