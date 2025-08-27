import 'package:bookly_mvvm/Core/Methods/my_custom_snack_bar_method.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> myCustomLaunchUrLMethod(context, String? urL) async {
  if (urL != null) {
    Uri uri = Uri.parse(urL);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      myCustomSnackBarMethod(context, "Can't Launch UrL.");
    }
  }
}
