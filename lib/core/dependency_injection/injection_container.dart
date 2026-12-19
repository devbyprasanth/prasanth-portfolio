import 'package:prasanth_portfolio/features/contact/presentation/bloc/contact_cubit.dart';
import 'package:prasanth_portfolio/features/portfolio/data/datasources/portfolio_local_datasource.dart';
import 'package:prasanth_portfolio/features/portfolio/data/repositories/portfolio_repository_impl.dart';
import 'package:prasanth_portfolio/features/portfolio/domain/repositories/portfolio_repository.dart';
import 'package:prasanth_portfolio/features/portfolio/presentation/bloc/portfolio/portfolio_bloc.dart';
import 'package:prasanth_portfolio/features/portfolio/presentation/bloc/portfolio/portfolio_event.dart';
import 'package:prasanth_portfolio/features/portfolio/presentation/bloc/theme/theme_cubit.dart';

/// Dependency Injection (DI): creates and connects DataSources, Repositories,
/// and BLoCs/Cubits in one place so UI widgets stay decoupled from data setup.
class InjectionContainer {
  InjectionContainer._();

  static final PortfolioLocalDataSource _localDataSource =
      const PortfolioLocalDataSourceImpl();

  static final PortfolioRepository _portfolioRepository =
      PortfolioRepositoryImpl(_localDataSource);

  static PortfolioBloc createPortfolioBloc() {
    return PortfolioBloc(_portfolioRepository)..add(const PortfolioStarted());
  }

  static ThemeCubit createThemeCubit() => ThemeCubit();

  static ContactCubit createContactCubit() => ContactCubit();
}
