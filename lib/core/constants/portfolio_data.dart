import 'package:flutter/material.dart';

/// Editable configuration and domain data for PARAS.EXE, synced with Paras Laxkar's resume.
class PortfolioData {
  const PortfolioData._();

  static const String systemName = 'PARAS.EXE';
  static const String systemSubtitle = 'THE ARCHITECTURE OF DIGITAL EXPERIENCES';
  static const String fullName = 'PARAS LAXKAR';
  static const String role = 'Senior Flutter Developer';
  static const String experienceBadge =
      '6+ YEARS OF EXPERIENCE  ·  5M+ APP DOWNLOADS SHIPPED';
  static const String awakeningTagline = 'ENGINEERING THE UNIMAGINED.';
  static const String heroStatement =
      'Building and shipping production mobile and web applications at scale — from RCM World (5M+ downloads) to RCM POS (130K+ downloads).';

  // Verified contact details from resume & editable GitHub placeholder
  static const String location = 'Jaipur, Rajasthan, India';
  static const String email = 'Paraslaxkarh@gmail.com';
  static const String emailUrl = 'mailto:Paraslaxkarh@gmail.com';
  static const String phone = '+91 6376580780';
  static const String phoneUrl = 'tel:+916376580780';
  static const String linkedInUrl = 'https://www.linkedin.com/in/paras-laxkarh/';
  static const String gitHubUrl = 'https://github.com/paraslaxkarh';
  static const String resumeUrl = 'Paras_Laxkar_Resume.pdf';

  static const List<String> mindStoryBeats = [
    "I didn't begin with a team of Flutter developers around me.",
    'I learned independently, led development of 10+ Flutter applications at Deorwine Infotech, and owned architecture, GetX/Bloc state management, and App Store & Google Play releases.',
    'What started as learning became full-lifecycle ownership.',
    'Today, I ship production mobile and web applications at scale — including RCM World (5M+ downloads, 1M+ MAU) and RCM POS (130K+ downloads, 120K+ MAU).',
  ];

  // Engineering DNA categories & interactive graph nodes
  static const List<DnaCategory> dnaCategories = [
    DnaCategory(
      id: 'mobile',
      title: 'MOBILE ENGINEERING',
      code: 'SYS.01',
      summary:
          'Cross-platform Flutter & Dart engineering for iOS, Android, Tablet, and Web with Rive/Lottie motion and i18n accessibility.',
    ),
    DnaCategory(
      id: 'architecture',
      title: 'ARCHITECTURE & OFFLINE',
      code: 'SYS.02',
      summary:
          'Clean, layered, modular architecture with GetX, Bloc, and offline-first local storage via Hive and SQLite.',
    ),
    DnaCategory(
      id: 'backend',
      title: 'BACKEND & REAL-TIME',
      code: 'SYS.03',
      summary:
          'REST APIs, Firebase (Auth, Firestore, Crashlytics, Push Notifications), Supabase, and real-time chat & tracking.',
    ),
    DnaCategory(
      id: 'product',
      title: 'PRODUCT & CI/CD',
      code: 'SYS.04',
      summary:
          'BLE thermal printers, Google Maps, payment gateways, Fastlane & GitHub Actions CI/CD, and Play Store / App Store releases.',
    ),
  ];

