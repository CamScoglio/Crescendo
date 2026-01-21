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
├── StravaForMusicApp.swift              # App entry point
├── Models/
│   └── Activity.swift                   # Activity data model
├── ViewModels/
│   └── ActivityViewModel.swift          # Observable view model
├── Views/
│   ├── ContentView.swift                # Main TabView navigation
│   ├── FeedView.swift                   # Activity feed
│   ├── RecorderView.swift               # Recording screen
│   └── SessionSummaryView.swift         # Post-recording summary form
└── Components/
    ├── ActivityCardView.swift           # Feed activity card
    ├── WaveformView.swift               # Static waveform visualizer
    ├── LiveWaveformView.swift           # Animated recording waveform
    ├── StatItemView.swift               # Stats display component
    └── RecordButton.swift               # Record/stop button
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
5. Create another group named `Components`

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
Add the following files (use **SwiftUI View** template):
- `ContentView.swift`
- `FeedView.swift`
- `RecorderView.swift`
- `SessionSummaryView.swift`

**For the Components folder:**
Add the following files (use **SwiftUI View** template):
- `ActivityCardView.swift`
- `WaveformView.swift`
- `LiveWaveformView.swift`
- `StatItemView.swift`
- `RecordButton.swift`

### Step 5: Build and Run

1. Select a simulator (iPhone 15 Pro recommended) from the device dropdown
2. Press `⌘R` to build and run
3. The app should compile and launch in the simulator

## Quick Copy-Paste Alternative

If you prefer a faster setup:

1. Create the Xcode project as described in Step 1
2. In Finder, navigate to your project folder
3. Copy the entire folder structure (`Models/`, `ViewModels/`, `Views/`, `Components/`) into your Xcode project folder
4. In Xcode, right-click on your project → **Add Files to "StravaForMusic"**
5. Select all the folders and check **"Create groups"**
6. Build and run

## Troubleshooting

### "Cannot find 'ActivityViewModel' in scope"
- Ensure all files are added to the correct target
- Check each file in Project Navigator → File Inspector → Target Membership

### "Cannot find 'WaveformView' in scope"
- Make sure all Component files are added to the project
- Verify they're included in the app target

### Preview not working
- Make sure `#Preview` macro is at the bottom of view files
- Try cleaning build folder: `⌘⇧K`

### Build errors
- Clean build folder: **Product → Clean Build Folder** (`⌘⇧K`)
- Close and reopen Xcode if issues persist

## Customization Tips

### Change Color Theme
Edit the accent colors in the component files:
- Primary action: `.blue` (in `RecordButton.swift`)
- Waveform: `.orange` (in `WaveformView.swift`)
- Recording indicator: `.red` (in `RecorderView.swift`)
- Live waveform: `.blue` to `.purple` gradient (in `LiveWaveformView.swift`)

### Add More Mock Data
Edit `ActivityViewModel.swift` to add more mock activities in `loadMockActivities()`

### Modify Waveform Style
Edit `WaveformView.swift` to change:
- Bar colors: Modify the `barColor` property
- Bar spacing: Adjust `barSpacing` property
- Shape: Change `Capsule()` to `RoundedRectangle()` or `Rectangle()`

## Technical Details

- **Minimum iOS**: 17.0
- **Swift**: 5.9+
- **Dependencies**: None (uses only SwiftUI and Foundation)
- **Icons**: All SF Symbols (no asset catalog required)

## Architecture

The app follows standard SwiftUI patterns:

- **Models**: Plain Swift structs for data representation
- **ViewModels**: `ObservableObject` classes for state management
- **Views**: SwiftUI views for screens and navigation
- **Components**: Reusable UI components

## License

This is a demo application for educational and demonstration purposes.
