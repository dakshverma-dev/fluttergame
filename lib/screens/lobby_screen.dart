import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/constants.dart';
import '../utils/room_code_generator.dart';
import '../providers/game_providers.dart';
import '../models/game_session.dart';
import 'game_screen.dart';

/// Lobby screen where players wait for partner to join
class LobbyScreen extends ConsumerWidget {
  const LobbyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final roomCode = ref.watch(currentRoomCodeProvider);
    final isHost = ref.watch(isHostProvider);
    final sessionAsync = ref.watch(gameSessionStreamProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppConstants.deepBlack,
        elevation: 0,
        title: Text(
          'LOBBY',
          style: TextStyle(
            fontFamily: 'sans-serif',
            color: AppConstants.neonCyan,
            letterSpacing: 2,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppConstants.deepBlack,
              AppConstants.richBlack,
            ],
          ),
        ),
        child: sessionAsync.when(
          data: (session) => _buildLobbyContent(context, ref, session, roomCode, isHost),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stack) => Center(
            child: Text(
              'Error: $error',
              style: TextStyle(color: AppConstants.warningRed),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLobbyContent(
    BuildContext context,
    WidgetRef ref,
    GameSession session,
    String? roomCode,
    bool isHost,
  ) {
    final manager = ref.read(gameSessionManagerProvider);
    final playerRole = manager.getPlayerRole(session);

    // Auto-navigate to game when both players ready
    if (session.status == SessionStatus.ready && session.joinerId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (playerRole != null) {
          ref.read(currentPlayerRoleProvider.notifier).state = playerRole;
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const GameScreen(),
            ),
          );
        }
      });
    }

    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Room code display
            if (roomCode != null) ...[
              Text(
                'ROOM CODE',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 14,
                  color: AppConstants.textGray,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 16),
              
              // Large room code
              GestureDetector(
                onTap: () => _copyRoomCode(context, roomCode),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 20,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppConstants.neonCyan.withOpacity(0.5),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: AppConstants.neonCyan.withOpacity(0.2),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Text(
                    RoomCodeGenerator.format(roomCode),
                    style: TextStyle(
                      fontFamily: 'sans-serif',
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: AppConstants.neonCyan,
                      letterSpacing: 8,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 12),
              
              Text(
                'TAP TO COPY',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 10,
                  color: AppConstants.textGray.withOpacity(0.5),
                  letterSpacing: 2,
                ),
              ),
            ],
            
            const SizedBox(height: 60),
            
            // Player status
            _buildPlayerStatus(
              'HOST',
              session.hostId != null,
              isHost,
            ),
            
            const SizedBox(height: 20),
            
            _buildPlayerStatus(
              'PARTNER',
              session.joinerId != null,
              !isHost,
            ),
            
            const SizedBox(height: 60),
            
            // Waiting message
            if (session.joinerId == null)
              Column(
                children: [
                  CircularProgressIndicator(
                    color: AppConstants.neonCyan,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'WAITING FOR PARTNER...',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 14,
                      color: AppConstants.textGray,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              )
            else
              Text(
                'BOTH PLAYERS CONNECTED',
                style: TextStyle(
                  fontFamily: 'sans-serif',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.successGreen,
                  letterSpacing: 2,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayerStatus(String label, bool isConnected, bool isCurrentPlayer) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isConnected
                ? AppConstants.successGreen
                : AppConstants.subtleGray,
            boxShadow: isConnected
                ? [
                    BoxShadow(
                      color: AppConstants.successGreen.withOpacity(0.5),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
        ),
        const SizedBox(width: 16),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'sans-serif',
            fontSize: 18,
            fontWeight: isCurrentPlayer ? FontWeight.bold : FontWeight.normal,
            color: isCurrentPlayer ? AppConstants.neonCyan : Colors.white,
            letterSpacing: 2,
          ),
        ),
        if (isCurrentPlayer) ...[
          const SizedBox(width: 8),
          Text(
            '(YOU)',
            style: TextStyle(
              fontFamily: 'RobotoMono',
              fontSize: 12,
              color: AppConstants.textGray,
            ),
          ),
        ],
      ],
    );
  }

  void _copyRoomCode(BuildContext context, String roomCode) {
    Clipboard.setData(ClipboardData(text: roomCode));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Room code copied!',
          style: const TextStyle(fontFamily: 'RobotoMono'),
        ),
        backgroundColor: AppConstants.neonCyan,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