  static const List<DnaNode> dnaNodes = [
    // Mobile
    DnaNode(
      id: 'flutter',
      label: 'Flutter',
      categoryId: 'mobile',
      position: Offset(0.24, 0.28),
      connections: ['dart', 'android', 'ios', 'flutter_web', 'clean_arch'],
      description:
          'Core cross-platform framework powering 10+ production mobile, tablet & web apps.',
    ),
    DnaNode(
      id: 'dart',
      label: 'Dart',
      categoryId: 'mobile',
      position: Offset(0.14, 0.44),
      connections: ['flutter', 'bloc', 'getx', 'dio'],
      description:
          'Strongly typed language driving reactive UI, async streams & clean business logic.',
    ),
    DnaNode(
      id: 'android',
      label: 'Android',
      categoryId: 'mobile',
      position: Offset(0.12, 0.18),
      connections: ['flutter', 'bluetooth', 'store_deploy'],
      description:
          'Native Android builds, BLE hardware integration & Google Play Store shipping.',
    ),
    DnaNode(
      id: 'ios',
      label: 'iOS',
      categoryId: 'mobile',
      position: Offset(0.32, 0.14),
      connections: ['flutter', 'payments', 'store_deploy'],
      description:
          'iOS signing, TestFlight distribution & Apple App Store compliance.',
    ),
    DnaNode(
      id: 'flutter_web',
      label: 'Flutter Web & Rive',
      categoryId: 'mobile',
      position: Offset(0.37, 0.31),
      connections: ['flutter', 'state_mgmt', 'rest_apis'],
      description:
          'Responsive & adaptive UI for web/mobile with Rive, Lottie & i18n accessibility.',
    ),

    // Architecture
    DnaNode(
      id: 'clean_arch',
      label: 'Clean Architecture',
      categoryId: 'architecture',
      position: Offset(0.49, 0.24),
      connections: ['flutter', 'bloc', 'getx', 'state_mgmt', 'rest_apis'],
      description:
          'Layered & modular codebase with reusable components and strict separation.',
    ),
    DnaNode(
      id: 'getx',
      label: 'GetX',
      categoryId: 'architecture',
      position: Offset(0.40, 0.50),
      connections: ['dart', 'clean_arch', 'state_mgmt'],
      description:
          'Efficient reactive state management and dependency injection across multi-app systems.',
    ),
    DnaNode(
      id: 'bloc',
      label: 'Bloc',
      categoryId: 'architecture',
      position: Offset(0.55, 0.42),
      connections: ['dart', 'clean_arch', 'state_mgmt'],
      description:
          'Event-driven predictable state transitions for complex enterprise workflows.',
    ),
    DnaNode(
      id: 'state_mgmt',
      label: 'Hive & SQLite',
      categoryId: 'architecture',
      position: Offset(0.47, 0.64),
      connections: ['clean_arch', 'getx', 'bloc', 'flutter_web'],
      description:
          'Offline-first local storage, secure data persistence, and background sync.',
    ),

    // Backend & Real-Time
    DnaNode(
      id: 'rest_apis',
      label: 'REST APIs',
      categoryId: 'backend',
      position: Offset(0.68, 0.20),
      connections: ['clean_arch', 'dio', 'payments', 'maps'],
      description:
          'JSON API integration, third-party SDKs, and structured error handling.',
    ),
    DnaNode(
      id: 'dio',
      label: 'Dio',
      categoryId: 'backend',
      position: Offset(0.64, 0.36),
      connections: ['dart', 'rest_apis', 'firebase'],
      description:
          'Resilient HTTP networking with auth interceptors, retries & file uploads.',
    ),
    DnaNode(
      id: 'firebase',
      label: 'Firebase',
      categoryId: 'backend',
      position: Offset(0.76, 0.48),
      connections: ['dio', 'supabase', 'webrtc', 'cicd'],
      description:
          'Firebase Auth, Firestore, Push Notifications, Crashlytics & Analytics.',
    ),
    DnaNode(
      id: 'supabase',
      label: 'Supabase',
      categoryId: 'backend',
      position: Offset(0.86, 0.32),
      connections: ['firebase', 'rest_apis'],
      description:
          'Postgres-backed realtime subscriptions, auth & cloud storage.',
    ),
    DnaNode(
      id: 'webrtc',
      label: 'Live Chat & Tracking',
      categoryId: 'backend',
      position: Offset(0.72, 0.66),
      connections: ['firebase', 'agora'],
      description:
          'Real-time in-app messaging, consultation Q&A & live order tracking.',
    ),
    DnaNode(
      id: 'agora',
      label: 'WebRTC & Agora',
      categoryId: 'backend',
      position: Offset(0.87, 0.58),
      connections: ['webrtc', 'firebase'],
      description:
          'Low-latency real-time audio/video communication pipelines.',
    ),

    // Product & CI/CD
    DnaNode(
      id: 'bluetooth',
      label: 'BLE Printers',
      categoryId: 'product',
      position: Offset(0.18, 0.72),
      connections: ['android', 'payments'],
      description:
          'Thermal BLE receipt printing & hardware-specific POS integrations.',
    ),
    DnaNode(
      id: 'maps',
      label: 'Google Maps',
      categoryId: 'product',
      position: Offset(0.32, 0.80),
      connections: ['rest_apis', 'payments'],
      description:
          'Live GPS tracking, routing & delivery partner dispatch.',
    ),
    DnaNode(
      id: 'payments',
      label: 'Payment Gateways',
      categoryId: 'product',
      position: Offset(0.50, 0.84),
      connections: ['ios', 'rest_apis', 'bluetooth', 'maps'],
      description:
          'End-to-end payment gateway & wallet checkout workflows.',
    ),
    DnaNode(
      id: 'cicd',
      label: 'Fastlane & Actions',
      categoryId: 'product',
      position: Offset(0.68, 0.84),
      connections: ['firebase', 'store_deploy'],
      description:
          'Automated CI/CD pipelines with Fastlane, GitHub Actions & Git.',
    ),
    DnaNode(
      id: 'store_deploy',
      label: 'Store Releases',
      categoryId: 'product',
      position: Offset(0.86, 0.78),
      connections: ['android', 'ios', 'cicd'],
      description:
          'App Store & Google Play submissions, guideline compliance & maintenance.',
    ),
  ];

