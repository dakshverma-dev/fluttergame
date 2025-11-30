import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/constants.dart';
import '../providers/game_providers.dart';
import 'lobby_screen.dart';

/// Home screen with main menu
class HomeScreen extends ConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppConstants.deepBlack,
              AppConstants.richBlack,
              AppConstants.deepBlack,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Game title with glitch effect
                _buildTitle(),
                
                const SizedBox(height: 60),
                
                // Tagline
                Text(
                  'A COOPERATIVE MYSTERY',
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 14,
                    color: AppConstants.textGray,
                    letterSpacing: 3,
                  ),
                ),
                
                const SizedBox(height: 80),
                
                // Create room button
                _buildButton(
                  context,
                  ref,
                  label: 'CREATE ROOM',
                  icon: Icons.add_circle_outline,
                  color: AppConstants.neonCyan,
                  onPressed: () => _createRoom(context, ref),
                ),
                
                const SizedBox(height: 20),
                
                // Join room button
                _buildButton(
                  context,
                  ref,
                  label: 'JOIN ROOM',
                  icon: Icons.login,
                  color: AppConstants.neonMagenta,
                  onPressed: () => _joinRoom(context, ref),
                ),
                
                const SizedBox(height: 60),
                
                // Info text
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    'Two players. One mystery.\nCommunication is everything.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                      color: AppConstants.textGray.withOpacity(0.6),
                      height: 1.6,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      children: [
        Text(
          'WHISPERS',
          style: TextStyle(
            fontFamily: 'sans-serif',
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: AppConstants.neonCyan,
            letterSpacing: 4,
            shadows: [
              Shadow(
                color: AppConstants.neonCyan.withOpacity(0.5),
                blurRadius: 20,
                offset: const Offset(0, 0),
              ),
            ],
          ),
        ),
        Text(
          'IN THE STATIC',
          style: TextStyle(
            fontFamily: 'sans-serif',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 6,
          ),
        ),
      ],
    );
  }

  Widget _buildButton(
    BuildContext context,
    WidgetRef ref, {
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 280,
      height: 60,
      decoration: BoxDecoration(
        border: Border.all(color: color.withOpacity(0.5), width: 2),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'sans-serif',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _createRoom(BuildContext context, WidgetRef ref) async {
    try {
      final manager = ref.read(gameSessionManagerProvider);
      final roomCode = await manager.createRoom();
      
      ref.read(currentRoomCodeProvider.notifier).state = roomCode;
      ref.read(isHostProvider.notifier).state = true;
      
      if (context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const LobbyScreen(),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error creating room: $e')),
        );
      }
    }
  }

  Future<void> _joinRoom(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();
    
    final roomCode = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppConstants.richBlack,
        title: Text(
          'ENTER ROOM CODE',
          style: TextStyle(
            fontFamily: 'sans-serif',
            color: AppConstants.neonCyan,
          ),
        ),
        content: TextField(
          controller: controller,
          style: const TextStyle(
            fontFamily: 'RobotoMono',
            fontSize: 24,
            letterSpacing: 4,
            color: Colors.white,
          ),
          decoration: InputDecoration(
            hintText: '123-456',
            hintStyle: TextStyle(
              color: AppConstants.textGray.withOpacity(0.3),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppConstants.neonCyan),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppConstants.neonCyan, width: 2),
            ),
          ),
          keyboardType: TextInputType.number,
          maxLength: 7, // 6 digits + 1 dash
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'CANCEL',
              style: TextStyle(color: AppConstants.textGray),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: Text(
              'JOIN',
              style: TextStyle(color: AppConstants.neonCyan),
            ),
          ),
        ],
      ),
    );

    if (roomCode != null && roomCode.isNotEmpty) {
      try {
        final manager = ref.read(gameSessionManagerProvider);
        await manager.joinRoom(roomCode);
        
        ref.read(currentRoomCodeProvider.notifier).state = roomCode;
        ref.read(isHostProvider.notifier).state = false;
        
        if (context.mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const LobbyScreen(),
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error joining room: $e')),
          );
        }
      }
    }
  }
}
