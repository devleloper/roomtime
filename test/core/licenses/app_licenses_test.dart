import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roomtime/core/licenses/app_licenses.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(LicenseRegistry.reset);
  tearDown(LicenseRegistry.reset);

  test('registers the bundled Inter font license', () async {
    registerAppLicenses();

    final entries = await LicenseRegistry.licenses.toList();
    final inter = entries.where((entry) => entry.packages.contains('Inter'));

    expect(inter, hasLength(1));
    final text = inter.single.paragraphs.map((p) => p.text).join('\n');
    expect(text, contains('SIL OPEN FONT LICENSE'));
  });
}
