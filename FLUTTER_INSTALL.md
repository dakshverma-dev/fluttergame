# Flutter Installation Guide for Windows

## ⚠️ Flutter Not Found

Flutter is not currently installed or not in your system PATH.

## 🚀 Quick Install (Recommended)

### Option 1: Install via Chocolatey (Fastest)

If you have Chocolatey installed:
```powershell
choco install flutter
```

### Option 2: Manual Installation (15 minutes)

1. **Download Flutter SDK**
   - Go to: https://docs.flutter.dev/get-started/install/windows
   - Download the latest stable release (Flutter SDK zip)
   - Or direct link: https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip

2. **Extract the ZIP**
   - Extract to: `C:\src\flutter` (recommended)
   - Or any location WITHOUT spaces in the path

3. **Add to PATH**
   - Open "Edit environment variables for your account"
   - Under "User variables", find "Path"
   - Click "Edit" → "New"
   - Add: `C:\src\flutter\bin` (or your flutter\bin location)
   - Click "OK" on all dialogs

4. **Verify Installation**
   ```powershell
   flutter --version
   flutter doctor
   ```

5. **Install Chrome (if not installed)**
   - Download from: https://www.google.com/chrome/

6. **Enable Web Support**
   ```powershell
   flutter config --enable-web
   ```

## 🔧 After Installation

Once Flutter is installed, run these commands:

```powershell
cd d:\hackathon
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run -d chrome
```

## ⚡ Alternative: Use Online IDE

If you want to test immediately without installing Flutter:

### DartPad (Limited)
- Go to: https://dartpad.dev/
- Can test Dart code but not full Flutter apps

### FlutLab (Full Flutter IDE)
- Go to: https://flutlab.io/
- Create account (free)
- Import the project
- Run in browser

### GitHub Codespaces (Recommended)
1. Push code to GitHub
2. Open in Codespaces
3. Install Flutter in the container
4. Run the app

## 📱 Even Faster: Test the Architecture

While Flutter installs, you can:

1. **Review the code structure** - All files are created and ready
2. **Read the story JSON** - See how the narrative is structured
3. **Plan your assets** - What images/audio you'll need
4. **Modify the story** - Edit `assets/stories/chapter_1.json`

## 🎯 What You Have Now

Even without running the app, you have:
- ✅ Complete Flutter project structure
- ✅ All source code files
- ✅ Story data (Chapter 1 JSON)
- ✅ Architecture documentation
- ✅ Testing guides

## 💡 Quick Check

After installing Flutter, verify it's working:

```powershell
# Check Flutter version
flutter --version

# Check available devices (should show Chrome)
flutter devices

# Check for issues
flutter doctor
```

Expected output from `flutter devices`:
```
Chrome (web) • chrome • web-javascript • Google Chrome 120.0.6099.109
```

## 🐛 Common Issues

### "flutter: command not found" after installation
**Solution:** 
- Close and reopen PowerShell/Terminal
- Or restart your computer
- Verify PATH was added correctly

### "Chrome not found"
**Solution:**
- Install Google Chrome
- Or use Edge: `flutter run -d edge`

### "Android toolchain" errors in flutter doctor
**Solution:**
- Ignore these for web development
- You only need Chrome for this project

## 📞 Need Help?

If you encounter issues:
1. Run `flutter doctor -v` and share the output
2. Check Flutter installation docs: https://docs.flutter.dev/get-started/install/windows
3. Flutter Discord: https://discord.gg/flutter

---

**Once Flutter is installed, you're just 3 commands away from running the game! 🎮**
