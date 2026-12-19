import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/dependency_injection/injection_container.dart';
import 'package:prasanth_portfolio/core/theme/portfolio_theme.dart';
import 'package:prasanth_portfolio/features/contact/presentation/bloc/contact_cubit.dart';
import 'package:prasanth_portfolio/features/portfolio/presentation/bloc/portfolio/portfolio_bloc.dart';
import 'package:prasanth_portfolio/features/portfolio/presentation/bloc/theme/theme_cubit.dart';
import 'package:prasanth_portfolio/features/portfolio/presentation/bloc/theme/theme_state.dart';
import 'package:prasanth_portfolio/features/portfolio/presentation/pages/portfolio_home_page.dart';
import 'package:prasanth_portfolio/features/splash/presentation/pages/portfolio_splash_overlay.dart';

void main() {
  runApp(const PrasanthPortfolioApp());
}

class PrasanthPortfolioApp extends StatelessWidget {
  const PrasanthPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(
          create: (_) => InjectionContainer.createThemeCubit(),
        ),
        BlocProvider<PortfolioBloc>(
          create: (_) => InjectionContainer.createPortfolioBloc(),
        ),
        BlocProvider<ContactCubit>(
          create: (_) => InjectionContainer.createContactCubit(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            title: 'Prasanth K — Flutter Developer Portfolio',
            debugShowCheckedModeBanner: false,
            theme: PortfolioTheme.lightTheme,
            darkTheme: PortfolioTheme.darkTheme,
            themeMode: themeState.themeMode,
            themeAnimationDuration: Duration.zero,
            home: const PortfolioSplashOverlay(child: PortfolioHomePage()),
          );
        },
      ),
    );
  }
}
