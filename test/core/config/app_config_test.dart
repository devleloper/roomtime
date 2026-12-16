import 'package:roomtime/core/config/app_config.dart';
import 'package:roomtime/core/config/app_page.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('uses API_BASE_URL and strips trailing slashes', () {
    final config = AppConfig.resolve(apiBaseUrl: 'http://localhost:8080/');
    expect(config.apiV1, 'http://localhost:8080/v1');
  });

  test('falls back to the web origin when API_BASE_URL is empty', () {
    final config = AppConfig.resolve(
      apiBaseUrl: '',
      webOrigin: 'https://calls.example.com',
    );
    expect(config.apiV1, 'https://calls.example.com/v1');
  });

  test('fails fast without API_BASE_URL outside the web', () {
    expect(() => AppConfig.resolve(apiBaseUrl: ''), throwsStateError);
  });

  test('rejects non-http values', () {
    expect(
      () => AppConfig.resolve(apiBaseUrl: 'localhost:8080'),
      throwsStateError,
    );
    expect(
      () => AppConfig.resolve(apiBaseUrl: 'ftp://x.test'),
      throwsStateError,
    );
  });

  group('pageUrl', () {
    test('uses the API host', () {
      final config = AppConfig.resolve(
        apiBaseUrl: 'https://rooms.example.com:8443/api/?x=1#y',
      );
      expect(
        config.pageUrl(AppPage.privacy),
        Uri.parse('https://rooms.example.com:8443/privacy'),
      );
      expect(
        config.pageUrl(AppPage.support),
        Uri.parse('https://rooms.example.com:8443/support'),
      );
    });

    test('uses the page origin when the web build omits the API host', () {
      final config = AppConfig.resolve(
        apiBaseUrl: '',
        webOrigin: 'https://rooms.example.com',
      );
      expect(
        config.pageUrl(AppPage.privacy),
        Uri.parse('https://rooms.example.com/privacy'),
      );
    });

    test('has a path only: no query or fragment', () {
      final url = AppConfig.resolve(
        apiBaseUrl: 'http://localhost:8080/?code=abc',
      ).pageUrl(AppPage.support);
      expect(url.toString(), 'http://localhost:8080/support');
      expect(url.hasQuery, isFalse);
      expect(url.hasFragment, isFalse);
    });
  });
}
