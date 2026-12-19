import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/portfolio_theme.dart';
import '../../bloc/theme/theme_cubit.dart';
import 'nav_section_item.dart';

class PortfolioMobileDrawer extends StatelessWidget {
  const PortfolioMobileDrawer({
    super.key,
    required this.fullName,
    required this.navSections,
    required this.onNavigate,
    required this.onOpenResume,
  });

  final String fullName;
  final List<NavSectionItem> navSections;
  final ValueChanged<GlobalKey> onNavigate;
  final VoidCallback onOpenResume;

  @override
  Widget build(BuildContext context) {
    final accent = PortfolioTheme.accentFor(context);
    final isDark = context.select((ThemeCubit cubit) => cubit.state.isDarkMode);

    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fullName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 17,
                    ),
                  ),
                  Text(
                    'Flutter Developer · 3+ Years Exp',
                    style: TextStyle(
                      color: accent,
                      fontWeight: FontWeight.w600,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            ...navSections.map(
              (item) => ListTile(
                leading: Icon(item.icon),
                title: Text(item.label),
                onTap: () {
                  Navigator.of(context).pop();
                  onNavigate(item.sectionKey);
                },
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.picture_as_pdf_outlined),
              title: const Text('Resume PDF'),
              onTap: () {
                Navigator.of(context).pop();
                onOpenResume();
              },
            ),
            SwitchListTile(
              secondary: Icon(
                isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
              ),
              title: const Text('Dark Mode'),
              value: isDark,
              onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
            ),
          ],
        ),
      ),
    );
  }
}
