import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_session.dart';
import '../models/story_models.dart';
import '../services/game_session_manager.dart';
import '../services/story_loader.dart';

/// Game session manager provider
final gameSessionManagerProvider = Provider<GameSessionManager>((ref) {
  return GameSessionManager();
});

/// Story loader provider
final storyLoaderProvider = Provider<StoryLoader>((ref) {
  return StoryLoader();
});

/// Current room code provider
final currentRoomCodeProvider = StateProvider<String?>((ref) => null);

/// Current player role provider
final currentPlayerRoleProvider = StateProvider<PlayerRole?>((ref) => null);

/// Is host provider
final isHostProvider = StateProvider<bool>((ref) => false);

/// Current chapter provider
final currentChapterProvider = StateProvider<String>((ref) => 'chapter_1');

/// Loaded chapter data provider
final loadedChapterProvider = FutureProvider<StoryChapter>((ref) async {
  final chapterId = ref.watch(currentChapterProvider);
  final storyLoader = ref.watch(storyLoaderProvider);
  return await storyLoader.loadChapter(chapterId);
});

/// Current scene provider
final currentSceneProvider = Provider<StoryScene?>((ref) {
  final chapterAsync = ref.watch(loadedChapterProvider);
  final sessionStream = ref.watch(gameSessionStreamProvider);

  return chapterAsync.when(
    data: (chapter) {
      return sessionStream.when(
        data: (session) {
          return chapter.scenes.firstWhere(
            (scene) => scene.sceneId == session.currentSceneId,
            orElse: () => chapter.scenes.first,
          );
        },
        loading: () => null,
        error: (_, __) => null,
      );
    },
    loading: () => null,
    error: (_, __) => null,
  );
});

/// Game session stream provider
final gameSessionStreamProvider = StreamProvider<GameSession>((ref) {
  final roomCode = ref.watch(currentRoomCodeProvider);
  if (roomCode == null) {
    return Stream.value(
      GameSession(
        roomCode: '',
        sessionId: '',
        hostId: '',
        currentSceneId: 'scene_01',
        sceneIndex: 0,
        status: SessionStatus.waiting,
        createdAt: DateTime.now(),
      ),
    );
  }

  final manager = ref.watch(gameSessionManagerProvider);
  return manager.listenToSession(roomCode);
});

/// Choice timer provider
final choiceTimerProvider = StateProvider<int>((ref) => 45);

/// Player choice provider
final playerChoiceProvider = StateProvider<String?>((ref) => null);
