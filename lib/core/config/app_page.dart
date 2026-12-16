enum AppPage {
  privacy('/privacy'),
  support('/support');

  final String path;

  const AppPage(this.path);
}

typedef AppPageUrl = Uri Function(AppPage page);
