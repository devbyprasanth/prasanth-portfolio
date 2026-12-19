import 'package:equatable/equatable.dart';

/// User actions handled by [PortfolioBloc].
sealed class PortfolioEvent extends Equatable {
  const PortfolioEvent();

  @override
  List<Object?> get props => const [];
}

/// Loads initial portfolio profile data on startup.
final class PortfolioStarted extends PortfolioEvent {
  const PortfolioStarted();
}

/// Filters skill groups as the user types in the search box.
final class PortfolioSkillQueryChanged extends PortfolioEvent {
  const PortfolioSkillQueryChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}

/// Resets the skill search filter back to all groups.
final class PortfolioSkillFilterCleared extends PortfolioEvent {
  const PortfolioSkillFilterCleared();
}
