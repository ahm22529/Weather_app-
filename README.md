# Weather App

Flutter weather app with city search, live location weather, adaptive layouts, Cubit state management, and Hive offline cache.

## Features

- Current weather by city (WeatherAPI)
- Autocomplete city suggestions
- My location weather (GPS + geocoding)
- Offline fallback from last location cache
- Splash / Home / Search flow
- Mobile, tablet, and desktop layouts

## Run

```bash
flutter pub get
flutter run
```

Optional API key override:

```bash
flutter run --dart-define=WEATHER_API_KEY=your_key
```
