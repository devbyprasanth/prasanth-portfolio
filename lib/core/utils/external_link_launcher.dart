import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens external URLs/mailto/tel links with clipboard fallback on failure.
abstract final class ExternalLinkLauncher {
  static Future<void> launch(
    BuildContext context,
    String rawUrl, {
    String? fallbackCopyText,
  }) async {
    final uri = Uri.tryParse(rawUrl);
    var launched = false;
    if (uri != null) {
      try {
        launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (_) {
        launched = false;
      }
    }
    if (!launched && context.mounted) {
      if (fallbackCopyText != null && fallbackCopyText.isNotEmpty) {
        await Clipboard.setData(ClipboardData(text: fallbackCopyText));
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Copied to clipboard: $fallbackCopyText')),
          );
        }
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Could not open $rawUrl')));
      }
    }
  }
}
