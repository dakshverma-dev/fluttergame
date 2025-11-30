import 'package:json_annotation/json_annotation.dart';

part 'story_models.g.dart';

/// Player role in the game
enum PlayerRole {
  @JsonValue('field_agent')
  fieldAgent,
  @JsonValue('handler')
  handler,
}

/// Scene type
enum SceneType {
  @JsonValue('story')
  story,
  @JsonValue('decision')
  decision,
  @JsonValue('ending')
  ending,
}

/// Choice type - how players must align
enum ChoiceType {
  @JsonValue('unanimous')
  unanimous, // Both must pick same
  @JsonValue('complementary')
  complementary, // Different but compatible
  @JsonValue('independent')
  independent, // Either choice works
}

/// Outcome type
enum OutcomeType {
  @JsonValue('success')
  success,
  @JsonValue('partial')
  partial,
  @JsonValue('chaos')
  chaos,
}

/// Complete story chapter
@JsonSerializable()
class StoryChapter {
  final String chapterId;
  final String chapterTitle;
  final String chapterDescription;
  final List<StoryScene> scenes;

  StoryChapter({
    required this.chapterId,
    required this.chapterTitle,
    required this.chapterDescription,
    required this.scenes,
  });

  factory StoryChapter.fromJson(Map<String, dynamic> json) => _$StoryChapterFromJson(json);
  Map<String, dynamic> toJson() => _$StoryChapterToJson(this);
}

/// Individual scene in the story
@JsonSerializable()
class StoryScene {
  final String sceneId;
  final SceneType sceneType;
  final FieldAgentData fieldAgentData;
  final HandlerData handlerData;
  final SharedData sharedData;
  final List<Choice> choices;
  final SceneMetadata? metadata;

  StoryScene({
    required this.sceneId,
    required this.sceneType,
    required this.fieldAgentData,
    required this.handlerData,
    required this.sharedData,
    required this.choices,
    this.metadata,
  });

  factory StoryScene.fromJson(Map<String, dynamic> json) => _$StorySceneFromJson(json);
  Map<String, dynamic> toJson() => _$StorySceneToJson(this);
}

/// Data visible only to Field Agent (Player A)
@JsonSerializable()
class FieldAgentData {
  final String imageUrl;
  final String imageType;
  final List<ParallaxLayer>? parallaxLayers;
  final List<VisualHint>? visualHints;

  FieldAgentData({
    required this.imageUrl,
    required this.imageType,
    this.parallaxLayers,
    this.visualHints,
  });

  factory FieldAgentData.fromJson(Map<String, dynamic> json) => _$FieldAgentDataFromJson(json);
  Map<String, dynamic> toJson() => _$FieldAgentDataToJson(this);
}

/// Parallax layer for depth effect
@JsonSerializable()
class ParallaxLayer {
  final String url;
  final double depth;

  ParallaxLayer({required this.url, required this.depth});

  factory ParallaxLayer.fromJson(Map<String, dynamic> json) => _$ParallaxLayerFromJson(json);
  Map<String, dynamic> toJson() => _$ParallaxLayerToJson(this);
}

/// Visual hint for Field Agent choices
@JsonSerializable()
class VisualHint {
  final String choiceId;
  final String icon;
  final String color;

  VisualHint({
    required this.choiceId,
    required this.icon,
    required this.color,
  });

  factory VisualHint.fromJson(Map<String, dynamic> json) => _$VisualHintFromJson(json);
  Map<String, dynamic> toJson() => _$VisualHintToJson(this);
}

/// Data visible only to Handler (Player B)
@JsonSerializable()
class HandlerData {
  final String narrationText;
  final List<IntelDocument>? intelDocuments;
  final List<ChoiceDescription>? choiceDescriptions;

  HandlerData({
    required this.narrationText,
    this.intelDocuments,
    this.choiceDescriptions,
  });

  factory HandlerData.fromJson(Map<String, dynamic> json) => _$HandlerDataFromJson(json);
  Map<String, dynamic> toJson() => _$HandlerDataToJson(this);
}

/// Intel document for Handler
@JsonSerializable()
class IntelDocument {
  final String title;
  final String content;

  IntelDocument({required this.title, required this.content});

  factory IntelDocument.fromJson(Map<String, dynamic> json) => _$IntelDocumentFromJson(json);
  Map<String, dynamic> toJson() => _$IntelDocumentToJson(this);
}

/// Choice description for Handler
@JsonSerializable()
class ChoiceDescription {
  final String choiceId;
  final String description;

  ChoiceDescription({required this.choiceId, required this.description});

  factory ChoiceDescription.fromJson(Map<String, dynamic> json) => _$ChoiceDescriptionFromJson(json);
  Map<String, dynamic> toJson() => _$ChoiceDescriptionToJson(this);
}

/// Data both players receive
@JsonSerializable()
class SharedData {
  final String? narrationAudioUrl;
  final String? ambienceAudioUrl;
  final int? audioDuration;

  SharedData({
    this.narrationAudioUrl,
    this.ambienceAudioUrl,
    this.audioDuration,
  });

  factory SharedData.fromJson(Map<String, dynamic> json) => _$SharedDataFromJson(json);
  Map<String, dynamic> toJson() => _$SharedDataToJson(this);
}

/// Choice in a scene
@JsonSerializable()
class Choice {
  final String choiceId;
  final ChoiceType choiceType;
  final int timerDuration;
  final List<ChoiceOutcome> outcomes;
  final ChaosRoute? chaosRoute;

  Choice({
    required this.choiceId,
    required this.choiceType,
    required this.timerDuration,
    required this.outcomes,
    this.chaosRoute,
  });

  factory Choice.fromJson(Map<String, dynamic> json) => _$ChoiceFromJson(json);
  Map<String, dynamic> toJson() => _$ChoiceToJson(this);
}

/// Outcome based on player choices
@JsonSerializable()
class ChoiceOutcome {
  final String? fieldAgentChoice;
  final String? handlerChoice;
  final String nextSceneId;
  final OutcomeType outcomeType;

  ChoiceOutcome({
    this.fieldAgentChoice,
    this.handlerChoice,
    required this.nextSceneId,
    required this.outcomeType,
  });

  factory ChoiceOutcome.fromJson(Map<String, dynamic> json) => _$ChoiceOutcomeFromJson(json);
  Map<String, dynamic> toJson() => _$ChoiceOutcomeToJson(this);
}

/// Chaos route fallback
@JsonSerializable()
class ChaosRoute {
  final String nextSceneId;
  final String chaosNarration;

  ChaosRoute({
    required this.nextSceneId,
    required this.chaosNarration,
  });

  factory ChaosRoute.fromJson(Map<String, dynamic> json) => _$ChaosRouteFromJson(json);
  Map<String, dynamic> toJson() => _$ChaosRouteToJson(this);
}

/// Scene metadata
@JsonSerializable()
class SceneMetadata {
  final String? location;
  final String? timeOfDay;
  final String? mood;
  final bool? showAdAfter;

  SceneMetadata({
    this.location,
    this.timeOfDay,
    this.mood,
    this.showAdAfter,
  });

  factory SceneMetadata.fromJson(Map<String, dynamic> json) => _$SceneMetadataFromJson(json);
  Map<String, dynamic> toJson() => _$SceneMetadataToJson(this);
}
