import '../../domain/entities/portfolio_entities.dart';

/// Local static data source supplying Prasanth K's portfolio profile.
abstract interface class PortfolioLocalDataSource {
  PortfolioProfileEntity loadProfile();
}

class PortfolioLocalDataSourceImpl implements PortfolioLocalDataSource {
  const PortfolioLocalDataSourceImpl();

  static const PortfolioProfileEntity _profile = PortfolioProfileEntity(
    fullName: 'PRASANTH K',
    displayName: 'Prasanth K',
    headline: 'Flutter Developer | Mobile Application Developer (Android & iOS)',
    bannerTitlePrefix: 'FLUTTER',
    bannerTitleAccent: 'DEVELOPER',
    bannerSubtitle: 'CROSS-PLATFORM APPS & AI WORKFLOW AUTOMATION',
    bannerTagline: 'Crafting High-Performance Apps From A Single Codebase',
    bannerPillars: [
      BannerPillarEntity(
        title: 'MOBILE & WEB',
        subtitle: 'Android · iOS · Web Apps',
        iconKey: PortfolioIconKey.phoneAndroid,
      ),
      BannerPillarEntity(
        title: 'ARCHITECTURE & STATE',
        subtitle: 'BLoC · Riverpod · Clean Arch',
        iconKey: PortfolioIconKey.accountTreeOutlined,
      ),
      BannerPillarEntity(
        title: 'AI & AUTOMATION',
        subtitle: 'n8n · LangChain · RAG · Qdrant',
        iconKey: PortfolioIconKey.psychology,
      ),
      BannerPillarEntity(
        title: 'STORE DEPLOYMENT',
        subtitle: 'App Store · Play Console',
        iconKey: PortfolioIconKey.cloudDone,
      ),
    ],
    bannerMetrics: [
      BannerMetricEntity(
        label: '3+ YEARS EXP',
        iconKey: PortfolioIconKey.calendarCheck,
      ),
      BannerMetricEntity(
        label: '99.5% CRASH-FREE',
        iconKey: PortfolioIconKey.verified,
      ),
      BannerMetricEntity(
        label: 'AI + FLUTTER',
        iconKey: PortfolioIconKey.bolt,
      ),
    ],
    email: 'prasanthvj2222@gmail.com',
    phone: '+91 6383568511',
    phoneDial: '+916383568511',
    location: 'Tiruvannamalai, Tamil Nadu, India',
    linkedinDisplay: 'linkedin.com/in/prasanth-mca',
    linkedinUrl: 'https://linkedin.com/in/prasanth-mca',
    githubDisplay: 'github.com/devbyprasanth',
    githubUrl: 'https://github.com/devbyprasanth',
    websiteDisplay: 'prasanth.pages.dev',
    websiteUrl: 'https://prasanth.pages.dev',
    availability:
        'Open to full-time Flutter Developer / Mobile App Developer roles (Chennai, Bengaluru, Hybrid, or Remote)',
    summary:
        'Flutter Developer with 3+ years of experience delivering 15+ responsive, high-performance cross-platform projects (Android, iOS, and Web) across E-Commerce, EdTech, Food Delivery, and Recruitment. Specialized in Clean Architecture, reusable UI components, state management (BLoC, Riverpod, Provider), REST APIs, payment gateways, analytics tools, and interactive Lottie UI. Experienced in collaborating with UI/UX, backend, and QA teams on debugging, app security, and Play Store/App Store releases, while exploring AI workflow automation using n8n.',
    company: 'Piccosoft Software Labs India Private Limited',
    companyLocation: 'Tiruvannamalai, Tamil Nadu, India',
    overallRole: 'Mobile App Developer (Flutter)',
    overallPeriod: 'Nov 2023 – Dec 2026',
    achievementTitle: 'First Prize - Web Designing Competition (May 2023)',
    achievementDescription:
        "Won 1st place at the Symposium event hosted by King's Engineering College.",
    projects: [
      ProjectEntity(
        id: 'ecommerce',
        title: 'E-commerce Application',
        subtitle: 'Traditional Shopping & Price Negotiation Platform',
        badge: '+30% Retention · ~50% Size Cut',
        iconKey: PortfolioIconKey.storefront,
        summary:
            'Engineered dual e-commerce buying experiences across Android and iOS with dynamic templates, payment gateways, analytics, FreeRASP security, and ~50% app size reduction (65 MB to 32 MB).',
        highlights: [
          'Developed Traditional Shopping and Bargain-Based (Price Negotiation) models across monolithic and microservices backends.',
          'Integrated Razorpay and Cashfree payment gateways for secure online payments and transaction verification.',
          'Deployed advanced analytics and marketing tools such as Adjust, CleverTap, and Microsoft Clarity, boosting retention by 30%.',
          'Implemented dynamic home screen templates with customizable layouts, interconnected Lottie animations with sound effects, and a promotional Spin the Wheel game, lifting engagement by 10%.',
          'Enhanced UX with App Quick Actions, Coach Marks, and dynamic splash screens (images and Lottie animations); reduced app size by ~50% (65 MB to 32 MB) and improved performance.',
          'Built custom reusable Flutter widgets, UI animations, Dart extension methods, and a centralized theme system to update colors and styling globally from a single place.',
          'Secured app via FreeRASP to block tampering, root, emulators, debuggers, and untrusted apps.',
        ],
        techStack: [
          'Flutter',
          'Dart',
          'Razorpay',
          'Cashfree',
          'FreeRASP',
          'Adjust',
          'CleverTap',
          'Microsoft Clarity',
          'Lottie',
          'App Quick Actions',
          'Coach Marks',
        ],
      ),
      ProjectEntity(
        id: 'school',
        title: 'School Management Application',
        subtitle: '4-App Connected EdTech Ecosystem',
        badge: '4 Role-Based Apps · 15+ Modules',
        iconKey: PortfolioIconKey.castForEducation,
        summary:
            'Built a multi-role school communication and academic operations platform uniting Students, Parents, Teachers, and Admins in real time.',
        highlights: [
          'Engineered four interconnected role-based applications for students, parents, teachers, and admins across 15+ modules (subjects, resources, homework, assessments, report cards, attendance, timetables, leave requests, feedback, and school updates).',
          'Delivered interactive 3D visualizations and third-party educational games using WebView to create engaging learning experiences.',
          'Shipped push notifications and real-time chat and discussion modules using Socket.IO, WebSockets, and XMPP.',
        ],
        techStack: [
          'Flutter',
          'Socket.IO',
          'WebSockets',
          'XMPP',
          'WebView',
          '3D Visualizations',
          'FCM',
          'BLoC',
        ],
      ),
      ProjectEntity(
        id: 'restaurant',
        title: 'Restaurant & Food Delivery Application',
        subtitle: 'Multi-Branch Ordering & Live Tracking',
        badge: '5+ Branches · 99.5% Crash-Free',
        iconKey: PortfolioIconKey.deliveryDining,
        summary:
            'Created a reliable multi-branch food ordering mobile app featuring geolocation, delivery radius checks, OTP auth, and real-time order updates.',
        highlights: [
          'Created a restaurant-based food ordering application supporting 5+ branches with Google Maps integration for location selection, delivery availability checks, checkout, and order tracking.',
          'Maintained 99.5% crash-free stability and secure access with Firebase OTP Authentication, Google Analytics, Firebase Crashlytics, push notifications, order status, and stock updates.',
        ],
        techStack: [
          'Flutter',
          'Google Maps & Places',
          'Geocoding',
          'Firebase OTP',
          'Crashlytics',
          'Google Analytics',
        ],
      ),
      ProjectEntity(
        id: 'job-portal',
        title: 'Job Portal & Recruitment Application',
        subtitle: 'Candidate & Recruiter Dual-Role Platform',
        badge: 'Real-Time 1:1 & Group Chat',
        iconKey: PortfolioIconKey.workOutline,
        summary:
            'Built a dual-role hiring application connecting candidates and recruiters with role-based permissions and instant socket messaging.',
        highlights: [
          'Launched a Job Portal for candidates and recruiters with role-based authentication.',
          'Enabled real-time one-to-one and group chat using Socket.IO and WebSockets, supporting live messaging, typing indicators, online/offline status, notifications, and application updates.',
        ],
        techStack: [
          'Flutter',
          'Role-Based Auth',
          'Socket.IO',
          'WebSockets',
          'Notifications',
          'REST API',
        ],
      ),
      ProjectEntity(
        id: 'ai-assistant',
        title: 'AI-Powered Company Assistant Application',
        subtitle: 'Policy RAG Chat Assistant (Internal R&D)',
        badge: 'Internal R&D · 10+ Policy PDFs',
        iconKey: PortfolioIconKey.smartToy,
        isInternalRnD: true,
        summary:
            'Designed and built the Flutter chat client and n8n RAG pipeline allowing employees to query company shifts, insurance, and leave policies directly from PDFs.',
        highlights: [
          'Programmed an AI-powered mobile application that analyzes 10+ policy PDF documents to answer employee queries related to shifts, insurance, leave policies, attendance, and company information, delivering exact answers and reducing repetitive HR queries.',
          'Orchestrated complete AI workflows using n8n, RAG, LangChain, LLMs, Qdrant, Google Gemini AI, and API calls to analyze uploaded documents and generate relevant answers.',
          'Designed and built the complete frontend (UI, chat interface, n8n integration, API handling, and AI response display).',
        ],
        techStack: [
          'Flutter',
          'n8n',
          'RAG',
          'LangChain',
          'Qdrant',
          'Google Gemini AI',
          'LLMs',
        ],
      ),
      ProjectEntity(
        id: 'ai-workflow',
        title: 'AI Workflow Automation Application',
        subtitle: 'Automated Resume Screening & HR Alerts (Internal R&D)',
        badge: 'Internal R&D · n8n + LLMs',
        iconKey: PortfolioIconKey.accountTree,
        isInternalRnD: true,
        summary:
            'Architected automated candidate evaluation and duplicate application detection pipelines powered by n8n workflows and LLMs.',
        highlights: [
          'Architected an AI-powered resume screening workflow using n8n and LLMs to evaluate candidate resumes against job requirements and trigger automated acceptance or rejection emails.',
          'Automated duplicate application detection, candidate status updates, and admin alerts through n8n workflows.',
        ],
        techStack: [
          'n8n',
          'LLMs',
          'AI Agents',
          'Automated Screening',
          'Email Workflows',
        ],
      ),
    ],
    skillGroups: [
      SkillGroupEntity(
        category: 'Core & Web',
        iconKey: PortfolioIconKey.code,
        skills: ['Dart', 'Flutter', 'HTML', 'CSS', 'JavaScript'],
      ),
      SkillGroupEntity(
        category: 'State & Architecture',
        iconKey: PortfolioIconKey.layers,
        skills: [
          'Provider',
          'BLoC',
          'Riverpod',
          'GetX',
          'Clean Architecture',
          'MVVM',
          'MVC',
        ],
      ),
      SkillGroupEntity(
        category: 'Networking & Real-Time',
        iconKey: PortfolioIconKey.syncAlt,
        skills: [
          'REST API',
          'JSON',
          'Dio Interceptors',
          'Dio Cache Interceptor',
          'Socket.IO',
          'WebSockets',
          'XMPP',
        ],
      ),
      SkillGroupEntity(
        category: 'Local Storage',
        iconKey: PortfolioIconKey.storage,
        skills: ['SharedPreferences', 'SQLite', 'Hive'],
      ),
      SkillGroupEntity(
        category: 'Firebase & Analytics',
        iconKey: PortfolioIconKey.analytics,
        skills: [
          'Firebase Authentication',
          'Crashlytics',
          'Firebase Analytics',
          'Performance Monitoring',
          'FCM',
          'Firestore',
          'Adjust',
          'CleverTap',
          'Amplitude',
          'Microsoft Clarity',
          'Meta Pixel',
          'iOS ATT',
        ],
      ),
      SkillGroupEntity(
        category: 'Payments, Maps & Security',
        iconKey: PortfolioIconKey.security,
        skills: [
          'Razorpay',
          'Cashfree',
          'Google Maps & Places API',
          'Geocoding',
          'Deep Linking (App Links)',
          'FreeRASP (Tamper Protection)',
          'Data Encryption (Crypto)',
          'R8/ProGuard Code Obfuscation',
        ],
      ),
      SkillGroupEntity(
        category: 'AI & Workflow Automation',
        iconKey: PortfolioIconKey.autoAwesome,
        skills: ['n8n', 'LangChain', 'LLMs', 'RAG', 'Qdrant', 'AI Agents'],
      ),
      SkillGroupEntity(
        category: 'Developer Tools, Cloud & IDEs',
        iconKey: PortfolioIconKey.rocketLaunch,
        skills: [
          'Git',
          'GitHub',
          'Docker',
          'Cloudflare',
          'Postman',
          'Android Studio',
          'VS Code',
          'Xcode',
          'Cursor',
          'Kiro',
          'Antigravity',
          'Claude',
          'Codex',
        ],
      ),
      SkillGroupEntity(
        category: 'UI/UX & Design Tools',
        iconKey: PortfolioIconKey.layers,
        skills: ['UI/UX Design', 'Figma', 'Adobe XD'],
      ),
      SkillGroupEntity(
        category: 'Build & Deployment',
        iconKey: PortfolioIconKey.cloudDone,
        skills: [
          'APK',
          'AAB',
          'IPA',
          'CI/CD',
          'Google Play Console',
          'Apple App Store Connect',
          'TestFlight',
        ],
      ),
    ],
    experienceRoles: [
      ExperienceRoleEntity(
        title: 'Software Developer',
        period: 'Jul 2025 – Dec 2026',
        detail:
            'Dual-model E-Commerce (Traditional & Bargain), Razorpay/Cashfree gateways, Adjust/CleverTap/Clarity (+30% retention), ~50% app size cut (65 MB to 32 MB), FreeRASP security, centralized theming, and internal AI workflow R&D (n8n, RAG, LangChain, Qdrant).',
      ),
      ExperienceRoleEntity(
        title: 'Associate Software Developer',
        period: 'Nov 2023 – Jun 2025',
        detail:
            '4-app School Management ecosystem (15+ modules), multi-branch Food Delivery (Google Maps, Firebase OTP, 99.5% crash-free), Job Portal with Socket.IO/WebSockets chat, and Google Play & App Store Connect releases.',
      ),
    ],
    education: [
      EducationEntity(
        degree: 'Master of Computer Applications (MCA)',
        institution: 'Bharath Institute Faculty of Arts and Science College',
        university: 'Bharath University',
        period: '2021 – 2023',
        score: '93%',
      ),
      EducationEntity(
        degree: 'Bachelor of Computer Applications (BCA)',
        institution: 'Shanmuga Industries Arts and Science College',
        university: 'Thiruvalluvar University',
        period: '2018 – 2021',
        score: '75%',
      ),
    ],
  );

  @override
  PortfolioProfileEntity loadProfile() => _profile;
}
