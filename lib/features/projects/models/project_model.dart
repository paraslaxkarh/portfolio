import 'package:flutter/material.dart';

enum ProjectVisualKind {
  posTerminal,
  lmsPlatform,
  ecommerce,
  astrology,
  logistics,
  onDemandService,
  deliveryCourier,
}

class ProjectModel {
  const ProjectModel({
    required this.index,
    required this.title,
    required this.category,
    required this.description,
    required this.role,
    required this.techStack,
    required this.accentColor,
    required this.secondaryColor,
    required this.visualKind,
  });

  final String index;
  final String title;
  final String category;
  final String description;
  final String role;
  final List<String> techStack;
  final Color accentColor;
  final Color secondaryColor;
  final ProjectVisualKind visualKind;
}
