import 'package:firebase_database/firebase_database.dart';
import 'dart:async';
import 'package:uuid/uuid.dart';
import '../models/game_session.dart';
import '../models/story_models.dart';
import '../utils/room_code_generator.dart';
import '../utils/constants.dart';

/// Manages game sessions and Firebase synchronization
class GameSessionManager {
  // Mock mode flag - set to true if Firebase is not initialized
  static bool useMock = true;
  
  final FirebaseDatabase _database = FirebaseDatabase.instance;
  final Uuid _uuid = const Uuid();
  
  String? _currentPlayerId;
  String? _currentRoomCode;
  String? _currentSessionId;
  
  // Mock data storage
  static final Map<String, GameSession> _mockSessions = {};
  static final Map<String, StreamController<GameSession>> _mockStreams = {};

  /// Get current player ID
  String get currentPlayerId {
    _currentPlayerId ??= _uuid.v4();
    return _currentPlayerId!;
  }

  /// Create a new game room
  Future<String> createRoom() async {
    final roomCode = RoomCodeGenerator.generate();
    final sessionId = _uuid.v4();
    
    final session = GameSession(
      roomCode: roomCode,
      sessionId: sessionId,
      hostId: currentPlayerId,
      currentSceneId: 'scene_01',
      sceneIndex: 0,
      status: SessionStatus.waiting,
      createdAt: DateTime.now(),
      hostRole: PlayerRole.fieldAgent, // Default for mock
    );

    if (useMock) {
      _mockSessions[roomCode] = session;
      _currentRoomCode = roomCode;
      _currentSessionId = sessionId;
      return roomCode;
    }

    // Save to Firebase
    try {
      final ref = _database.ref('${AppConstants.firebaseRoomsPath}/$roomCode');
      await ref.set(session.toJson());
      
      _currentRoomCode = roomCode;
      _currentSessionId = sessionId;
      return roomCode;
    } catch (e) {
      print('Firebase error: $e. Falling back to mock mode.');
      useMock = true;
      _mockSessions[roomCode] = session;
      _currentRoomCode = roomCode;
      _currentSessionId = sessionId;
      return roomCode;
    }
  }

  /// Join an existing room
  Future<bool> joinRoom(String roomCode) async {
    final formattedCode = RoomCodeGenerator.unformat(roomCode);
    
    if (!RoomCodeGenerator.isValid(formattedCode)) {
      throw Exception('Invalid room code format');
    }

    if (useMock) {
      if (!_mockSessions.containsKey(formattedCode)) {
        throw Exception('Room not found (Mock)');
      }
      
      final session = _mockSessions[formattedCode]!;
      if (session.joinerId != null) {
        throw Exception('Room is full');
      }
      
      final updatedSession = session.copyWith(
        joinerId: currentPlayerId,
        joinerRole: PlayerRole.handler, // Default for mock
        status: SessionStatus.ready,
      );
      
      _mockSessions[formattedCode] = updatedSession;
      _notifyMockStream(formattedCode, updatedSession);
      
      _currentRoomCode = formattedCode;
      _currentSessionId = session.sessionId;
      return true;
    }

    try {
      final ref = _database.ref('${AppConstants.firebaseRoomsPath}/$formattedCode');
      final snapshot = await ref.get();

      if (!snapshot.exists) {
        throw Exception('Room not found');
      }

      final sessionData = snapshot.value as Map<dynamic, dynamic>;
      final session = GameSession.fromJson(Map<String, dynamic>.from(sessionData));

      if (session.joinerId != null) {
        throw Exception('Room is full');
      }

      // Assign roles randomly
      final isFieldAgent = DateTime.now().millisecondsSinceEpoch % 2 == 0;
      
      // Update session with joiner
      final updatedSession = session.copyWith(
        joinerId: currentPlayerId,
        hostRole: isFieldAgent ? PlayerRole.handler : PlayerRole.fieldAgent,
        joinerRole: isFieldAgent ? PlayerRole.fieldAgent : PlayerRole.handler,
        status: SessionStatus.ready,
      );

      await ref.set(updatedSession.toJson());

      _currentRoomCode = formattedCode;
      _currentSessionId = session.sessionId;

      return true;
    } catch (e) {
      print('Firebase error: $e. Switching to mock mode.');
      useMock = true;
      // Can't join a real room in mock mode if it wasn't created in mock mode
      throw Exception('Cannot join room: Firebase unavailable');
    }
  }

