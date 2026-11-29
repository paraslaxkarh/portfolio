import 'package:flutter/material.dart';
import 'package:portfolio/app/paras_exe_experience.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';

class ParasExeApp extends StatelessWidget {
  const ParasExeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PARAS.EXE — Paras Laxkar | Senior Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: DigitalArchitectureTheme.theme,
      home: const ParasExeExperience(),
    );
  }
}
