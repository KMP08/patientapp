# BHMCI Care - Patient App

A Flutter application for Bubukal Highway Maternity Clinic Inc. patients to manage their pregnancy journey.

## Features

- **Patient Login**: Secure authentication for patients
- **Home Dashboard**: Overview of pregnancy progress and upcoming appointments
- **Mom Tracking**: Monitor maternal health and wellness
- **Baby Tracking**: Track baby's development and milestones
- **Medical Records**: Access and view medical records and test results
- **Appointments**: View and manage clinic appointments
- **Emergency Contacts**: Quick access to emergency contacts
- **Discover**: Health tips and educational content
- **Notifications**: Real-time updates and reminders
- **Profile Management**: Update personal information and settings

## Getting Started

### Prerequisites
- Flutter SDK (>=3.9.0 <4.0.0)
- Dart SDK

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── design/          # Design tokens and theme
├── models/          # Data models
├── screens/         # App screens (Patient features only)
├── widgets/         # Reusable UI components
└── main.dart        # App entry point
```

## Technologies Used

- Flutter
- Lucide Flutter (Icons)
- Google Fonts
- Image Picker
- URL Launcher
- Intl (Date formatting)

## Note

This is the patient-facing application. Admin features have been separated into a different project.
