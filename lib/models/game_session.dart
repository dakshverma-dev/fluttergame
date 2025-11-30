import 'package:json_annotation/json_annotation.dart';
import 'story_models.dart';

part 'game_session.g.dart';

/// Game session state
@JsonSerializable()
class GameSession {
  final String roomCode;
  final String sessionId;
  final String hostId;
  final String? joinerId;
  final PlayerRole? hostRole;
  final PlayerRole? joinerRole;
  final String currentSceneId;
  final int sceneIndex;
  final String? hostChoice;
  final String? joinerChoice;
  final SessionStatus status;
  final DateTime createdAt;
  final DateTime? startedAt;

  GameSession({
    required this.roomCode,
    required this.sessionId,
    required this.hostId,
    this.joinerId,
    this.hostRole,
    this.joinerRole,
    required this.currentSceneId,
    required this.sceneIndex,
    this.hostChoice,
    this.joinerChoice,
    required this.status,
    required this.createdAt,
    this.startedAt,
  });

  factory GameSession.fromJson(Map<String, dynamic> json) => _$GameSessionFromJson(json);
  Map<String, dynamic> toJson() => _$GameSessionToJson(this);

  GameSession copyWith({
    String? roomCode,
    String? sessionId,
    String? hostId,
    String? joinerId,
    PlayerRole? hostRole,
    PlayerRole? joinerRole,
    String? currentSceneId,
    int? sceneIndex,
    String? hostChoice,
    String? joinerChoice,
    SessionStatus? status,
    DateTime? createdAt,
    DateTime? startedAt,
  }) {
    return GameSession(
      roomCode: roomCode ?? this.roomCode,
      sessionId: sessionId ?? this.sessionId,
      hostId: hostId ?? this.hostId,
      joinerId: joinerId ?? this.joinerId,
      hostRole: hostRole ?? this.hostRole,
      joinerRole: joinerRole ?? this.joinerRole,
      currentSceneId: currentSceneId ?? this.currentSceneId,
      sceneIndex: sceneIndex ?? this.sceneIndex,
      hostChoice: hostChoice ?? this.hostChoice,
      joinerChoice: joinerChoice ?? this.joinerChoice,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt ?? this.startedAt,
    );
  }
}

/// Session status
enum SessionStatus {
  @JsonValue('waiting')
  waiting,
  @JsonValue('ready')
  ready,
  @JsonValue('playing')
  playing,
  @JsonValue('choosing')
  choosing,
  @JsonValue('completed')
  completed,
  @JsonValue('disconnected')
  disconnected,
}
