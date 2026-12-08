enum Flavour { DEMO, LIVE }

class F {
  static Flavour? appFlavour;

  static String get title {
    switch (appFlavour) {
        case Flavour.DEMO:
        return "UMTC DEMO";
      case Flavour.LIVE:
        return "UMTC";
      default:
        return "UMTC DEMO";
    }
  }
}
