# Strava for Music

A high-fidelity iOS investor demo app built with SwiftUI. This app mimics the "Strava" experience for musicians, allowing them to track practice sessions, view a social feed, and record new practice activities.

## Features

- **Activity Feed**: Browse practice sessions from other musicians with beautiful waveform visualizations
- **Recording Mode**: Record practice sessions with a live animated waveform visualizer
- **Session Summary**: Rate your accuracy and add details before saving
- **Native iOS Design**: Clean Strava-esque aesthetic with SF Symbols and system colors

## Project Structure

```
StravaForMusic/
├── StravaForMusicApp.swift          # App entry point
├── Models/
│   └── Activity.swift               # Activity data model
├── ViewModels/
│   └── ActivityViewModel.swift      # Observable view model
└── Views/
    ├── ContentView.swift            # Main TabView navigation
    ├── FeedView.swift               # Activity feed with cards
    └── RecorderView.swift           # Recording & summary views
```

## Xcode Setup Instructions

### Step 1: Create a New Xcode Project

1. Open **Xcode**
2. Click **File → New → Project** (or press `⌘⇧N`)
3. Select **iOS** at the top
4. Choose **App** and click **Next**
5. Configure your project:
   - **Product Name**: `StravaForMusic`
   - **Team**: Select your Apple Developer account
   - **Organization Identifier**: `com.yourname` (or your preferred identifier)
   - **Interface**: `SwiftUI` ✓
   - **Language**: `Swift` ✓
   - **Storage**: `None`
   - Leave "Include Tests" unchecked (optional for demo)
6. Click **Next** and choose a location to save
7. Click **Create**

### Step 2: Replace Default Files

Xcode creates some default files. You'll replace them with the provided code:

1. **Delete the auto-generated ContentView.swift** in the project navigator

2. **Replace StravaForMusicApp.swift**:
   - Click on `StravaForMusicApp.swift` in the project navigator
   - Select all (`⌘A`) and delete
   - Paste the contents from `StravaForMusicApp.swift`

### Step 3: Create Folder Structure

1. Right-click on the `StravaForMusic` folder in Project Navigator
2. Select **New Group** and name it `Models`
3. Create another group named `ViewModels`
4. Create another group named `Views`

### Step 4: Add Swift Files

**For the Models folder:**
1. Right-click on `Models` → **New File** (or `⌘N`)
2. Select **Swift File** → **Next**
3. Name it `Activity` → **Create**
4. Paste the contents from `Models/Activity.swift`

**For the ViewModels folder:**
1. Right-click on `ViewModels` → **New File**
2. Select **Swift File** → **Next**
3. Name it `ActivityViewModel` → **Create**
4. Paste the contents from `ViewModels/ActivityViewModel.swift`

**For the Views folder:**
1. Right-click on `Views` → **New File**
2. Select **SwiftUI View** → **Next**
3. Name it `ContentView` → **Create**
4. Paste the contents from `Views/ContentView.swift`

5. Repeat for `FeedView.swift` and `RecorderView.swift`

### Step 5: Build and Run

1. Select a simulator (iPhone 15 Pro recommended) from the device dropdown
2. Press `⌘R` to build and run
3. The app should compile and launch in the simulator

## Quick Copy-Paste Alternative

If you prefer a faster setup:

1. Create the Xcode project as described in Step 1
2. In Finder, navigate to your project folder
3. Replace/add the `.swift` files directly in the file system
4. Return to Xcode and it will detect the changes
5. Build and run

## Troubleshooting

### "Cannot find 'ActivityViewModel' in scope"
- Ensure all files are added to the correct target
- Check each file in Project Navigator → File Inspector → Target Membership

### Preview not working
- Make sure `#Preview` macro is at the bottom of view files
- Try cleaning build folder: `⌘⇧K`

### Build errors
- Clean build folder: **Product → Clean Build Folder** (`⌘⇧K`)
- Close and reopen Xcode if issues persist

## Customization Tips

### Change Color Theme
Edit the accent colors in `RecorderView.swift` and `FeedView.swift`:
- Primary action: `.blue`
- Waveform: `.orange`
- Recording indicator: `.red`

### Add More Mock Data
Edit `ActivityViewModel.swift` to add more mock activities in `loadMockActivities()`

### Modify Waveform Style
Edit `WaveformView` in `FeedView.swift` to change:
- Number of bars: Adjust `count` parameter
- Colors: Modify the `LinearGradient`
- Shape: Change `Capsule()` to `RoundedRectangle()` or `Rectangle()`

## Technical Details

- **Minimum iOS**: 17.0
- **Swift**: 5.9+
- **Dependencies**: None (uses only SwiftUI and Foundation)
- **Icons**: All SF Symbols (no asset catalog required)

## License

This is a demo application for educational and demonstration purposes.
