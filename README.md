# MustaphaApp

A simple SwiftUI iOS app for learning mobile development. This project demonstrates basic navigation, state management, and folder organization in SwiftUI.

## Features
- Greets the device owner by name
- "Sign In" button records the current date/time
- Navigates to a new screen showing the sign-in time
- Organized using best practices for scalable iOS projects

## Folder Structure
```
MustaphaApp/
  App/           # App entry point (MustaphaAppApp.swift)
  Views/         # SwiftUI views (ContentView.swift, SignInView.swift)
  Models/        # Data models (empty for now)
  ViewModels/    # View logic (empty for now)
  Resources/     # Assets, localization (empty for now)
  Helpers/       # Utility files (empty for now)
  Networking/    # API/network code (empty for now)
  Tests/         # Unit/UI tests (empty for now)
  Assets.xcassets/ # Images, colors
```

## Getting Started
1. Open `MustaphaApp.xcodeproj` in Xcode.
2. Make sure all files are referenced correctly in the project navigator.
3. Select a simulator or device and click the Run button (▶️).

## How It Works
- The main screen greets you and shows a "Sign In" button.
- When you tap "Sign In," the app records the current date/time and navigates to a new screen displaying it.
- The code uses SwiftUI's `NavigationView` and programmatic navigation for a smooth experience.

## Learning Resources
- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui/)
- [Apple Developer: Getting Started with SwiftUI](https://developer.apple.com/tutorials/swiftui)

## Author
Mustapha Benhaj Miniaoui

