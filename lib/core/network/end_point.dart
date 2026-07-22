class EndPoints {
  static const String baseUrl = 'https://api.weatherapi.com/v1/';

  static const String apiKey = String.fromEnvironment(
    'WEATHER_API_KEY',
    defaultValue: '6f27a7b9512c4882a45162444252101',
  );

  static const String currentWeather = 'current.json';
  static const String searchCities = 'search.json';
}
