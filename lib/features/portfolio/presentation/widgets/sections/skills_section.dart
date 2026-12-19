import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/portfolio/portfolio_bloc.dart';
import '../../bloc/portfolio/portfolio_event.dart';
import '../../bloc/portfolio/portfolio_state.dart';
import '../cards/skill_group_card.dart';
import 'package:prasanth_portfolio/core/widgets/section_header.dart';

class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(eyebrow: 'Technical Stack', title: 'Skills'),
        const SizedBox(height: 20),
        BlocBuilder<PortfolioBloc, PortfolioState>(
          buildWhen: (prev, curr) =>
              prev.skillQuery != curr.skillQuery ||
              prev.filteredSkillGroups != curr.filteredSkillGroups,
          builder: (context, state) {
            final visibleGroups = state.filteredSkillGroups;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: TextField(
                    controller: _searchCtrl,
                    decoration: InputDecoration(
                      hintText:
                          'Filter skills (e.g. Riverpod, Razorpay, Dio, n8n)...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: state.skillQuery.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchCtrl.clear();
                                context
                                    .read<PortfolioBloc>()
                                    .add(const PortfolioSkillFilterCleared());
                              },
                              icon: const Icon(Icons.clear_rounded),
                            )
                          : null,
                      isDense: true,
                    ),
                    onChanged: (val) => context
                        .read<PortfolioBloc>()
                        .add(PortfolioSkillQueryChanged(val)),
                  ),
                ),
                const SizedBox(height: 20),
                if (visibleGroups.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('No skill categories matched your search.'),
                    ),
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < visibleGroups.length; i++) ...[
                        SkillGroupCard(
                          group: visibleGroups[i],
                          query: state.skillQuery,
                        ),
                        if (i < visibleGroups.length - 1)
                          const SizedBox(height: 16),
                      ],
                    ],
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
