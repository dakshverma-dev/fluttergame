// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoryChapter _$StoryChapterFromJson(Map<String, dynamic> json) => StoryChapter(
      chapterId: json['chapterId'] as String,
      chapterTitle: json['chapterTitle'] as String,
      chapterDescription: json['chapterDescription'] as String,
      scenes: (json['scenes'] as List<dynamic>)
          .map((e) => StoryScene.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StoryChapterToJson(StoryChapter instance) =>
    <String, dynamic>{
      'chapterId': instance.chapterId,
      'chapterTitle': instance.chapterTitle,
      'chapterDescription': instance.chapterDescription,
      'scenes': instance.scenes,
    };

StoryScene _$StorySceneFromJson(Map<String, dynamic> json) => StoryScene(
      sceneId: json['sceneId'] as String,
      sceneType: $enumDecode(_$SceneTypeEnumMap, json['sceneType']),
      fieldAgentData: FieldAgentData.fromJson(
          json['fieldAgentData'] as Map<String, dynamic>),
      handlerData:
          HandlerData.fromJson(json['handlerData'] as Map<String, dynamic>),
      sharedData:
          SharedData.fromJson(json['sharedData'] as Map<String, dynamic>),
      choices: (json['choices'] as List<dynamic>)
          .map((e) => Choice.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] == null
          ? null
          : SceneMetadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StorySceneToJson(StoryScene instance) =>
    <String, dynamic>{
      'sceneId': instance.sceneId,
      'sceneType': _$SceneTypeEnumMap[instance.sceneType]!,
      'fieldAgentData': instance.fieldAgentData,
      'handlerData': instance.handlerData,
      'sharedData': instance.sharedData,
      'choices': instance.choices,
      'metadata': instance.metadata,
    };

const _$SceneTypeEnumMap = {
  SceneType.story: 'story',
  SceneType.decision: 'decision',
  SceneType.ending: 'ending',
};

FieldAgentData _$FieldAgentDataFromJson(Map<String, dynamic> json) =>
    FieldAgentData(
      imageUrl: json['imageUrl'] as String,
      imageType: json['imageType'] as String,
      parallaxLayers: (json['parallaxLayers'] as List<dynamic>?)
          ?.map((e) => ParallaxLayer.fromJson(e as Map<String, dynamic>))
          .toList(),
      visualHints: (json['visualHints'] as List<dynamic>?)
          ?.map((e) => VisualHint.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FieldAgentDataToJson(FieldAgentData instance) =>
    <String, dynamic>{
      'imageUrl': instance.imageUrl,
      'imageType': instance.imageType,
      'parallaxLayers': instance.parallaxLayers,
      'visualHints': instance.visualHints,
    };

ParallaxLayer _$ParallaxLayerFromJson(Map<String, dynamic> json) =>
    ParallaxLayer(
      url: json['url'] as String,
      depth: (json['depth'] as num).toDouble(),
    );

Map<String, dynamic> _$ParallaxLayerToJson(ParallaxLayer instance) =>
    <String, dynamic>{
      'url': instance.url,
      'depth': instance.depth,
    };

VisualHint _$VisualHintFromJson(Map<String, dynamic> json) => VisualHint(
      choiceId: json['choiceId'] as String,
      icon: json['icon'] as String,
      color: json['color'] as String,
    );

Map<String, dynamic> _$VisualHintToJson(VisualHint instance) =>
    <String, dynamic>{
      'choiceId': instance.choiceId,
      'icon': instance.icon,
      'color': instance.color,
    };

HandlerData _$HandlerDataFromJson(Map<String, dynamic> json) => HandlerData(
      narrationText: json['narrationText'] as String,
      intelDocuments: (json['intelDocuments'] as List<dynamic>?)
          ?.map((e) => IntelDocument.fromJson(e as Map<String, dynamic>))
          .toList(),
      choiceDescriptions: (json['choiceDescriptions'] as List<dynamic>?)
          ?.map((e) => ChoiceDescription.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HandlerDataToJson(HandlerData instance) =>
    <String, dynamic>{
      'narrationText': instance.narrationText,
      'intelDocuments': instance.intelDocuments,
      'choiceDescriptions': instance.choiceDescriptions,
    };

IntelDocument _$IntelDocumentFromJson(Map<String, dynamic> json) =>
    IntelDocument(
      title: json['title'] as String,
      content: json['content'] as String,
    );

Map<String, dynamic> _$IntelDocumentToJson(IntelDocument instance) =>
    <String, dynamic>{
      'title': instance.title,
      'content': instance.content,
    };

ChoiceDescription _$ChoiceDescriptionFromJson(Map<String, dynamic> json) =>
    ChoiceDescription(
      choiceId: json['choiceId'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$ChoiceDescriptionToJson(ChoiceDescription instance) =>
    <String, dynamic>{
      'choiceId': instance.choiceId,
      'description': instance.description,
    };

SharedData _$SharedDataFromJson(Map<String, dynamic> json) => SharedData(
      narrationAudioUrl: json['narrationAudioUrl'] as String?,
      ambienceAudioUrl: json['ambienceAudioUrl'] as String?,
      audioDuration: (json['audioDuration'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SharedDataToJson(SharedData instance) =>
    <String, dynamic>{
      'narrationAudioUrl': instance.narrationAudioUrl,
      'ambienceAudioUrl': instance.ambienceAudioUrl,
      'audioDuration': instance.audioDuration,
    };

Choice _$ChoiceFromJson(Map<String, dynamic> json) => Choice(
      choiceId: json['choiceId'] as String,
      choiceType: $enumDecode(_$ChoiceTypeEnumMap, json['choiceType']),
      timerDuration: (json['timerDuration'] as num).toInt(),
      outcomes: (json['outcomes'] as List<dynamic>)
          .map((e) => ChoiceOutcome.fromJson(e as Map<String, dynamic>))
          .toList(),
      chaosRoute: json['chaosRoute'] == null
          ? null
          : ChaosRoute.fromJson(json['chaosRoute'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChoiceToJson(Choice instance) => <String, dynamic>{
      'choiceId': instance.choiceId,
      'choiceType': _$ChoiceTypeEnumMap[instance.choiceType]!,
      'timerDuration': instance.timerDuration,
      'outcomes': instance.outcomes,
      'chaosRoute': instance.chaosRoute,
    };

const _$ChoiceTypeEnumMap = {
  ChoiceType.unanimous: 'unanimous',
  ChoiceType.complementary: 'complementary',
  ChoiceType.independent: 'independent',
};

ChoiceOutcome _$ChoiceOutcomeFromJson(Map<String, dynamic> json) =>
    ChoiceOutcome(
      fieldAgentChoice: json['fieldAgentChoice'] as String?,
      handlerChoice: json['handlerChoice'] as String?,
      nextSceneId: json['nextSceneId'] as String,
      outcomeType: $enumDecode(_$OutcomeTypeEnumMap, json['outcomeType']),
    );

Map<String, dynamic> _$ChoiceOutcomeToJson(ChoiceOutcome instance) =>
    <String, dynamic>{
      'fieldAgentChoice': instance.fieldAgentChoice,
      'handlerChoice': instance.handlerChoice,
      'nextSceneId': instance.nextSceneId,
      'outcomeType': _$OutcomeTypeEnumMap[instance.outcomeType]!,
    };

const _$OutcomeTypeEnumMap = {
  OutcomeType.success: 'success',
  OutcomeType.partial: 'partial',
  OutcomeType.chaos: 'chaos',
};

ChaosRoute _$ChaosRouteFromJson(Map<String, dynamic> json) => ChaosRoute(
      nextSceneId: json['nextSceneId'] as String,
      chaosNarration: json['chaosNarration'] as String,
    );

Map<String, dynamic> _$ChaosRouteToJson(ChaosRoute instance) =>
    <String, dynamic>{
      'nextSceneId': instance.nextSceneId,
      'chaosNarration': instance.chaosNarration,
    };

SceneMetadata _$SceneMetadataFromJson(Map<String, dynamic> json) =>
    SceneMetadata(
      location: json['location'] as String?,
      timeOfDay: json['timeOfDay'] as String?,
      mood: json['mood'] as String?,
      showAdAfter: json['showAdAfter'] as bool?,
    );

Map<String, dynamic> _$SceneMetadataToJson(SceneMetadata instance) =>
    <String, dynamic>{
      'location': instance.location,
      'timeOfDay': instance.timeOfDay,
      'mood': instance.mood,
      'showAdAfter': instance.showAdAfter,
    };
