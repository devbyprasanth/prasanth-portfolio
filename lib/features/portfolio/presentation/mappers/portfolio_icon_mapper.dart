import 'package:material_ui/material_ui.dart';

import '../../domain/entities/portfolio_entities.dart';

/// Maps pure-domain [PortfolioIconKey] values to Material [IconData].
IconData mapPortfolioIcon(PortfolioIconKey key) {
  return switch (key) {
    PortfolioIconKey.storefront => Icons.storefront_rounded,
    PortfolioIconKey.castForEducation => Icons.cast_for_education_rounded,
    PortfolioIconKey.deliveryDining => Icons.delivery_dining_rounded,
    PortfolioIconKey.workOutline => Icons.work_outline_rounded,
    PortfolioIconKey.smartToy => Icons.smart_toy_outlined,
    PortfolioIconKey.accountTree => Icons.account_tree_outlined,
    PortfolioIconKey.code => Icons.code_rounded,
    PortfolioIconKey.layers => Icons.layers_outlined,
    PortfolioIconKey.syncAlt => Icons.sync_alt_rounded,
    PortfolioIconKey.storage => Icons.storage_rounded,
    PortfolioIconKey.analytics => Icons.analytics_outlined,
    PortfolioIconKey.security => Icons.security_rounded,
    PortfolioIconKey.autoAwesome => Icons.auto_awesome_outlined,
    PortfolioIconKey.rocketLaunch => Icons.rocket_launch_outlined,
    PortfolioIconKey.phoneAndroid => Icons.phone_android_rounded,
    PortfolioIconKey.accountTreeOutlined => Icons.account_tree_outlined,
    PortfolioIconKey.psychology => Icons.psychology_alt_outlined,
    PortfolioIconKey.cloudDone => Icons.cloud_done_outlined,
    PortfolioIconKey.calendarCheck => Icons.event_available_rounded,
    PortfolioIconKey.verified => Icons.verified_outlined,
    PortfolioIconKey.bolt => Icons.auto_awesome_rounded,
  };
}
