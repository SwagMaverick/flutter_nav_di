# flutter_nav_di

A Flutter project demonstrating AutoRoute navigation and dependency injection with get_it and injectable.

## Run

```bash
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Notes

- Splash screen shows for 2 seconds before navigating to the home shell.
- Home screen lists sample items and navigates to detail with an item id.
- Profile screen is reachable from the bottom navigation and is guarded by a simple auth flag.
- Item status is displayed with a colored chip through an enum extension.
