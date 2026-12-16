import 'package:roomtime/core/utils/dev_log.dart';
import 'package:url_launcher/url_launcher.dart';

typedef OpenUrl = Future<bool> Function(Uri url);

Future<bool> openExternalUrl(Uri url) async {
  try {
    return await launchUrl(url, mode: LaunchMode.externalApplication);
  } catch (error) {
    devLog('Could not open ${url.path}', name: 'openUrl', error: error);
    return false;
  }
}
