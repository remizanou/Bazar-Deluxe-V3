// import 'package:url_launcher/url_launcher.dart';
//
// Future<void> OpenWhatsApp({
//   required String phone,
// }) async {
//   final uri = Uri.parse(
//     "whatsapp://send?phone=$phone",
//   );
//
//   if (await canLaunchUrl(uri)) {
//     await launchUrl(uri);
//   } else {
//     // fallback web
//     final webUri = Uri.parse(
//       "https://wa.me/$phone",
//     );
//     await launchUrl(webUri, mode: LaunchMode.externalApplication);
//   }
// }
//
// Future<void> LunchUrl({required String url}) async {
//   final uri = Uri.parse(url);
//
//   if (await canLaunchUrl(uri)) {
//     await launchUrl(uri);
//   } else {
//     print("error during lunch");
//   }
// }