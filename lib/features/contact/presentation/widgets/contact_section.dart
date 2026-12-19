import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/theme/app_colors.dart';
import 'package:prasanth_portfolio/core/theme/portfolio_theme.dart';
import 'package:prasanth_portfolio/core/utils/external_link_launcher.dart';
import 'package:prasanth_portfolio/core/widgets/effects/firework_overlay.dart';
import 'package:prasanth_portfolio/core/widgets/effects/hover_spotlight_card.dart';
import 'package:prasanth_portfolio/core/widgets/linkedin_icon.dart';
import 'package:prasanth_portfolio/core/widgets/section_header.dart';
import 'package:prasanth_portfolio/features/portfolio/domain/entities/portfolio_entities.dart';
import '../bloc/contact_cubit.dart';
import '../bloc/contact_state.dart';
import 'contact_action_tile.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({
    super.key,
    required this.profile,
    required this.width,
  });

  final PortfolioProfileEntity profile;
  final double width;

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();

  static const _subjectTemplates = [
    'Hiring Inquiry',
    'Project Collaboration',
    'Flutter + AI Consulting',
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _subjectCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendInquiryEmail(BuildContext buttonContext) async {
    FireworkOverlay.show(
      buttonContext,
      origin: FireworkOverlay.centerOf(buttonContext),
    );
    final mailtoUrl =
        context.read<ContactCubit>().buildMailtoUrl(widget.profile.email);
    await ExternalLinkLauncher.launch(
      context,
      mailtoUrl,
      fallbackCopyText: widget.profile.email,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = widget.width >= 860;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final muted = PortfolioTheme.mutedTextFor(context);
    final accent = PortfolioTheme.accentFor(context);
    final profile = widget.profile;

    final directChannelsCard = HoverSpotlightCard(
      borderRadius: 18,
      liftOffset: -2.0,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _CardHeader(
              icon: Icons.connect_without_contact_rounded,
              title: 'Direct Channels',
              subtitle: 'Reach out directly via email, phone, or LinkedIn.',
              accent: accent,
              muted: muted,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: AppColors.primaryBlue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.primaryBlue.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.verified_rounded, size: 16, color: accent),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      'Available for Full-Time · Chennai, Bengaluru & Remote',
                      style: TextStyle(
                        fontSize: 12.2,
                        fontWeight: FontWeight.w700,
                        color: accent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ContactActionTile(
              icon: Icons.email_outlined,
              label: 'Email',
              value: profile.email,
              copyValue: profile.email,
              onTap: () => ExternalLinkLauncher.launch(
                context,
                'mailto:${profile.email}',
                fallbackCopyText: profile.email,
              ),
            ),
            const SizedBox(height: 10),
            ContactActionTile(
              icon: Icons.phone_outlined,
              label: 'Mobile',
              value: profile.phone,
              copyValue: profile.phone,
              onTap: () => ExternalLinkLauncher.launch(
                context,
                'tel:${profile.phoneDial}',
                fallbackCopyText: profile.phone,
              ),
            ),
            const SizedBox(height: 10),
            ContactActionTile(
              leadingIcon: const LinkedInIcon(size: 18, outlined: true),
              label: 'LinkedIn',
              value: profile.linkedinDisplay,
              copyValue: profile.linkedinUrl,
              onTap: () => ExternalLinkLauncher.launch(
                context,
                profile.linkedinUrl,
                fallbackCopyText: profile.linkedinUrl,
              ),
            ),
            const SizedBox(height: 10),
            ContactActionTile(
              icon: Icons.location_on_outlined,
              label: 'Location',
              value: profile.location,
              onTap: () => ExternalLinkLauncher.launch(
                context,
                'https://maps.google.com/?q=Tiruvannamalai%2C+Tamil+Nadu%2C+India',
                fallbackCopyText: profile.location,
              ),
            ),
            if (isWide) const Spacer() else const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.darkSubtleBg
                    : AppColors.lightScaffoldBg,
                borderRadius: BorderRadius.circular(11),
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child: Row(
                children: [
                  Icon(Icons.schedule_rounded, size: 16, color: accent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Typically replies within a few hours to calls & emails.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: muted,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    final contactFormCard = HoverSpotlightCard(
      borderRadius: 18,
      liftOffset: -2.0,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _CardHeader(
              icon: Icons.mark_email_read_outlined,
              title: 'Send a Message',
              subtitle: 'Compose a direct email to ${profile.email}.',
              accent: accent,
              muted: muted,
            ),
            const SizedBox(height: 14),
            BlocSelector<ContactCubit, ContactState, String>(
              selector: (state) => state.subject.trim(),
              builder: (context, activeSubject) {
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _subjectTemplates.map((template) {
                    final isSelected = activeSubject == template;
                    return ChoiceChip(
                      selected: isSelected,
                      showCheckmark: false,
                      selectedColor: AppColors.primaryBlue,
                      backgroundColor: isDark
                          ? AppColors.darkFieldFill
                          : AppColors.lightFieldFill,
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.primaryBlue
                            : (isDark
                                ? AppColors.darkChipBorder
                                : AppColors.lightChipBorder),
                        width: isSelected ? 1.5 : 1,
                      ),
                      avatar: Icon(
                        isSelected ? Icons.check_rounded : Icons.bolt_rounded,
                        size: 15,
                        color: isSelected ? Colors.white : accent,
                      ),
                      label: Text(
                        template,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w600,
                          color: isSelected ? Colors.white : null,
                        ),
                      ),
                      onSelected: (_) {
                        _subjectCtrl.text = template;
                        context.read<ContactCubit>().subjectChanged(template);
                      },
                    );
                  }).toList(growable: false),
                );
              },
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _nameCtrl,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(hintText: 'Name'),
              onChanged: context.read<ContactCubit>().nameChanged,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(hintText: 'Email'),
              onChanged: context.read<ContactCubit>().emailChanged,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _subjectCtrl,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(hintText: 'Subject'),
              onChanged: context.read<ContactCubit>().subjectChanged,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _msgCtrl,
              minLines: 4,
              maxLines: 5,
              decoration: const InputDecoration(hintText: 'Message'),
              onChanged: context.read<ContactCubit>().messageChanged,
            ),
            const SizedBox(height: 18),
            Align(
              alignment: Alignment.centerLeft,
              child: Builder(
                builder: (btnCtx) => FilledButton.icon(
                  onPressed: () => _sendInquiryEmail(btnCtx),
                  icon: const Icon(Icons.send_rounded, size: 17),
                  iconAlignment: IconAlignment.end,
                  label: const Text('Send Email'),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          eyebrow: 'Contact',
          title: 'Get in Touch',
          subtitle: profile.availability,
        ),
        const SizedBox(height: 24),
        if (isWide)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: directChannelsCard),
                const SizedBox(width: 28),
                Expanded(child: contactFormCard),
              ],
            ),
          )
        else ...[
          directChannelsCard,
          const SizedBox(height: 22),
          contactFormCard,
        ],
      ],
    );
  }
}

class _CardHeader extends StatelessWidget {
  const _CardHeader({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.muted,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
  final Color muted;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: AppColors.primaryBlue.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primaryBlue.withValues(alpha: 0.35),
            ),
          ),
          child: Icon(icon, color: accent, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: muted),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
