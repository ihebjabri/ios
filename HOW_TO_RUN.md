# How to Run the ToDo List Project

## Important: You Cannot Run This Project on Windows

This is an **iOS app** built with **Xcode** and **Swift/SwiftUI**.  
**Xcode runs only on macOS.** There is no way to build or run this app natively on Windows.

- **On Windows:** You cannot run the app. You need a Mac (or a cloud Mac service) to run it.
- **On a Mac:** Follow the steps below.

---

## What You Need (Only on a Mac)

| Requirement | Details |
|-------------|---------|
| **Operating system** | macOS (Sonoma or later recommended) |
| **Xcode** | Xcode 15.0 or later (from the Mac App Store) |
| **Apple ID** | Free Apple ID (for running on Simulator; no paid developer account required for Simulator) |
| **Firebase** | A Firebase project and `GoogleService-Info.plist` (see Firebase setup below) |

---

## Commands and Steps (Mac Only)

### 1. Open the project in Xcode

From Terminal on the Mac, go to the project folder and open the Xcode project:

```bash
cd /path/to/ToDo_List
open ToDoList.xcodeproj
```

Or: double‑click `ToDoList.xcodeproj` in Finder.

---

### 2. Resolve Swift packages (automatic)

When Xcode opens the project, it will fetch Swift Package Manager (SPM) dependencies:

- **Firebase** (firebase-ios-sdk)
- **SwiftLint** (SwiftLintPlugins)

Wait until the bottom of Xcode shows “Resolving Package Graph” or “Fetching…” and then “Ready”.  
No manual command is required; Xcode does this when you open the project.

---

### 3. Add Firebase config (required)

The file `GoogleService-Info.plist` is not in the repo (it’s in `.gitignore`). Without it, the app will not run correctly.

1. Go to [Firebase Console](https://console.firebase.google.com/).
2. Create a project (or use an existing one).
3. Add an **iOS app**:
   - Bundle ID: `com.todolist.app` (must match the project’s bundle identifier).
4. Download **GoogleService-Info.plist**.
5. In Xcode, drag `GoogleService-Info.plist` into the **ToDoList** group (the same group that contains the `App` folder). When asked, check “Copy items if needed” and add to the **ToDoList** target.
6. In Firebase Console:
   - **Authentication** → enable **Email/Password** sign-in.
   - **Firestore Database** → create database (start in test mode or set rules as in the main README).

---

### 4. Select a run destination

In Xcode’s top bar:

- Click the device/simulator selector (next to “ToDoList”).
- Choose an **iPhone simulator**, e.g. **iPhone 16** or **iPhone 15** (any recent iPhone simulator is fine).

You do not need a physical iPhone to run the app; the simulator is enough.

---

### 5. Run the app

- Press **⌘R** (Command + R), or  
- Menu: **Product** → **Run**.

The first build can take a few minutes (downloading packages and compiling). After that, the simulator will start and the app will launch.

---

## Optional: Build from Terminal (Mac Only)

If you only want to **build** (not run) from the command line on a Mac:

```bash
cd /path/to/ToDo_List
xcodebuild -project ToDoList.xcodeproj -scheme ToDoList -destination 'platform=iOS Simulator,name=iPhone 16' build
```

- Replace `iPhone 16` with another simulator name if needed (e.g. `iPhone 15`).
- To list simulators: `xcrun simctl list devices available`

**Note:** This only builds the app. To actually **run** it in the simulator, use Xcode (⌘R) as above. There is no single “run” command that replaces opening Xcode and pressing Run.

---

## Summary

| Step | What to do |
|------|------------|
| 1 | Use a **Mac** with **Xcode** installed. |
| 2 | Open `ToDoList.xcodeproj` in Xcode (`open ToDoList.xcodeproj` or double‑click). |
| 3 | Wait for SPM to finish resolving packages (Firebase, SwiftLint). |
| 4 | Add `GoogleService-Info.plist` from Firebase and enable Auth + Firestore. |
| 5 | Select an iPhone simulator (e.g. iPhone 16). |
| 6 | Press **⌘R** (Product → Run). |

**There are no commands that run this iOS project on Windows.**  
On Windows, you would need access to a Mac (or a cloud Mac) and then follow the steps above on that Mac.