  // Digital Product Artifacts from Resume
  static const List<ProjectArtifactData> projects = [
    ProjectArtifactData(
      index: '01',
      code: 'ARTIFACT // COM-01',
      title: 'RCM WORLD',
      subtitle: 'E-Commerce · 5M+ Downloads · 1M+ MAU',
      description:
          'Upgraded a live e-commerce app with 5M+ downloads and 1M+ monthly active users, delivering a modern UI redesign, feature enhancements, and UX-driven performance improvements.',
      contribution:
          'Modern UI redesign, feature enhancements, and usability & performance optimization.',
      technologies: [
        'Flutter',
        'Dart',
        'REST APIs',
        'Payment Gateways',
        'UX & Performance',
      ],
      accentColor: Color(0xFF3B7BFF),
      motif: ArtifactMotif.commerceCatalog,
      caseStudyHighlights: [
        'Upgraded a live production e-commerce app serving 5M+ downloads and 1M+ MAU.',
        'Delivered a modern UI redesign and feature enhancements grounded in UX standards.',
        'Improved usability, load performance, and customer experience using user feedback.',
      ],
    ),
    ProjectArtifactData(
      index: '02',
      code: 'ARTIFACT // POS-02',
      title: 'RCM POS',
      subtitle: 'Billing & POS · 130K+ Downloads · 120K+ MAU',
      description:
          'Built a live POS billing app with 130K+ downloads and 120K+ monthly active users, featuring invoice generation, BLE printer integration, PDF bill storage, and Excel/PDF report exports.',
      contribution:
          'End-to-end POS architecture, BLE thermal printer integration, and Excel/PDF reporting.',
      technologies: [
        'Flutter',
        'Android & iOS',
        'BLE Printers',
        'PDF & Excel Exports',
        'Offline Storage',
      ],
      accentColor: Color(0xFF2E6BFF),
      motif: ArtifactMotif.posMatrix,
      caseStudyHighlights: [
        'Live POS billing platform with 130K+ downloads and 120K+ monthly active users.',
        'Direct BLE printer integration for instant receipts and local PDF bill storage.',
        'Implemented Excel and PDF report exports for sales and accounting workflows.',
      ],
    ),
    ProjectArtifactData(
      index: '03',
      code: 'ARTIFACT // LMS-03',
      title: 'RCM GURUKUL',
      subtitle: 'Learning Management System · Web & Mobile',
      description:
          'Built a cross-platform Learning Management System for Web and Mobile with role-based access, scalable architecture, and responsive UI.',
      contribution:
          'Cross-platform Flutter architecture, role-based access UI, and web/mobile optimization.',
      technologies: [
        'Flutter',
        'Flutter Web',
        'Role-Based Access',
        'Scalable Architecture',
        'Responsive UI',
      ],
      accentColor: Color(0xFF5B8DEF),
      motif: ArtifactMotif.curriculumGrid,
      caseStudyHighlights: [
        'Cross-platform LMS running seamlessly on both Flutter Web and mobile.',
        'Role-based access control and scalable modular architecture.',
        'Responsive UI tuned for smooth performance across screen sizes.',
      ],
    ),
    ProjectArtifactData(
      index: '04',
      code: 'ARTIFACT // EDU-04',
      title: 'STOCK PATHSHALA',
      subtitle: 'Learn Markets · 100K+ Downloads',
      description:
          'Led end-to-end development from design to Play Store and App Store deployment, reaching 100K+ downloads with video tutorials, audio podcasts, offline downloads, notes, and interactive quizzes.',
      contribution:
          'End-to-end Flutter lead from design through Play Store & App Store deployment.',
      technologies: [
        'Flutter',
        'Play Store & App Store',
        'Offline Downloads',
        'Video & Audio',
      ],
      accentColor: Color(0xFF4D88FF),
      motif: ArtifactMotif.curriculumGrid,
      caseStudyHighlights: [
        'Led end-to-end development from design to Play Store and App Store launch (100K+ downloads).',
        'Implemented video tutorials, audio podcasts, offline downloads, notes, and quizzes.',
      ],
    ),
    ProjectArtifactData(
      index: '05',
      code: 'ARTIFACT // AST-05',
      title: 'STAARAE',
      subtitle: 'Astrology & Consultation · 50K+ Play Store Downloads',
      description:
          'Astrology platform with 50K+ downloads on Google Play Store, featuring real-time chat and Q&A between users and astrologers, Kundli generation, and secure PDF download.',
      contribution:
          'Real-time chat & Q&A workflows, Kundli chart generation, and secure PDF export.',
      technologies: [
        'Flutter',
        'Real-Time Chat',
        'Kundli Generation',
        'Secure PDF',
        'Firebase',
      ],
      accentColor: Color(0xFF7CA7FF),
      motif: ArtifactMotif.celestialKundli,
      caseStudyHighlights: [
        'Achieved 50K+ downloads on Google Play Store.',
        'Real-time chat and Q&A connecting users with astrologers.',
        'Implemented Kundli generation and secure PDF download.',
      ],
    ),
    ProjectArtifactData(
      index: '06',
      code: 'ARTIFACT // SRV-06',
      title: 'UNCLELAU',
      subtitle: 'Home Services Multi-App Platform',
      description:
          'Developed a multi-app solution for customers, partners, and technicians enabling booking, bargaining, real-time tracking, and integrated payment workflows.',
      contribution:
          'Multi-app Flutter engineering across customer, partner, and technician apps.',
      technologies: [
        'Flutter',
        'Multi-App',
        'Google Maps',
        'Real-Time Tracking',
        'Payment Gateways',
      ],
      accentColor: Color(0xFF2E6BFF),
      motif: ArtifactMotif.logisticsVector,
      caseStudyHighlights: [
        'Multi-app ecosystem built for customers, partners, and technicians.',
        'Enabled booking, bargaining, real-time tracking, and integrated payment workflows.',
      ],
    ),
    ProjectArtifactData(
      index: '07',
      code: 'ARTIFACT // LOG-07',
      title: 'XTURRA, GOFETCHIT & FEGEX',
      subtitle: 'Logistics & Delivery Platforms',
      description:
          'Built dual-app delivery platforms (client and delivery partner) with live order tracking, GPS-based tracking, and real-time in-app chat.',
      contribution:
          'Dual-app delivery architecture, live GPS tracking, and real-time in-app chat.',
      technologies: [
        'Flutter',
        'Google Maps',
        'GPS Tracking',
        'In-App Chat',
        'REST APIs',
      ],
      accentColor: Color(0xFF6B9BFF),
      motif: ArtifactMotif.dispatchRadar,
      caseStudyHighlights: [
        'Dual-app platforms for clients and delivery partners.',
        'Live GPS order tracking and real-time in-app chat for seamless coordination.',
      ],
    ),
    ProjectArtifactData(
      index: '08',
      code: 'ARTIFACT // ENT-08',
      title: 'CRANE BRAINZ & SAFETY LIGHT',
      subtitle: 'Team Management & Hardware Tablet Apps',
      description:
          'Built dynamic role-based team management UI in a single codebase (Crane Brainz) and a hardware-specific offline-first patient activity observer tablet app (Safety Light).',
      contribution:
          'Dynamic role-based single-codebase architecture and secure offline local database.',
      technologies: [
        'Flutter',
        'Tablet UI',
        'Role-Based UI',
        'Local Database',
        'Offline Operation',
      ],
      accentColor: Color(0xFF5B8DEF),
      motif: ArtifactMotif.courierMesh,
      caseStudyHighlights: [
        'Crane Brainz: Dynamic role-based UI supporting multiple user types in one codebase.',
        'Safety Light: Tablet app for a specific hardware model with secure offline local database.',
      ],
    ),
  ];

