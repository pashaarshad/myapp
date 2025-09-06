
# Project Blueprint: Travel Alarm

## Overview

This document outlines the plan for creating a "Travel Alarm" Flutter application. The core feature of this app is to allow users to set an alarm that triggers based on their proximity to a specified geographical location.

## Core Features

*   **Location-Based Alarms:** The primary function is to set an alarm that goes off when the user reaches a destination.
*   **Map Integration:** Users will select their destination using an integrated Google Map.
*   **Geofencing:** The alarm will be triggered when the user enters a 1-kilometer radius of the selected location.
*   **Alarm Customization:** Users will have options to customize the alarm, including the sound.
*   **Real-time Location Tracking:** The app will use the device's GPS to monitor the user's current location in real-time.
*   **Intuitive UI:** The user interface will be clean, modern, and easy to navigate, resembling a familiar clock alarm interface but with location selection as the key difference.

## Plan

### Phase 1: Foundational Setup

1.  **Dependencies:** Add necessary packages to `pubspec.yaml`:
    *   `google_maps_flutter`: For map display and interaction.
    *   `geolocator`: To access the device's location.
    *   `permission_handler`: To handle location permissions gracefully.
    *   `flutter_ringtone_player`: To play alarm sounds.
    *   `provider`: For state management.
    *   `google_fonts`: For custom typography and improved UI aesthetics.
    *   `go_router`: For declarative navigation.

2.  **Project Structure:**
    *   `lib/main.dart`: App entry point, theme configuration, and routing setup.
    *   `lib/models/`: Data models (e.g., `alarm.dart`).
    *   `lib/providers/`: State management providers (e.g., `alarm_provider.dart`).
    *   `lib/screens/`: UI screens (e.g., `home_screen.dart`, `set_alarm_screen.dart`).
    *   `lib/services/`: Services for location and notifications.

3.  **Permissions:** Configure `AndroidManifest.xml` for location permissions.

4.  **Initial UI:**
    *   Create a `HomeScreen` to display the list of active alarms.
    *   Implement a `SetAlarmScreen` with a map for users to pick a location.
