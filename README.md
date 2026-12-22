# capstonebaru

A new Flutter project.

## Google sign-in

Google sign-in is available from both the sign-in and sign-up screens. Firebase
Auth creates a user automatically the first time a Google account is used.

Before running the app, enable the Google provider under
**Firebase Console → Authentication → Sign-in method**. For Android, make sure
the app's SHA-1 certificate is registered in Firebase and refresh
`android/app/google-services.json` after changing Firebase app settings. For
iOS, the OAuth client IDs and callback URL scheme are configured in
`ios/Runner/Info.plist`. For web, add the app's local and deployed domains to
Firebase Authentication's authorized domains.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
