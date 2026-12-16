import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const interLicenseAsset = 'assets/fonts/inter/OFL.txt';

/// Adds licenses of bundled assets that pub packages do not cover.
void registerAppLicenses() {
  LicenseRegistry.addLicense(_interLicense);
}

Stream<LicenseEntry> _interLicense() async* {
  final text = await rootBundle.loadString(interLicenseAsset);
  yield LicenseEntryWithLineBreaks(const ['Inter'], text);
}
