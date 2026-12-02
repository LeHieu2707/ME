# ME Flutter app

## Requirements

- Flutter 3.50.1 stable or a compatible version satisfying the Dart SDK constraint in `pubspec.yaml`.
- A configured development target. The current S0 environment uses Chrome for the local bootstrap smoke test; Android/iOS builds still require their platform toolchains.

## Run without Supabase configuration

This verifies the app starts and reports missing development configuration:

```powershell
flutter pub get
flutter run -d chrome
```

## Run against Supabase Dev

Create a local `.env.local.json` file in this directory (the repository ignores `.env.*` files):

```json
{
  "SUPABASE_URL": "https://YOUR_PROJECT_REF.supabase.co",
  "SUPABASE_PUBLISHABLE_KEY": "YOUR_CLIENT_KEY"
}
```

Run with the local configuration:

```powershell
flutter run -d chrome --dart-define-from-file=.env.local.json
```

`SUPABASE_ANON_KEY` is also accepted as a fallback. Never use a `service_role_key` or commit project-specific values.

The app initializes the Supabase client and sends a read-only request to the Auth health endpoint. A failed or missing configuration is shown explicitly and is not reported as a successful connection.

## Verify

```powershell
flutter analyze
flutter test
```
