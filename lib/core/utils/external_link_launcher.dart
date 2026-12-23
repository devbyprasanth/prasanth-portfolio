import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class ExternalLinkLauncher {
  ExternalLinkLauncher._();

  static Future<void> launch(
    BuildContext context,
    String url, {
    String? fallbackCopyText,
  }) async {
    final uri = Uri.tryParse(url);
    try {
      if (uri != null &&
          await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        return;
      }
    } catch (_) {}

    final copyText = fallbackCopyText;
    final hasCopy = copyText != null && copyText.isNotEmpty;
    if (hasCopy) await Clipboard.setData(ClipboardData(text: copyText));
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(hasCopy ? 'Copied: $copyText' : 'Could not open $url'),
      ),
    );
  }
}
