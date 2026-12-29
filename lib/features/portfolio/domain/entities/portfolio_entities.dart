import 'package:equatable/equatable.dart';

/// Pure-Dart icon keys mapped to Material icons in presentation.
enum PortfolioIconKey {
  storefront,
  castForEducation,
  deliveryDining,
  workOutline,
  smartToy,
  accountTree,
  code,
  layers,
  syncAlt,
  storage,
  analytics,
  security,
  autoAwesome,
  rocketLaunch,
  phoneAndroid,
  accountTreeOutlined,
  psychology,
  cloudDone,
  calendarCheck,
  verified,
  bolt,
}

class BannerPillarEntity extends Equatable {
  const BannerPillarEntity({
    required this.title,
    required this.subtitle,
    required this.iconKey,
  });

  final String title;
  final String subtitle;
  final PortfolioIconKey iconKey;

  @override
  List<Object?> get props => [title, subtitle, iconKey];
}

class BannerMetricEntity extends Equatable {
  const BannerMetricEntity({
    required this.label,
    required this.iconKey,
  });

  final String label;
  final PortfolioIconKey iconKey;

  @override
  List<Object?> get props => [label, iconKey];
}

class ProjectEntity extends Equatable {
  const ProjectEntity({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.iconKey,
    required this.summary,
    required this.highlights,
    required this.techStack,
    this.isInternalRnD = false,
    this.liveUrl,
    this.apkUrl,
  });

  final String id;
  final String title;
  final String subtitle;
  final String badge;
  final PortfolioIconKey iconKey;
  final String summary;
  final List<String> highlights;
  final List<String> techStack;
  final bool isInternalRnD;
  final String? liveUrl;
  final String? apkUrl;

  @override
  List<Object?> get props => [
        id,
        title,
        subtitle,
        badge,
        iconKey,
        summary,
        highlights,
        techStack,
        isInternalRnD,
        liveUrl,
        apkUrl,
      ];
}

class SkillGroupEntity extends Equatable {
  const SkillGroupEntity({
    required this.category,
    required this.iconKey,
    required this.skills,
  });

  final String category;
  final PortfolioIconKey iconKey;
  final List<String> skills;

  @override
  List<Object?> get props => [category, iconKey, skills];
}

class ExperienceRoleEntity extends Equatable {
  const ExperienceRoleEntity({
    required this.title,
    required this.period,
    required this.detail,
  });

  final String title;
  final String period;
  final String detail;

  @override
  List<Object?> get props => [title, period, detail];
}

class EducationEntity extends Equatable {
  const EducationEntity({
    required this.degree,
    required this.institution,
    required this.university,
    required this.period,
    required this.score,
  });

  final String degree;
  final String institution;
  final String university;
  final String period;
  final String score;

  @override
  List<Object?> get props => [degree, institution, university, period, score];
}

/// Complete domain model for the portfolio screen.
class PortfolioProfileEntity extends Equatable {
  const PortfolioProfileEntity({
    required this.fullName,
    required this.displayName,
    required this.headline,
    required this.bannerTitlePrefix,
    required this.bannerTitleAccent,
    required this.bannerSubtitle,
    required this.bannerTagline,
    required this.bannerPillars,
    required this.bannerMetrics,
    required this.email,
    required this.phone,
    required this.phoneDial,
    required this.location,
    required this.linkedinDisplay,
    required this.linkedinUrl,
    required this.githubDisplay,
    required this.githubUrl,
    required this.websiteDisplay,
    required this.websiteUrl,
    required this.availability,
    required this.summary,
    required this.company,
    required this.companyLocation,
    required this.overallRole,
    required this.overallPeriod,
    required this.achievementTitle,
    required this.achievementDescription,
    required this.projects,
    required this.personalProjects,
    required this.skillGroups,
    required this.experienceRoles,
    required this.education,
  });

  final String fullName;
  final String displayName;
  final String headline;
  final String bannerTitlePrefix;
  final String bannerTitleAccent;
  final String bannerSubtitle;
  final String bannerTagline;
  final List<BannerPillarEntity> bannerPillars;
  final List<BannerMetricEntity> bannerMetrics;
  final String email;
  final String phone;
  final String phoneDial;
  final String location;
  final String linkedinDisplay;
  final String linkedinUrl;
  final String githubDisplay;
  final String githubUrl;
  final String websiteDisplay;
  final String websiteUrl;
  final String availability;
  final String summary;
  final String company;
  final String companyLocation;
  final String overallRole;
  final String overallPeriod;
  final String achievementTitle;
  final String achievementDescription;
  final List<ProjectEntity> projects;
  final List<ProjectEntity> personalProjects;
  final List<SkillGroupEntity> skillGroups;
  final List<ExperienceRoleEntity> experienceRoles;
  final List<EducationEntity> education;

  @override
  List<Object?> get props => [
        fullName,
        displayName,
        headline,
        bannerTitlePrefix,
        bannerTitleAccent,
        bannerSubtitle,
        bannerTagline,
        bannerPillars,
        bannerMetrics,
        email,
        phone,
        phoneDial,
        location,
        linkedinDisplay,
        linkedinUrl,
        githubDisplay,
        githubUrl,
        websiteDisplay,
        websiteUrl,
        availability,
        summary,
        company,
        companyLocation,
        overallRole,
        overallPeriod,
        achievementTitle,
        achievementDescription,
        projects,
        personalProjects,
        skillGroups,
        experienceRoles,
        education,
      ];
}
