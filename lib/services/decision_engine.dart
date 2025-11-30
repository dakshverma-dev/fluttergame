import '../models/story_models.dart';
import '../models/game_session.dart';
import 'story_loader.dart';

/// Decision engine to handle choice logic and determine outcomes
class DecisionEngine {
  final StoryLoader _storyLoader = StoryLoader();

  /// Determine the next scene based on player choices
  Future<String?> resolveChoices({
    required String chapterId,
    required String currentSceneId,
    required String? fieldAgentChoice,
    required String? handlerChoice,
    required ChoiceType choiceType,
  }) async {
    final scene = _storyLoader.getScene(chapterId, currentSceneId);
    if (scene == null || scene.choices.isEmpty) return null;

    final choice = scene.choices.first;

    // Handle timeout or missing choices
    if (fieldAgentChoice == null || handlerChoice == null) {
      return choice.chaosRoute?.nextSceneId;
    }

    // Find matching outcome based on choice type
    switch (choiceType) {
      case ChoiceType.unanimous:
        return _resolveUnanimous(choice, fieldAgentChoice, handlerChoice);
      
      case ChoiceType.complementary:
        return _resolveComplementary(choice, fieldAgentChoice, handlerChoice);
      
      case ChoiceType.independent:
        return _resolveIndependent(choice, fieldAgentChoice, handlerChoice);
    }
  }

  /// Resolve unanimous choice (both must pick same)
  String? _resolveUnanimous(
    Choice choice,
    String fieldAgentChoice,
    String handlerChoice,
  ) {
    if (fieldAgentChoice != handlerChoice) {
      // Disagreement - use chaos route
      return choice.chaosRoute?.nextSceneId;
    }

    // Find matching outcome
    for (final outcome in choice.outcomes) {
      if (outcome.fieldAgentChoice == fieldAgentChoice &&
          outcome.handlerChoice == handlerChoice) {
        return outcome.nextSceneId;
      }
    }

    return choice.chaosRoute?.nextSceneId;
  }

  /// Resolve complementary choice (different but compatible)
  String? _resolveComplementary(
    Choice choice,
    String fieldAgentChoice,
    String handlerChoice,
  ) {
    // Find matching outcome
    for (final outcome in choice.outcomes) {
      final fieldMatch = outcome.fieldAgentChoice == fieldAgentChoice;
      final handlerMatch = outcome.handlerChoice == handlerChoice;

      if (fieldMatch && handlerMatch) {
        return outcome.nextSceneId;
      }
    }

    // No match - use chaos route
    return choice.chaosRoute?.nextSceneId;
  }

  /// Resolve independent choice (either works)
  String? _resolveIndependent(
    Choice choice,
    String fieldAgentChoice,
    String handlerChoice,
  ) {
    // Try to find exact match first
    for (final outcome in choice.outcomes) {
      final fieldMatch = outcome.fieldAgentChoice == fieldAgentChoice;
      final handlerMatch = outcome.handlerChoice == handlerChoice;

      if (fieldMatch && handlerMatch) {
        return outcome.nextSceneId;
      }
    }

    // Try field agent choice
    for (final outcome in choice.outcomes) {
      if (outcome.fieldAgentChoice == fieldAgentChoice) {
        return outcome.nextSceneId;
      }
    }

    // Try handler choice
    for (final outcome in choice.outcomes) {
      if (outcome.handlerChoice == handlerChoice) {
        return outcome.nextSceneId;
      }
    }

    // Fallback to chaos route
    return choice.chaosRoute?.nextSceneId;
  }

  /// Get the outcome type for the resolved choice
  OutcomeType getOutcomeType({
    required String chapterId,
    required String currentSceneId,
    required String? fieldAgentChoice,
    required String? handlerChoice,
  }) {
    final scene = _storyLoader.getScene(chapterId, currentSceneId);
    if (scene == null || scene.choices.isEmpty) {
      return OutcomeType.chaos;
    }

    final choice = scene.choices.first;

    if (fieldAgentChoice == null || handlerChoice == null) {
      return OutcomeType.chaos;
    }

    // Find matching outcome
    for (final outcome in choice.outcomes) {
      final fieldMatch = outcome.fieldAgentChoice == null ||
          outcome.fieldAgentChoice == fieldAgentChoice;
      final handlerMatch = outcome.handlerChoice == null ||
          outcome.handlerChoice == handlerChoice;

      if (fieldMatch && handlerMatch) {
        return outcome.outcomeType;
      }
    }

    return OutcomeType.chaos;
  }

  /// Check if a scene is an ending
  bool isEnding(String chapterId, String sceneId) {
    final scene = _storyLoader.getScene(chapterId, sceneId);
    return scene?.sceneType == SceneType.ending;
  }

  /// Get chaos narration text
  String? getChaosNarration(String chapterId, String sceneId) {
    final scene = _storyLoader.getScene(chapterId, sceneId);
    if (scene == null || scene.choices.isEmpty) return null;
    
    return scene.choices.first.chaosRoute?.chaosNarration;
  }
}
