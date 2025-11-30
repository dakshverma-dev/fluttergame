// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GameSession _$GameSessionFromJson(Map<String, dynamic> json) => GameSession(
      roomCode: json['roomCode'] as String,
      sessionId: json['sessionId'] as String,
      hostId: json['hostId'] as String,
      joinerId: json['joinerId'] as String?,
      hostRole: $enumDecodeNullable(_$PlayerRoleEnumMap, json['hostRole']),
      joinerRole: $enumDecodeNullable(_$PlayerRoleEnumMap, json['joinerRole']),
      currentSceneId: json['currentSceneId'] as String,
      sceneIndex: (json['sceneIndex'] as num).toInt(),
      hostChoice: json['hostChoice'] as String?,
      joinerChoice: json['joinerChoice'] as String?,
      status: $enumDecode(_$SessionStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
    );

Map<String, dynamic> _$GameSessionToJson(GameSession instance) =>
    <String, dynamic>{
      'roomCode': instance.roomCode,
      'sessionId': instance.sessionId,
      'hostId': instance.hostId,
      'joinerId': instance.joinerId,
      'hostRole': _$PlayerRoleEnumMap[instance.hostRole],
      'joinerRole': _$PlayerRoleEnumMap[instance.joinerRole],
      'currentSceneId': instance.currentSceneId,
      'sceneIndex': instance.sceneIndex,
      'hostChoice': instance.hostChoice,
      'joinerChoice': instance.joinerChoice,
      'status': _$SessionStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'startedAt': instance.startedAt?.toIso8601String(),
    };

const _$PlayerRoleEnumMap = {
  PlayerRole.fieldAgent: 'field_agent',
  PlayerRole.handler: 'handler',
};

const _$SessionStatusEnumMap = {
  SessionStatus.waiting: 'waiting',
  SessionStatus.ready: 'ready',
  SessionStatus.playing: 'playing',
  SessionStatus.choosing: 'choosing',
  SessionStatus.completed: 'completed',
  SessionStatus.disconnected: 'disconnected',
};
