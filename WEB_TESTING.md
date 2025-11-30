# Testing on Chrome/Web

## 🌐 Why Web Testing is Great

✅ **No device needed** - Just your browser
✅ **Easy multiplayer testing** - Open two tabs/windows
✅ **Fast iteration** - Hot reload works perfectly
✅ **Firebase works** - Full multiplayer sync supported
✅ **Side-by-side testing** - See both Field Agent and Handler views simultaneously

## 🚀 Quick Start (30 seconds)

```bash
cd d:/hackathon
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run -d chrome
```

That's it! The app will open in Chrome.

## 🎮 Testing Multiplayer on Web

### Method 1: Two Browser Windows (Recommended)

1. **Terminal 1:**
   ```bash
   flutter run -d chrome --web-port=8080
   ```

2. **Terminal 2:**
   ```bash
   flutter run -d chrome --web-port=8081
   ```

3. **Test Flow:**
   - Window 1 (port 8080): Create room → Copy room code
   - Window 2 (port 8081): Join room → Enter code
   - Both windows navigate to game screen
   - See asymmetrical views side-by-side!

### Method 2: Two Tabs (Same Port)

1. **Run once:**
   ```bash
   flutter run -d chrome
   ```

2. **Open two tabs:**
   - Tab 1: `http://localhost:xxxxx` (note the port from terminal)
   - Tab 2: `http://localhost:xxxxx` (same URL)

3. **Test Flow:**
   - Tab 1: Create room
   - Tab 2: Join room with the code
   - Arrange tabs side-by-side to see both views

### Method 3: Chrome + Incognito (Separate Sessions)

1. **Run the app:**
   ```bash
   flutter run -d chrome
   ```

2. **Open in incognito:**
   - Press `Ctrl+Shift+N` (Windows) or `Cmd+Shift+N` (Mac)
   - Navigate to `http://localhost:xxxxx`

3. **Test:**
   - Normal window: Create room
   - Incognito window: Join room

## 🔧 Web-Specific Configuration

### Enable CORS for Firebase (If Needed)

If you get CORS errors, add your localhost to Firebase:

1. Go to Firebase Console → Authentication → Settings
2. Add authorized domains: `localhost`

### Fix Audio Issues on Web

Web browsers require user interaction before playing audio. The app handles this, but if you encounter issues:

**Edit `lib/services/audio_service.dart`:**
```dart
// Add this check for web
import 'package:flutter/foundation.dart' show kIsWeb;

Future<void> playNarration(String audioUrl, {bool isAsset = true}) async {
  try {
    if (kIsWeb) {
      // Web-specific audio handling
      await _narrationPlayer.setReleaseMode(ReleaseMode.stop);
    }
    // ... rest of the code
  }
}
```

### Optimize for Web Performance

**Edit `lib/widgets/cinematic_scene.dart`** for smoother web animations:

```dart
// Reduce animation complexity on web
final duration = kIsWeb 
    ? const Duration(seconds: 60)  // Slower on web
    : AppConstants.cinematicZoomDuration;
```

## 📱 Responsive Testing

Chrome DevTools lets you test mobile views:

1. Press `F12` to open DevTools
2. Click the device toggle icon (or `Ctrl+Shift+M`)
3. Select a mobile device preset
4. Test the responsive layout

## 🐛 Common Web Issues

### Issue: "Waiting for connection from debug service"
**Solution:** Just wait 10-20 seconds, web builds take longer initially

### Issue: "XMLHttpRequest error"
**Solution:** 
- Check Firebase configuration
- Ensure Realtime Database rules allow web access
- Clear browser cache (`Ctrl+Shift+Delete`)

### Issue: Images not loading
**Solution:**
- Web uses different asset paths
- The app already handles this with placeholders
- For production, use network images instead of assets

### Issue: Hot reload not working
**Solution:**
- Press `r` in the terminal (lowercase)
- Or `R` for hot restart
- Or refresh the browser (`F5`)

## ✨ Web-Specific Advantages

### 1. **Easy Debugging**
- Chrome DevTools for inspecting elements
- Console logs visible in browser
- Network tab shows Firebase calls

### 2. **Screen Recording**
- Use Chrome's built-in screen recorder
- Or browser extensions like Loom
- Perfect for bug reports

### 3. **Responsive Testing**
- Test different screen sizes instantly
- No need for multiple devices
- DevTools device emulation

### 4. **Shareable Testing**
- Build for web: `flutter build web`
- Deploy to Firebase Hosting
- Share URL with testers

## 🚀 Production Web Build

When ready to deploy:

```bash
# Build optimized web version
flutter build web --release

# Output will be in: build/web/
```

Deploy to Firebase Hosting:
```bash
firebase init hosting
firebase deploy
```

## 💡 Pro Tips for Web Testing

1. **Use Chrome Profiles** - Create separate Chrome profiles for Player A and Player B
2. **Keyboard Shortcuts** - `Ctrl+Tab` to switch between tabs quickly
3. **Zoom Controls** - `Ctrl+Plus/Minus` to test different zoom levels
4. **Network Throttling** - DevTools → Network tab → Throttle to test slow connections
5. **Lighthouse Audit** - DevTools → Lighthouse → Run audit for performance insights

## 🎯 Recommended Web Testing Workflow

```bash
# 1. Start the app
flutter run -d chrome --web-port=8080

# 2. In another terminal (optional - for two instances)
flutter run -d chrome --web-port=8081

# 3. Open browser
# Chrome will auto-open, or navigate to:
# http://localhost:8080
# http://localhost:8081

# 4. Test multiplayer
# Window 1: Create room
# Window 2: Join room
# Arrange windows side-by-side

# 5. Make changes, press 'r' for hot reload
```

## 📊 Performance on Web

**Expected Performance:**
- ✅ UI rendering: Smooth
- ✅ Animations: Good (Ken Burns effect works)
- ✅ Firebase sync: Real-time
- ⚠️ Audio: May have slight delays
- ⚠️ Large images: May load slower

**Optimization Tips:**
- Use compressed images
- Lazy load assets
- Cache network images
- Reduce animation complexity

## 🔍 Debugging on Web

### View Console Logs
Press `F12` → Console tab

### Check Firebase Connection
```javascript
// In browser console
console.log(firebase.database().ref())
```

### Monitor Network Requests
Press `F12` → Network tab → Filter by "firebase"

### Check Local Storage
Press `F12` → Application tab → Local Storage

---

## ✅ Web Testing Checklist

- [ ] App loads in Chrome
- [ ] Home screen displays correctly
- [ ] Create room works
- [ ] Room code displays
- [ ] Second tab can join room
- [ ] Both tabs navigate to game screen
- [ ] Field Agent sees image/placeholder
- [ ] Handler sees typewriter text
- [ ] Ken Burns animation runs smoothly
- [ ] Firebase sync works between tabs
- [ ] No console errors

---

**Ready to test on web?**

```bash
cd d:/hackathon
flutter run -d chrome
```

Open a second tab and test multiplayer! 🎮
