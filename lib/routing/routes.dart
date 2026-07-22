class Route {
  String name;
  String path;

  Route({required this.name, required this.path});
}

class Routes {
  static final Route splash = Route(name: 'splash', path: '/');
  static final Route home = Route(name: 'home', path: '/home');
  static final Route weather = Route(name: 'weather', path: '/weather');
}