  /// Listen to session updates
  Stream<GameSession> listenToSession(String roomCode) {
    if (useMock) {
      if (!_mockStreams.containsKey(roomCode)) {
        _mockStreams[roomCode] = StreamController<GameSession>.broadcast();
        // Emit current state immediately
        if (_mockSessions.containsKey(roomCode)) {
          Future.delayed(Duration.zero, () {
            _mockStreams[roomCode]?.add(_mockSessions[roomCode]!);
          });
        }
      }
      return _mockStreams[roomCode]!.stream;
    }

    final ref = _database.ref('${AppConstants.firebaseRoomsPath}/$roomCode');
    
    return ref.onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>;
      return GameSession.fromJson(Map<String, dynamic>.from(data));
    });
  }

  void _notifyMockStream(String roomCode, GameSession session) {
    if (_mockStreams.containsKey(roomCode)) {
      _mockStreams[roomCode]?.add(session);
    }
  }

  /// Submit a player's choice
  Future<void> submitChoice(String roomCode, String choiceId, bool isHost) async {
    if (useMock) {
      if (!_mockSessions.containsKey(roomCode)) return;
      
      final session = _mockSessions[roomCode]!;
      final updatedSession = isHost
          ? session.copyWith(hostChoice: choiceId)
          : session.copyWith(joinerChoice: choiceId);
          
      _mockSessions[roomCode] = updatedSession;
      _notifyMockStream(roomCode, updatedSession);
      return;
    }

    final ref = _database.ref('${AppConstants.firebaseRoomsPath}/$roomCode');
    final snapshot = await ref.get();

    if (!snapshot.exists) {
      throw Exception('Session not found');
    }

    final sessionData = snapshot.value as Map<dynamic, dynamic>;
    final session = GameSession.fromJson(Map<String, dynamic>.from(sessionData));

    // Update the appropriate choice field
    final updatedSession = isHost
        ? session.copyWith(hostChoice: choiceId)
        : session.copyWith(joinerChoice: choiceId);

    await ref.set(updatedSession.toJson());
  }

  /// Check if both players have made their choices
  Future<bool> areBothChoicesMade(String roomCode) async {
    if (useMock) {
      if (!_mockSessions.containsKey(roomCode)) return false;
      final session = _mockSessions[roomCode]!;
      return session.hostChoice != null && session.joinerChoice != null;
    }

    final ref = _database.ref('${AppConstants.firebaseRoomsPath}/$roomCode');
    final snapshot = await ref.get();

    if (!snapshot.exists) return false;

    final sessionData = snapshot.value as Map<dynamic, dynamic>;
    final session = GameSession.fromJson(Map<String, dynamic>.from(sessionData));

    return session.hostChoice != null && session.joinerChoice != null;
  }

  /// Advance to the next scene
  Future<void> advanceScene(String roomCode, String nextSceneId) async {
    if (useMock) {
      if (!_mockSessions.containsKey(roomCode)) return;
      
      final session = _mockSessions[roomCode]!;
      final updatedSession = session.copyWith(
        currentSceneId: nextSceneId,
        sceneIndex: session.sceneIndex + 1,
        hostChoice: null, // Reset choices
        joinerChoice: null,
        status: SessionStatus.playing,
      );
      
      _mockSessions[roomCode] = updatedSession;
      _notifyMockStream(roomCode, updatedSession);
      return;
    }

    final ref = _database.ref('${AppConstants.firebaseRoomsPath}/$roomCode');
    final snapshot = await ref.get();

    if (!snapshot.exists) {
      throw Exception('Session not found');
    }

    final sessionData = snapshot.value as Map<dynamic, dynamic>;
    final session = GameSession.fromJson(Map<String, dynamic>.from(sessionData));

    final updatedSession = session.copyWith(
      currentSceneId: nextSceneId,
      sceneIndex: session.sceneIndex + 1,
      hostChoice: null, // Reset choices
      joinerChoice: null,
      status: SessionStatus.playing,
    );

    await ref.set(updatedSession.toJson());
  }

  /// Mark session as completed
  Future<void> completeSession(String roomCode) async {
    if (useMock) {
      if (!_mockSessions.containsKey(roomCode)) return;
      
      final session = _mockSessions[roomCode]!;
      final updatedSession = session.copyWith(
        status: SessionStatus.completed,
      );
      
      _mockSessions[roomCode] = updatedSession;
      _notifyMockStream(roomCode, updatedSession);
      return;
    }

    final ref = _database.ref('${AppConstants.firebaseRoomsPath}/$roomCode');
    final snapshot = await ref.get();

    if (!snapshot.exists) return;

    final sessionData = snapshot.value as Map<dynamic, dynamic>;
    final session = GameSession.fromJson(Map<String, dynamic>.from(sessionData));

    final updatedSession = session.copyWith(
      status: SessionStatus.completed,
    );

    await ref.set(updatedSession.toJson());
  }

  /// Get current session
  Future<GameSession?> getCurrentSession(String roomCode) async {
    if (useMock) {
      return _mockSessions[roomCode];
    }

    final ref = _database.ref('${AppConstants.firebaseRoomsPath}/$roomCode');
    final snapshot = await ref.get();

    if (!snapshot.exists) return null;

    final sessionData = snapshot.value as Map<dynamic, dynamic>;
    return GameSession.fromJson(Map<String, dynamic>.from(sessionData));
  }

  /// Get player role
  PlayerRole? getPlayerRole(GameSession session) {
    if (session.hostId == currentPlayerId) {
      return session.hostRole;
    } else if (session.joinerId == currentPlayerId) {
      return session.joinerRole;
    }
    return null;
  }

  /// Check if current player is host
  bool isHost(GameSession session) {
    return session.hostId == currentPlayerId;
  }

  /// Delete a room
  Future<void> deleteRoom(String roomCode) async {
    if (useMock) {
      _mockSessions.remove(roomCode);
      _mockStreams[roomCode]?.close();
      _mockStreams.remove(roomCode);
      return;
    }

    final ref = _database.ref('${AppConstants.firebaseRoomsPath}/$roomCode');
    await ref.remove();
  }
}
