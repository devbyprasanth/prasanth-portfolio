import 'dart:ui_web' as ui_web;

import 'package:material_ui/material_ui.dart';
import 'package:web/web.dart' as web;

import 'package:prasanth_portfolio/core/constants/app_assets.dart';
import 'package:prasanth_portfolio/features/portfolio/domain/entities/portfolio_entities.dart';

const String _viewType = 'prasanth-resume-pdf-frame';
bool _registered = false;

void _ensureRegistered() {
  if (_registered) return;
  _registered = true;
  ui_web.platformViewRegistry.registerViewFactory(_viewType, (int viewId) {
    final iframe = web.HTMLIFrameElement()
      ..src = '${AppAssets.webResumePdf}#view=FitH'
      ..title = 'PRASANTH K Resume PDF'
      ..style.border = 'none'
      ..style.width = '100%'
      ..style.height = '100%'
      ..style.borderRadius = '10px'
      ..style.backgroundColor = '#ffffff';
    return iframe;
  });
}

bool get supportsDirectWebPdfEmbed => true;

void triggerDirectPdfDownload() {
  final anchor = web.HTMLAnchorElement()
    ..href = AppAssets.webResumePdf
    ..download = 'PRASANTH K.pdf'
    ..style.display = 'none';
  web.document.body?.appendChild(anchor);
  anchor.click();
  anchor.remove();
}

class ResumePdfPane extends StatelessWidget {
  const ResumePdfPane({
    super.key,
    required this.profile,
  });

  final PortfolioProfileEntity profile;

  @override
  Widget build(BuildContext context) {
    _ensureRegistered();
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: const HtmlElementView(viewType: _viewType),
    );
  }
}
