import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/constants.dart';
import '../models/story_models.dart';
import '../providers/game_providers.dart';
import '../widgets/cinematic_scene.dart';
import '../widgets/typewriter_text.dart';

/// Main game screen with role-based UI
/// Shows different content for Field Agent vs Handler
class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  @override
  void initState() {
    super.initState();
    // TODO: Initialize audio playback
    // TODO: Load first scene
  }

  @override
  Widget build(BuildContext context) {
    final playerRole = ref.watch(currentPlayerRoleProvider);
    final currentScene = ref.watch(currentSceneProvider);

    if (currentScene == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      body: playerRole == PlayerRole.fieldAgent
          ? _buildFieldAgentView(currentScene)
          : _buildHandlerView(currentScene),
    );
  }

  /// Field Agent view - sees images, no text
  Widget _buildFieldAgentView(StoryScene scene) {
    return Stack(
      children: [
        // Full-screen cinematic image
        CinematicScene(
          imageUrl: scene.fieldAgentData.imageUrl,
          isAsset: true,
        ),
        
        // Overlay controls
        SafeArea(
          child: Column(
            children: [
              // Top bar with partner status
              _buildTopBar(),
              
              const Spacer(),
              
              // Choice interface (when active)
              if (scene.choices.isNotEmpty)
                _buildFieldAgentChoices(scene),
            ],
          ),
        ),
      ],
    );
  }

  /// Handler view - sees text, no images
  Widget _buildHandlerView(StoryScene scene) {
    return Container(
      color: AppConstants.deepBlack,
      child: SafeArea(
        child: Column(
          children: [
            // Top bar
            _buildTopBar(),
            
            // Narration text
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Location/time metadata
                    if (scene.metadata?.location != null)
                      Text(
                        '${scene.metadata!.location} | ${scene.metadata!.timeOfDay}',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                          color: AppConstants.neonCyan,
                          letterSpacing: 2,
                        ),
                      ),
                    
                    const SizedBox(height: 24),
                    
                    // Typewriter narration
                    TypewriterText(
                      text: scene.handlerData.narrationText,
                      style: TextStyle(
                        fontFamily: 'RobotoMono',
                        fontSize: 16,
                        color: AppConstants.textGray,
                        height: 1.8,
                      ),
                    ),
                    
                    // Intel documents
                    if (scene.handlerData.intelDocuments != null) ...[
                      const SizedBox(height: 32),
                      ...scene.handlerData.intelDocuments!.map(
                        (doc) => _buildIntelDocument(doc),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            
            // Choice interface
            if (scene.choices.isNotEmpty)
              _buildHandlerChoices(scene),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Back button
          IconButton(
            icon: const Icon(Icons.arrow_back),
            color: AppConstants.neonCyan,
            onPressed: () => Navigator.pop(context),
          ),
          
          const Spacer(),
          
          // Partner status indicator
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppConstants.successGreen,
                  boxShadow: [
                    BoxShadow(
                      color: AppConstants.successGreen.withOpacity(0.5),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'PARTNER CONNECTED',
                style: TextStyle(
                  fontFamily: 'RobotoMono',
                  fontSize: 10,
                  color: AppConstants.textGray,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFieldAgentChoices(StoryScene scene) {
    // TODO: Implement visual choice buttons with icons
    return Container(
      padding: const EdgeInsets.all(24),
      child: Text(
        'CHOICE INTERFACE - FIELD AGENT',
        style: TextStyle(
          fontFamily: 'sans-serif',
          color: AppConstants.neonCyan,
        ),
      ),
    );
  }

  Widget _buildHandlerChoices(StoryScene scene) {
    // TODO: Implement text-based choice buttons
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppConstants.richBlack,
        border: Border(
          top: BorderSide(
            color: AppConstants.neonCyan.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: Text(
        'CHOICE INTERFACE - HANDLER',
        style: TextStyle(
          fontFamily: 'sans-serif',
          color: AppConstants.neonCyan,
        ),
      ),
    );
  }

  Widget _buildIntelDocument(IntelDocument doc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppConstants.subtleGray,
        border: Border.all(
          color: AppConstants.neonCyan.withOpacity(0.3),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            doc.title,
            style: TextStyle(
              fontFamily: 'sans-serif',
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppConstants.neonCyan,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            doc.content,
            style: TextStyle(
              fontFamily: 'RobotoMono',
              fontSize: 12,
              color: AppConstants.textGray,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
