import 'package:equatable/equatable.dart';

import '../../../domain/entities/portfolio_entities.dart';

enum PortfolioStatus { initial, loaded }

/// Immutable state holding loaded profile data and active skill filter results.
class PortfolioState extends Equatable {
  const PortfolioState({
    this.status = PortfolioStatus.initial,
    this.profile,
    this.skillQuery = '',
    this.filteredSkillGroups = const [],
  });

  final PortfolioStatus status;
  final PortfolioProfileEntity? profile;
  final String skillQuery;
  final List<SkillGroupEntity> filteredSkillGroups;

  PortfolioState copyWith({
    PortfolioStatus? status,
    PortfolioProfileEntity? profile,
    String? skillQuery,
    List<SkillGroupEntity>? filteredSkillGroups,
  }) {
    return PortfolioState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      skillQuery: skillQuery ?? this.skillQuery,
      filteredSkillGroups: filteredSkillGroups ?? this.filteredSkillGroups,
    );
  }

  @override
  List<Object?> get props => [
        status,
        profile,
        skillQuery,
        filteredSkillGroups,
      ];
}
