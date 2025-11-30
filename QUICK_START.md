# Quick Start - Test Without Assets

This guide gets you testing the app in **under 5 minutes** without any assets.

## 🚀 Fastest Path to Testing

### Step 1: Fix Missing Assets (30 seconds)

Create a temporary version that doesn't require fonts or images:

**Edit `pubspec.yaml`** - Comment out fonts section:
```yaml
# fonts:
#   - family: Orbitron
#     fonts:
#       - asset: assets/fonts/Orbitron-Regular.ttf
#       - asset: assets/fonts/Orbitron-Bold.ttf
#         weight: 700
#   - family: RobotoMono
#     fonts:
#       - asset: assets/fonts/RobotoMono-Regular.ttf
```

### Step 2: Use System Fonts (30 seconds)

**Edit `lib/config/theme.dart`** - Replace font families:

Find and replace:
- `'Orbitron'` → `'sans-serif'`
- `'RobotoMono'` → `'monospace'`

Or just update the TextTheme section:
```dart
textTheme: TextTheme(
  displayLarge: TextStyle(
    fontFamily: 'sans-serif',  // was 'Orbitron'
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: AppConstants.neonCyan,
    letterSpacing: 2.0,
  ),
  // ... update all fontFamily fields similarly
```

### Step 3: Generate Code (1 minute)

```bash
cd d:/hackathon
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Step 4: Setup Firebase (2 minutes)

**Option A - Quick Firebase Setup:**
1. Go to https://console.firebase.google.com/
2. Click "Add project" → Name it "whispers-test"
3. Add Android app:
   - Package name: `com.example.whispers_in_the_static`
   - Download `google-services.json`
   - Place in `android/app/`
4. In Firebase Console → Realtime Database → Create Database → **Start in test mode**

**Option B - Skip Firebase (UI Testing Only):**

Edit `lib/main.dart`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Comment out Firebase for now
  // await Firebase.initializeApp();
  
  await AudioService().initialize();
  await AdService().initialize();
  
  runApp(const ProviderScope(child: WhispersInTheStaticApp()));
}
```

### Step 5: Run! (1 minute)

```bash
# Single device test
flutter run

# Two devices (if available)
flutter devices  # Note the device IDs
flutter run -d <device-1-id>  # Terminal 1
flutter run -d <device-2-id>  # Terminal 2
```

---

## ✅ What You Can Test Now

Even without assets, you can test:

✅ **Home Screen**
- Create room button
- Join room button
- UI styling and animations

✅ **Lobby Screen**
- Room code generation
- Room code copying
- Player connection status
- Waiting for partner

✅ **Game Screen** (Basic)
- Role-based UI rendering
- Field Agent sees placeholder image
- Handler sees typewriter text
- Navigation and controls

---

## 🎯 Expected Behavior

### Creating a Room
1. Tap "CREATE ROOM"
2. See lobby with 6-digit code (e.g., "123-456")
3. Tap code to copy it
4. See "HOST" connected, "PARTNER" waiting

### Joining a Room
1. On second device, tap "JOIN ROOM"
2. Enter the room code
3. Both devices automatically navigate to game screen
4. Roles assigned randomly

### Game Screen
**Field Agent sees:**
- Placeholder image (gray box with "IMAGE UNAVAILABLE")
- Ken Burns animation still works on placeholder
- Film grain overlay

**Handler sees:**
- Black background
- Typewriter text revealing the narration
- Intel documents (if any in the scene)

---

## 🐛 Troubleshooting

### "MissingPluginException: No implementation found"
```bash
flutter clean
flutter pub get
flutter run
```

### "Unhandled Exception: FormatException: Invalid JSON"
The build_runner didn't complete. Run:
```bash
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### "Firebase not initialized" but you want to test anyway
Make sure you commented out `await Firebase.initializeApp()` in main.dart

### App crashes on game screen
The story loader is trying to load Chapter 1. Make sure `assets/stories/chapter_1.json` exists (it should - we created it).

---

## 📝 Next Steps

Once basic testing works:

1. **Add Firebase** (if skipped) to test multiplayer sync
2. **Add placeholder images** to `assets/images/ch1/` for better visuals
3. **Implement choice interface** to test decision mechanics
4. **Add audio files** to test the full experience

---

## 💡 Super Quick Test (No Second Device)

Just want to see the UI?

```bash
flutter run
```

Then:
1. Tap "CREATE ROOM" → See lobby
2. Tap back → Tap "JOIN ROOM" → Enter any 6 digits → See error (expected)
3. Navigate around to see the UI

The UI and styling will work perfectly even without multiplayer!

---

**Ready to test? Run these commands:**

```bash
cd d:/hackathon
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

That's it! 🎮
