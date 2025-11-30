import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/story_models.dart';

/// Service to load and manage story data from JSON
class StoryLoader {
  static final StoryLoader _instance = StoryLoader._internal();
  factory StoryLoader() => _instance;
  StoryLoader._internal();

  final Map<String, StoryChapter> _cachedChapters = {};

  /// Load a chapter from assets
  Future<StoryChapter> loadChapter(String chapterId) async {
    // Check cache first
    if (_cachedChapters.containsKey(chapterId)) {
      return _cachedChapters[chapterId]!;
    }

    try {
      // Load JSON from assets
      final jsonString = await rootBundle.loadString(
        'assets/stories/$chapterId.json',
      );
      
      final jsonData = json.decode(jsonString) as Map<String, dynamic>;
      final chapter = StoryChapter.fromJson(jsonData);

      // Validate chapter structure
      _validateChapter(chapter);

      // Cache the chapter
      _cachedChapters[chapterId] = chapter;

      return chapter;
    } catch (e) {
      throw Exception('Failed to load chapter $chapterId: $e');
    }
  }

  /// Get a specific scene from a loaded chapter
  StoryScene? getScene(String chapterId, String sceneId) {
    final chapter = _cachedChapters[chapterId];
    if (chapter == null) return null;

    try {
      return chapter.scenes.firstWhere((scene) => scene.sceneId == sceneId);
    } catch (e) {
      return null;
    }
  }

  /// Get the next scene based on player choices
  StoryScene? getNextScene({
    required String chapterId,
    required String currentSceneId,
    required String fieldAgentChoice,
    required String handlerChoice,
  }) {
    final currentScene = getScene(chapterId, currentSceneId);
    if (currentScene == null || currentScene.choices.isEmpty) return null;

    final choice = currentScene.choices.first;

    // Find matching outcome
    for (final outcome in choice.outcomes) {
      final fieldMatch = outcome.fieldAgentChoice == null ||
          outcome.fieldAgentChoice == fieldAgentChoice;
      final handlerMatch = outcome.handlerChoice == null ||
          outcome.handlerChoice == handlerChoice;

      if (fieldMatch && handlerMatch) {
        return getScene(chapterId, outcome.nextSceneId);
      }
    }

    // No match found, use chaos route
    if (choice.chaosRoute != null) {
      return getScene(chapterId, choice.chaosRoute!.nextSceneId);
    }

    return null;
  }

  /// Validate chapter structure
  void _validateChapter(StoryChapter chapter) {
    if (chapter.scenes.isEmpty) {
      throw Exception('Chapter ${chapter.chapterId} has no scenes');
    }

    // Validate scene IDs are unique
    final sceneIds = chapter.scenes.map((s) => s.sceneId).toSet();
    if (sceneIds.length != chapter.scenes.length) {
      throw Exception('Chapter ${chapter.chapterId} has duplicate scene IDs');
    }

    // Validate scene references
    for (final scene in chapter.scenes) {
      for (final choice in scene.choices) {
        for (final outcome in choice.outcomes) {
          if (!sceneIds.contains(outcome.nextSceneId)) {
            throw Exception(
              'Scene ${scene.sceneId} references non-existent scene ${outcome.nextSceneId}',
            );
          }
        }
        
        if (choice.chaosRoute != null &&
            !sceneIds.contains(choice.chaosRoute!.nextSceneId)) {
          throw Exception(
            'Scene ${scene.sceneId} chaos route references non-existent scene ${choice.chaosRoute!.nextSceneId}',
          );
        }
      }
    }
  }

  /// Clear cache
  void clearCache() {
    _cachedChapters.clear();
  }

  /// Preload a chapter
  Future<void> preloadChapter(String chapterId) async {
    await loadChapter(chapterId);
  }
}
