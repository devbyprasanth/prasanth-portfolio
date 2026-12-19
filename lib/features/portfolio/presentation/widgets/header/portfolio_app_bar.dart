import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../bloc/theme/theme_cubit.dart';
import 'package:prasanth_portfolio/core/widgets/brand_logo.dart';
import 'nav_section_item.dart';
import 'theme_mode_switch.dart';

class PortfolioAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PortfolioAppBar({
    super.key,
    required this.displayName,
    required this.isDesktop,
    required this.navSections,
    required this.onBrandTap,
    required this.onNavigate,
  });

  final String displayName;
  final bool isDesktop;
  final List<NavSectionItem> navSections;
  final VoidCallback onBrandTap;
  final ValueChanged<GlobalKey> onNavigate;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final isDark = context.select((ThemeCubit cubit) => cubit.state.isDarkMode);
    final navBg = isDark ? AppColors.darkNavBg : AppColors.lightNavBg;

    return RepaintBoundary(
      child: Container(
        decoration: BoxDecoration(
          color: navBg,
          border: Border(
            bottom: BorderSide(color: Theme.of(context).dividerColor),
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? 20 : 12,
                ),
                child: Row(
                  children: [
                    if (isDesktop) ...[
                      BrandLogo(
                        displayName: displayName,
                        onTap: onBrandTap,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: navSections
                                  .map(
                                    (item) => Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 2,
                                      ),
                                      child: TextButton(
                                        onPressed: () =>
                                            onNavigate(item.sectionKey),
                                        child: Text(item.label),
                                      ),
                                    ),
                                  )
                                  .toList(growable: false),
                            ),
                          ),
                        ),
                      ),
                    ] else
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: BrandLogo(
                            displayName: displayName,
                            onTap: onBrandTap,
                          ),
                        ),
                      ),
                    const SizedBox(width: 8),
                    ThemeModeSwitch(
                      isDarkMode: isDark,
                      onChanged: () => context.read<ThemeCubit>().toggleTheme(),
                    ),
                    if (!isDesktop) ...[
                      const SizedBox(width: 4),
                      Builder(
                        builder: (ctx) => IconButton(
                          onPressed: () => Scaffold.of(ctx).openEndDrawer(),
                          icon: const Icon(Icons.menu_rounded),
                          tooltip: 'Menu',
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