  // Evolution of an Engineer (exact dates & bullets from resume)
  static const List<EvolutionMilestone> milestones = [
    EvolutionMilestone(
      phase: 'PHASE 01',
      organization: 'DEORWINE INFOTECH',
      role: 'Sr. Mobile Application Developer · Jaipur, Rajasthan',
      dateLabel: '10/2020 – 02/2024',
      highlights: [
        'Led development of 10+ Flutter mobile applications, reducing bugs and improving performance.',
        'Implemented state management with GetX for efficient data flow and app performance.',
        'Integrated third-party APIs and SDKs, including payment gateways, to extend app functionality.',
        'Owned App Store and Google Play releases: submissions, guideline compliance and troubleshooting.',
        'Collaborated with designers, QA testers and product managers to deliver on time and within budget.',
      ],
    ),
    EvolutionMilestone(
      phase: 'PHASE 02',
      organization: 'NORDEM TECHNOLOGIES PRIVATE LIMITED',
      role: 'Flutter Application Developer · Jaipur, Rajasthan',
      dateLabel: '02/2024 – PRESENT',
      highlights: [
        'Develop and maintain production Flutter applications for mobile (iOS, Android) and web with responsive and adaptive UI across screen sizes.',
        'Maintain a clean, modular and reusable codebase using Git with a disciplined version control workflow.',
        'Partner with backend developers on REST API integration and with UI/UX designers to implement polished, accessible interfaces.',
        'Optimize application performance, delivering faster load times and smoother user experiences.',
        'Provide ongoing support, monitoring and maintenance for deployed applications.',
      ],
    ),
  ];

