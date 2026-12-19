import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';

class PortfolioFooter extends StatelessWidget {
  const PortfolioFooter({
    super.key,
    required this.fullName,
  });

  final String fullName;

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;
    final footerStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.lightSubtleMutedText,
        );

    return Column(
      children: [
        const Divider(),
        const SizedBox(height: 20),
        Text(
          '$fullName · Built with Flutter for Android, iOS & Web',
          textAlign: TextAlign.center,
          style: footerStyle,
        ),
        const SizedBox(height: 6),
        Text(
          '© $year $fullName. All rights reserved.',
          textAlign: TextAlign.center,
          style: footerStyle?.copyWith(fontSize: 12),
        ),
      ],
    );
  }
}
