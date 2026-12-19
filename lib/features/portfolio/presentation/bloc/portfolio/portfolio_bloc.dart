import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/portfolio_entities.dart';
import '../../../domain/repositories/portfolio_repository.dart';
import 'portfolio_event.dart';
import 'portfolio_state.dart';

/// Loads portfolio profile data and manages skill search filtering.
class PortfolioBloc extends Bloc<PortfolioEvent, PortfolioState> {
  PortfolioBloc(this._repository) : super(const PortfolioState()) {
    on<PortfolioStarted>(_onStarted);
    on<PortfolioSkillQueryChanged>(_onSkillQueryChanged);
    on<PortfolioSkillFilterCleared>(_onSkillFilterCleared);
  }

  final PortfolioRepository _repository;

  void _onStarted(PortfolioStarted event, Emitter<PortfolioState> emit) {
    final profile = _repository.getPortfolioProfile();
    emit(
      state.copyWith(
        status: PortfolioStatus.loaded,
        profile: profile,
        filteredSkillGroups: profile.skillGroups,
      ),
    );
  }

  void _onSkillQueryChanged(
    PortfolioSkillQueryChanged event,
    Emitter<PortfolioState> emit,
  ) {
    final profile = state.profile;
    if (profile == null) return;
    emit(
      state.copyWith(
        skillQuery: event.query,
        filteredSkillGroups: _filterSkills(profile.skillGroups, event.query),
      ),
    );
  }

  void _onSkillFilterCleared(
    PortfolioSkillFilterCleared event,
    Emitter<PortfolioState> emit,
  ) {
    final profile = state.profile;
    if (profile == null) return;
    emit(
      state.copyWith(
        skillQuery: '',
        filteredSkillGroups: profile.skillGroups,
      ),
    );
  }

  List<SkillGroupEntity> _filterSkills(
    List<SkillGroupEntity> groups,
    String rawQuery,
  ) {
    final query = rawQuery.trim().toLowerCase();
    if (query.isEmpty) return groups;
    return groups
        .where(
          (group) =>
              group.category.toLowerCase().contains(query) ||
              group.skills.any((skill) => skill.toLowerCase().contains(query)),
        )
        .toList(growable: false);
  }
}
