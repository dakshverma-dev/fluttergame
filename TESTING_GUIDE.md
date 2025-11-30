# Testing Guide - Whispers in the Static

## 🧪 Testing Options

### Option 1: Two Physical Devices (Recommended)
The best way to test the asymmetrical information mechanic.

**Setup:**
1. Build and install the app on two devices
2. Ensure both devices have internet connectivity
3. One device creates a room, the other joins

**Steps:**
```bash
# Terminal 1 - Device A
flutter run -d <device-id-1>

# Terminal 2 - Device B  
flutter run -d <device-id-2>
```

**List available devices:**
```bash
flutter devices
```

---

### Option 2: Emulator + Physical Device
Good for testing when you only have one physical device.

**Setup:**
1. Start an Android emulator or iOS simulator
2. Connect your physical device

**Steps:**
```bash
# Terminal 1 - Emulator
flutter run -d emulator-5554

# Terminal 2 - Physical device
flutter run -d <your-device-id>
```

---

### Option 3: Two Emulators (Easiest for Quick Testing)
No physical devices needed, but can't test real communication.

**Setup:**
1. Create two Android emulators in Android Studio
2. Start both emulators

**Steps:**
```bash
# List running emulators
flutter devices

# Terminal 1 - Emulator 1
flutter run -d emulator-5554

# Terminal 2 - Emulator 2
flutter run -d emulator-5556
```

---

### Option 4: Web + Mobile (For UI Testing Only)
Test UI without full multiplayer functionality.

**Setup:**
```bash
# Terminal 1 - Web
flutter run -d chrome

# Terminal 2 - Mobile
flutter run -d <device-id>
```

**Note:** Firebase Realtime Database works on web, so this should work for multiplayer too!

---

## 🔧 Pre-Testing Setup

### 1. Install Dependencies
```bash
cd d:/hackathon
flutter pub get
```

### 2. Generate JSON Serialization Code
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. Add Placeholder Assets (Temporary)
Since you don't have the actual assets yet, create placeholders:

```bash
# Create directories
mkdir -p assets/images/ch1
mkdir -p assets/audio/ch1
mkdir -p assets/audio/ambience
mkdir -p assets/textures
mkdir -p assets/fonts
```

Then add placeholder files or update the code to handle missing assets gracefully (already done in `CinematicScene` widget).

### 4. Configure Firebase

**Option A: Use Firebase Test Mode (Quick Start)**
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project: "whispers-in-the-static-test"
3. Add Android/iOS apps
4. Download config files:
   - `google-services.json` → `android/app/`
   - `GoogleService-Info.plist` → `ios/Runner/`
5. Enable Realtime Database in test mode (allows all reads/writes)

**Option B: Skip Firebase Initially**
Comment out Firebase initialization in `main.dart` for UI-only testing:
```dart
// await Firebase.initializeApp();
```

---

## 🎮 Testing Workflow

### Test 1: Home Screen & Room Creation
**Goal:** Verify UI and room code generation

1. Launch app on Device A
2. Tap "CREATE ROOM"
3. **Expected:** 
   - Navigate to lobby
   - See 6-digit room code
   - Host status shows connected
   - Partner status shows waiting

### Test 2: Room Joining
**Goal:** Verify multiplayer connection

1. Note the room code from Device A
2. Launch app on Device B
3. Tap "JOIN ROOM"
4. Enter the room code
5. **Expected:**
   - Both devices navigate to game screen
   - Roles assigned (one Field Agent, one Handler)
   - Connection indicators show green

### Test 3: Asymmetrical Information
**Goal:** Verify players see different content

**On Field Agent device:**
- Should see: Full-screen cinematic image with Ken Burns effect
- Should NOT see: Narration text

**On Handler device:**
- Should see: Black screen with typewriter text
- Should NOT see: The scene image

### Test 4: Audio Playback (When Implemented)
**Goal:** Verify audio synchronization

