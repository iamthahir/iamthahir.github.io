import 'package:url_launcher/url_launcher.dart';

/// Opens [url] in the browser / external app.
void openUrl(String url) {
  launchUrl(Uri.parse(url));
}
