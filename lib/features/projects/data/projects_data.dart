import 'package:flutter/material.dart';
import 'package:portfolio/features/projects/models/project_model.dart';

class ProjectsData {
  const ProjectsData._();

  static const List<ProjectModel> projects = [
    ProjectModel(
      index: '01',
      title: 'RCM World',
      category: 'E-Commerce · 5M+ Downloads',
      description:
          'Upgraded a live e-commerce app with 5M+ downloads and 1M+ monthly active users, delivering a modern UI redesign, feature enhancements, and UX-driven performance improvements.',
      role: 'Senior Flutter Engineer — UI Redesign & Scale Optimization',
      techStack: [
        'Flutter',
        'Dart',
        'REST APIs',
        'Payment Gateways',
        'UX & Performance',
      ],
      accentColor: Color(0xFF3B82F6),
      secondaryColor: Color(0xFF8B5CF6),
      visualKind: ProjectVisualKind.ecommerce,
    ),
    ProjectModel(
      index: '02',
      title: 'RCM POS',
      category: 'Billing & POS · 130K+ Downloads',
      description:
          'Built a live POS billing app with 130K+ downloads and 120K+ monthly active users, featuring invoice generation, BLE printer integration, PDF bill storage, and Excel/PDF report exports.',
      role: 'Lead Flutter Architecture & Hardware Integration',
      techStack: [
        'Flutter',
        'Android & iOS',
        'BLE Printers',
        'PDF & Excel Exports',
        'Offline Storage',
      ],
      accentColor: Color(0xFF2979FF),
      secondaryColor: Color(0xFF06B6D4),
      visualKind: ProjectVisualKind.posTerminal,
    ),
    ProjectModel(
      index: '03',
      title: 'RCM Gurukul',
      category: 'Learning Management System',
      description:
          'Built a cross-platform Learning Management System for Web and Mobile with role-based access, scalable architecture, and responsive UI.',
      role: 'Cross-Platform Flutter Architect (Web & Mobile)',
      techStack: [
        'Flutter',
        'Flutter Web',
        'Role-Based Access',
        'Scalable Architecture',
        'Responsive UI',
      ],
      accentColor: Color(0xFF7C3AED),
      secondaryColor: Color(0xFF2979FF),
      visualKind: ProjectVisualKind.lmsPlatform,
    ),
    ProjectModel(
      index: '04',
      title: 'Stock Pathshala',
      category: 'EdTech · 100K+ Downloads',
      description:
          'Led end-to-end development from design to Play Store and App Store deployment, reaching 100K+ downloads with video tutorials, audio podcasts, offline downloads, notes, and interactive quizzes.',
      role: 'End-to-End Flutter Lead & Store Deployment',
      techStack: [
        'Flutter',
        'Offline Downloads',
        'Video & Audio',
        'Play Store & App Store',
      ],
      accentColor: Color(0xFF06B6D4),
      secondaryColor: Color(0xFF3B82F6),
      visualKind: ProjectVisualKind.lmsPlatform,
    ),
    ProjectModel(
      index: '05',
      title: 'Staarae',
      category: 'Astrology & Consultation',
      description:
          'Developed real-time chat and Q&A between users and astrologers, along with Kundli generation and secure PDF download.',
      role: 'Flutter Developer — Real-Time Chat & Kundli PDF',
      techStack: [
        'Flutter',
        'Real-Time Chat',
        'Kundli Generation',
        'Secure PDF',
        'Firebase',
      ],
      accentColor: Color(0xFF8B5CF6),
      secondaryColor: Color(0xFFF59E0B),
      visualKind: ProjectVisualKind.astrology,
    ),
    ProjectModel(
      index: '06',
      title: 'UncleLau',
      category: 'Home Services Multi-App',
      description:
          'Developed a multi-app solution for customers, partners, and technicians enabling booking, bargaining, real-time tracking, and integrated payment workflows.',
      role: 'Flutter Developer — Multi-App Booking & Payments',
      techStack: [
        'Flutter',
        'Google Maps',
        'Real-Time Tracking',
        'Payment Gateways',
        'Multi-App',
      ],
      accentColor: Color(0xFF06B6D4),
      secondaryColor: Color(0xFF2979FF),
      visualKind: ProjectVisualKind.onDemandService,
    ),
    ProjectModel(
      index: '07',
      title: 'Xturra, GoFetchIt & FegEx',
      category: 'Logistics & Delivery Platforms',
      description:
          'Built dual-app delivery platforms (client and delivery partner) with live order tracking, GPS-based tracking, and real-time in-app chat.',
      role: 'Flutter Developer — Dual-App Tracking & Chat',
      techStack: [
        'Flutter',
        'GPS Tracking',
        'Google Maps',
        'In-App Chat',
        'REST APIs',
      ],
      accentColor: Color(0xFF2563EB),
      secondaryColor: Color(0xFF7C3AED),
      visualKind: ProjectVisualKind.logistics,
    ),
    ProjectModel(
      index: '08',
      title: 'Crane Brainz & Safety Light',
      category: 'Enterprise & Hardware Tablet',
      description:
          'Built dynamic role-based team management UI in a single codebase (Crane Brainz) and a hardware-specific offline-first patient observer tablet app (Safety Light).',
      role: 'Flutter Architect — Role-Based & Offline SQLite/Hive',
      techStack: [
        'Flutter',
        'Tablet UI',
        'Role-Based UI',
        'Local Database',
        'Offline Operation',
      ],
      accentColor: Color(0xFF6366F1),
      secondaryColor: Color(0xFF06B6D4),
      visualKind: ProjectVisualKind.deliveryCourier,
    ),
  ];
}
