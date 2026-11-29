/// Centralized content, contact links, and domain copy from Paras Laxkar's resume.
class AppConstants {
  const AppConstants._();

  static const String name = 'PARAS LAXKAR';
  static const String role = 'Senior Flutter Developer';
  static const String heroTagline = 'Building Digital Experiences That Matter.';
  static const String heroSubtitle =
      '6+ Years of Experience  |  Jaipur, India  |  5M+ App Downloads Shipped';

  // Verified Contact & Social Links
  static const String location = 'Jaipur, Rajasthan, India';
  static const String phone = '+91 6376580780';
  static const String phoneUrl = 'tel:+916376580780';
  static const String email = 'Paraslaxkarh@gmail.com';
  static const String emailUrl = 'mailto:Paraslaxkarh@gmail.com';
  static const String linkedInUrl = 'https://www.linkedin.com/in/paras-laxkarh';
  static const String gitHubUrl = 'https://github.com/paraslaxkarh';
  static const String portfolioUrl = 'https://paraslaxkarh.github.io/portfolio/';
  static const String resumeUrl = 'Paras_Laxkar_Resume.pdf';

  static const List<String> aboutParagraphs = [
    "I'm a Senior Flutter Developer with 6+ years of experience building and shipping production mobile and web applications at scale — including RCM World (5M+ downloads) and RCM POS (130K+ downloads).",
    'I started my Flutter journey independently, led the development of 10+ applications at Deorwine Infotech, and owned end-to-end architecture, state management, and App Store & Google Play releases.',
    'From offline-first storage and BLE hardware integrations to real-time chat, live tracking, and polished Rive/Lottie motion, I craft reliable digital experiences that users love.',
  ];

  static const List<SkillCategory> skillCategories = [
    SkillCategory(
      title: 'Mobile & Cross-Platform',
      subtitle: 'Production apps across mobile, tablet & web',
      skills: [
        'Flutter',
        'Dart',
        'Android',
        'iOS',
        'Flutter Web',
        'Responsive & Adaptive UI',
      ],
    ),
    SkillCategory(
      title: 'Architecture & Offline',
      subtitle: 'Clean, layered, modular & offline-first systems',
      skills: [
        'Clean Architecture',
        'Bloc',
        'GetX',
        'Hive',
        'SQLite',
        'Offline Data Sync',
      ],
    ),
    SkillCategory(
      title: 'Backend, Cloud & APIs',
      subtitle: 'Resilient networking & real-time cloud services',
      skills: [
        'REST APIs',
        'Firebase Auth',
        'Firestore',
        'Crashlytics',
        'Push Notifications',
        'Supabase',
      ],
    ),
    SkillCategory(
      title: 'Integrations & Motion',
      subtitle: 'Hardware, payments, real-time & polished UX',
      skills: [
        'BLE Printers',
        'Google Maps',
        'Payment Gateways',
        'Live Chat & Tracking',
        'Rive & Lottie',
        'i18n & Accessibility',
      ],
    ),
    SkillCategory(
      title: 'CI/CD & Store Releases',
      subtitle: 'Automated pipelines to production stores',
      skills: [
        'Fastlane',
        'GitHub Actions',
        'Git & GitHub',
        'App Store Releases',
        'Google Play Releases',
      ],
    ),
  ];

  static const List<ExperienceItem> experiences = [
    ExperienceItem(
      company: 'NORDEM TECHNOLOGIES PRIVATE LIMITED',
      role: 'Flutter Application Developer',
      period: '02/2024 – Present',
      location: 'Jaipur, Rajasthan',
      highlights: [
        'Develop and maintain production Flutter applications for mobile (iOS, Android) and web with responsive and adaptive UI across screen sizes.',
        'Maintain a clean, modular and reusable codebase using Git with a disciplined version control workflow.',
        'Partner with backend developers on REST API integration and with UI/UX designers to implement polished, accessible interfaces.',
        'Optimize application performance, delivering faster load times and smoother user experiences.',
        'Provide ongoing support, monitoring and maintenance for deployed applications.',
      ],
    ),
    ExperienceItem(
      company: 'DEORWINE INFOTECH',
      role: 'Sr. Mobile Application Developer',
      period: '10/2020 – 02/2024',
      location: 'Jaipur, Rajasthan',
      highlights: [
        'Led development of 10+ Flutter mobile applications, reducing bugs and improving performance.',
        'Implemented state management with GetX for efficient data flow and app performance.',
        'Integrated third-party APIs and SDKs, including payment gateways, to extend app functionality.',
        'Owned App Store and Google Play releases: submissions, guideline compliance and troubleshooting.',
        'Collaborated with designers, QA testers and product managers to deliver on time and within budget.',
      ],
    ),
  ];

  static const List<EducationItem> education = [
    EducationItem(
      degree: 'Master of Computer Application (MCA)',
      institution: 'Rajasthan Technical University, Jaipur',
      period: '07/2021',
    ),
    EducationItem(
      degree: 'Bachelor of Computer Application (BCA)',
      institution: 'S S Jain Subodh PG (Autonomous) College, Jaipur',
      period: '07/2019',
    ),
  ];

  static const List<MindsetPillar> mindsetPillars = [
    MindsetPillar(
      index: '01',
      title: 'Scalable Architecture',
      description:
          'Designing clean, layered, modular codebases with clear boundaries so multi-role products evolve without friction.',
    ),
    MindsetPillar(
      index: '02',
      title: 'Performance Optimization',
      description:
          'Profiling frame budgets, minimizing rebuilds, and crafting 60fps Rive & Lottie motion that feels effortless.',
    ),
    MindsetPillar(
      index: '03',
      title: 'Clean & Maintainable Code',
      description:
          'Writing self-documenting, strongly typed Dart with disciplined Git workflows that teams love to extend.',
    ),
    MindsetPillar(
      index: '04',
      title: 'Product Ownership',
      description:
          'Owning the full lifecycle from architecture and UI/UX collaboration to App Store & Google Play launches.',
    ),
    MindsetPillar(
      index: '05',
      title: 'Production CI/CD',
      description:
          'Automating Fastlane and GitHub Actions pipelines, Crashlytics monitoring, and compliant store releases.',
    ),
    MindsetPillar(
      index: '06',
      title: 'Problem Solving & Leadership',
      description:
          'Unblocking complex BLE hardware, offline-first sync, and real-time tracking while mentoring engineers.',
    ),
  ];
}

class SkillCategory {
  const SkillCategory({
    required this.title,
    required this.subtitle,
    required this.skills,
  });

  final String title;
  final String subtitle;
  final List<String> skills;
}

class ExperienceItem {
  const ExperienceItem({
    required this.company,
    required this.role,
    required this.period,
    required this.location,
    required this.highlights,
  });

  final String company;
  final String role;
  final String period;
  final String location;
  final List<String> highlights;
}

class EducationItem {
  const EducationItem({
    required this.degree,
    required this.institution,
    required this.period,
  });

  final String degree;
  final String institution;
  final String period;
}

class MindsetPillar {
  const MindsetPillar({
    required this.index,
    required this.title,
    required this.description,
  });

  final String index;
  final String title;
  final String description;
}