  // Education from Resume
  static const List<EducationRecord> education = [
    EducationRecord(
      degree: 'Master of Computer Application (MCA)',
      institution: 'Rajasthan Technical University, Jaipur',
      date: '07/2021',
    ),
    EducationRecord(
      degree: 'Bachelor of Computer Application (BCA)',
      institution: 'S S Jain Subodh PG (Autonomous) College, Jaipur',
      date: '07/2019',
    ),
  ];

  static const List<PhilosophyStatement> philosophyStatements = [
    PhilosophyStatement(
      index: '01',
      headline: 'CODE IS NOT JUST WRITTEN.\nIT IS ARCHITECTED.',
      subtext:
          'Clean, layered, modular architecture with disciplined Git workflows before the first widget is painted.',
    ),
    PhilosophyStatement(
      index: '02',
      headline: 'PERFORMANCE IS A FEATURE.',
      subtext:
          'Faster load times, smooth Rive/Lottie motion, and minimal rebuilds across mobile and web.',
    ),
    PhilosophyStatement(
      index: '03',
      headline: 'OWNERSHIP GOES BEYOND\nDEVELOPMENT.',
      subtext:
          'From architecture and UI/UX collaboration to App Store & Google Play compliance and maintenance.',
    ),
    PhilosophyStatement(
      index: '04',
      headline: 'BUILD FOR SCALE.\nDESIGN FOR PEOPLE.',
      subtext:
          'Proven across 5M+ downloads while keeping every interaction accessible, localized, and calm.',
    ),
  ];
}

class DnaCategory {
  const DnaCategory({
    required this.id,
    required this.title,
    required this.code,
    required this.summary,
  });

  final String id;
  final String title;
  final String code;
  final String summary;
}

class DnaNode {
  const DnaNode({
    required this.id,
    required this.label,
    required this.categoryId,
    required this.position,
    required this.connections,
    required this.description,
  });

  final String id;
  final String label;
  final String categoryId;
  final Offset position;
  final List<String> connections;
  final String description;
}

enum ArtifactMotif {
  posMatrix,
  curriculumGrid,
  commerceCatalog,
  celestialKundli,
  logisticsVector,
  dispatchRadar,
  courierMesh,
}

class ProjectArtifactData {
  const ProjectArtifactData({
    required this.index,
    required this.code,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.contribution,
    required this.technologies,
    required this.accentColor,
    required this.motif,
    required this.caseStudyHighlights,
  });

  final String index;
  final String code;
  final String title;
  final String subtitle;
  final String description;
  final String contribution;
  final List<String> technologies;
  final Color accentColor;
  final ArtifactMotif motif;
  final List<String> caseStudyHighlights;
}

class EvolutionMilestone {
  const EvolutionMilestone({
    required this.phase,
    required this.organization,
    required this.role,
    required this.dateLabel,
    required this.highlights,
  });

  final String phase;
  final String organization;
  final String role;
  final String dateLabel;
  final List<String> highlights;
}

class EducationRecord {
  const EducationRecord({
    required this.degree,
    required this.institution,
    required this.date,
  });

  final String degree;
  final String institution;
  final String date;
}

class PhilosophyStatement {
  const PhilosophyStatement({
    required this.index,
    required this.headline,
    required this.subtext,
  });

  final String index;
  final String headline;
  final String subtext;
}
