import 'package:url_launcher/url_launcher.dart';

class WhatsappLauncher {
  WhatsappLauncher._();

  static Future<void> openChat({
    required String phoneNumber,
    String? message,
  }) async {
    // Remove non-digit characters and ensure it starts with country code
    final cleaned = phoneNumber.replaceAll(RegExp(r'\D'), '');
    final number = cleaned.startsWith('0')
        ? '62${cleaned.substring(1)}'
        : cleaned.startsWith('62')
            ? cleaned
            : '62$cleaned';

    final encoded = message != null ? Uri.encodeComponent(message) : '';
    final uri = Uri.parse('https://wa.me/$number${message != null ? '?text=$encoded' : ''}');

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  static Future<void> openChatForProject({
    required String phoneNumber,
    required String kreatorName,
    required String umkmName,
    required String projectTitle,
    required int offerPrice,
  }) async {
    final message =
        'Halo $kreatorName, saya $umkmName dari Kolabora. '
        'Saya tertarik dengan penawaran Anda untuk project "$projectTitle" '
        'sebesar Rp${_formatPrice(offerPrice)}. '
        'Mari kita diskusikan lebih lanjut!';
    await openChat(phoneNumber: phoneNumber, message: message);
  }

  static String _formatPrice(int price) {
    if (price >= 1000000) {
      return '${(price / 1000000).toStringAsFixed(price % 1000000 == 0 ? 0 : 1)}jt';
    } else if (price >= 1000) {
      return '${(price / 1000).toStringAsFixed(0)}rb';
    }
    return price.toString();
  }
}