1. Both players should hear the same narration audio
2. Handler's text should reveal in sync with audio
3. Ambience should duck when narration plays

### Test 5: Choice System (When Implemented)
**Goal:** Verify choice synchronization

1. Wait for narration to complete
2. Both players see choice interface (different visuals)
3. Both players make selections
4. **Expected:** Game advances to next scene based on combined choices

---

## 🐛 Common Issues & Solutions

### Issue: "Firebase not initialized"
**Solution:** 
- Ensure `google-services.json` is in `android/app/`
- Run `flutter clean && flutter pub get`
- Rebuild the app

### Issue: "Room not found"
**Solution:**
- Check Firebase Realtime Database rules (should allow read/write in test mode)
- Verify both devices have internet connectivity
- Check room code was entered correctly

### Issue: "Build runner fails"
**Solution:**
```bash
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### Issue: "Assets not found"
**Solution:**
- The app handles missing assets gracefully with placeholders
- Add actual assets when ready, or use placeholder images for now

### Issue: "Can't connect second device"
**Solution:**
- Ensure both devices are on the same network (not required, but helps debug)
- Check Firebase console to see if data is being written
- Look at debug console for error messages

---

## 📱 Quick Start Testing (No Assets Required)

**Minimal test without any assets:**

1. **Comment out font references** in `pubspec.yaml`:
```yaml
# fonts:
#   - family: Orbitron
#     fonts:
#       - asset: assets/fonts/Orbitron-Regular.ttf
```

2. **Update theme.dart** to use system fonts:
```dart
fontFamily: 'monospace',  // instead of 'RobotoMono'
fontFamily: 'sans-serif', // instead of 'Orbitron'
```

3. **Run the app:**
```bash
flutter run
```

4. **Test the flow:**
   - Create room → See lobby → (Join from second device) → See game screen

---

## 🔍 Debug Mode Testing

### Enable Debug Logging
Add this to `main.dart`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Debug mode
  debugPrint('🎮 App starting...');
  
  await Firebase.initializeApp();
  debugPrint('✅ Firebase initialized');
  
  // ... rest of initialization
}
```

### Monitor Firebase in Real-Time
1. Open Firebase Console
2. Go to Realtime Database
3. Watch the `game_rooms` node update as you create/join rooms

### Check Logs
```bash
# Android
flutter logs

# iOS  
flutter logs --device-id <ios-device-id>
```

---

## ✅ Testing Checklist

- [ ] App launches without crashes
- [ ] Home screen displays correctly
- [ ] Create room generates valid 6-digit code
- [ ] Room code can be copied to clipboard
- [ ] Join room accepts valid codes
- [ ] Join room rejects invalid codes
- [ ] Lobby shows both player statuses
- [ ] Game screen loads after both players join
- [ ] Field Agent sees image (or placeholder)
- [ ] Handler sees text (typewriter effect)
- [ ] Ken Burns effect animates smoothly
- [ ] Film grain overlay displays
- [ ] Back button works
- [ ] Connection status indicators work

---

## 🚀 Next Steps After Basic Testing

Once basic multiplayer works:

1. **Add Real Assets:** Replace placeholders with actual images/audio
2. **Implement Choices:** Complete the choice interface and timer
3. **Test Full Story Flow:** Play through Chapter 1 completely
4. **Test Edge Cases:** 
   - What happens if a player disconnects?
   - What happens if choices timeout?
   - What happens if players disagree?
5. **Performance Testing:** Ensure smooth animations on lower-end devices

---

## 💡 Pro Tips

- **Use Hot Reload:** Make UI changes without restarting the app (`r` in terminal)
- **Use Hot Restart:** Restart app state (`R` in terminal)
- **Test on Real Devices:** Emulators don't show real performance
- **Test Communication:** Actually talk to someone while testing to verify the mechanic works
- **Record Sessions:** Use screen recording to capture bugs

---

**Need help with a specific testing scenario? Let me know!**
