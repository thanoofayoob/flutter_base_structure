enum Flavor { dev, uat, prod }

class F {
  static late final Flavor appFlavor;

  static String get name => appFlavor.name;

  static String get title {
    switch (appFlavor) {
      case Flavor.dev:
        return 'App Dev';
      case Flavor.uat:
        return 'App UAT';
      case Flavor.prod:
        return 'App';
    }
  }

  static String get baseUrl {
    switch (appFlavor) {
      case Flavor.dev:
        return 'https://dev.api.example.com';
      case Flavor.uat:
        return 'https://uat.api.example.com';
      case Flavor.prod:
        return 'https://api.example.com';
    }
  }
}
