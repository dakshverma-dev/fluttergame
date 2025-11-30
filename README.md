# Whispers in the Static

A cooperative, narrative-driven mystery game built with Flutter featuring asymmetrical information mechanics.

## 🎮 The Unique Mechanic

**"Asymmetrical Information Sync"**
- **Player A (Field Agent):** Sees the scene images but cannot read the narration text
- **Player B (Handler):** Sees the intel/narration text but cannot see the images
- **Goal:** Players must communicate what they see/read to make joint decisions

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── config/
│   └── theme.dart                     # Dark theme configuration
├── models/
│   ├── story_models.dart              # Story data models (JSON serializable)
│   └── game_session.dart              # Game session state model
├── providers/
│   └── game_providers.dart            # Riverpod state providers
├── screens/
│   ├── home_screen.dart               # Main menu
│   ├── lobby_screen.dart              # Pre-game lobby
│   └── game_screen.dart               # Main gameplay screen
├── widgets/
│   ├── cinematic_scene.dart           # Ken Burns effect image widget
│   ├── typewriter_text.dart           # Animated text reveal
│   └── signal_interception_screen.dart # Narrative ad loading screen
├── services/
│   ├── game_session_manager.dart      # Firebase multiplayer sync
│   ├── story_loader.dart              # JSON story loading
│   ├── audio_service.dart             # Audio playback management
│   ├── decision_engine.dart           # Choice resolution logic
│   └── ad_service.dart                # AdMob integration
└── utils/
    ├── constants.dart                 # App-wide constants
    └── room_code_generator.dart       # Room code utilities

assets/
├── stories/
│   └── chapter_1.json                 # Chapter 1 story data
├── images/ch1/                        # Chapter 1 images (to be added)
├── audio/ch1/                         # Chapter 1 narration (to be added)
├── audio/ambience/                    # Background audio (to be added)
└── textures/
    └── film_grain.png                 # Film grain overlay (to be added)
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0.0 or higher
- Firebase project configured
- AdMob account (optional for testing)

### Installation

1. **Clone and navigate to the project:**
   ```bash
   cd d:/hackathon
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Generate JSON serialization code:**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Configure Firebase:**
   - Add your `google-services.json` (Android) to `android/app/`
   - Add your `GoogleService-Info.plist` (iOS) to `ios/Runner/`

5. **Update AdMob IDs:**
   - Edit `lib/utils/constants.dart`
   - Replace test IDs with your production AdMob unit IDs

### Running the App

```bash
flutter run
```

## 🎨 Key Features

### Cinematic Visuals
- **Ken Burns Effect:** Slow zoom and pan on static images
- **Film Grain Overlay:** Noir aesthetic with animated grain
- **Dark Mode Only:** Deep blacks with neon cyan/magenta accents

### Multiplayer Sync
- **Firebase Realtime Database:** Instant state synchronization
- **Room Code System:** 6-digit codes for easy joining
- **Role Assignment:** Automatic Field Agent/Handler assignment

### Audio System
- **Narration Playback:** Synchronized with typewriter text
- **Ambience Ducking:** Background audio lowers during narration
- **Audio Controls:** Pause/resume functionality

### Monetization
- **Interstitial Ads:** Placed between scenes
- **Narrative Loading:** "Intercepting Signal..." screen maintains immersion
- **Frequency Capping:** Ads every 3 scenes

## 📖 Story Data Format

Stories are defined in JSON files following this structure:

```json
{
  "chapterId": "chapter_1",
  "chapterTitle": "The Vanishing Signal",
  "scenes": [
    {
      "sceneId": "scene_01",
      "fieldAgentData": {
        "imageUrl": "assets/images/ch1/crime_scene.jpg",
        "visualHints": [...]
      },
      "handlerData": {
        "narrationText": "The alley reeks of ozone...",
        "intelDocuments": [...]
      },
      "sharedData": {
        "narrationAudioUrl": "assets/audio/ch1/scene_01.mp3"
      },
      "choices": [...]
    }
  ]
}
```

See `story_schema.json` for the complete schema.

## 🔧 Next Steps (To Complete MVP)

1. **Add Assets:**
   - Generate/source cinematic images for Chapter 1
   - Create or source narration audio files
   - Add film grain texture

2. **Complete Choice Interface:**
   - Implement visual choice buttons for Field Agent
   - Implement text choice buttons for Handler
   - Add countdown timer UI

3. **Implement Game Flow:**
   - Connect audio playback to scenes
   - Implement choice submission and sync
   - Add scene transition logic
   - Handle ending scenes

4. **Testing:**
   - Test multiplayer synchronization
   - Verify asymmetrical information display
   - Test ad placement
   - Polish UI/UX

## 🎯 Design Philosophy

- **Immersion First:** Every UI element maintains the noir/cyberpunk aesthetic
- **Communication is Key:** The game is designed to encourage verbal communication
- **Narrative Integration:** Even ads are framed as part of the story
- **Accessibility:** Clear visual feedback for connection status and choices

## 📝 License

This is a prototype/MVP for demonstration purposes.

---

**Built with Flutter • Powered by Firebase • Designed for Cooperation**
