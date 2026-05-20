import 'package:app_academico/features/academic_program/providers/academic.program.provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app/app.widget.dart';

import 'features/student/providers/student.provider.dart';
import 'features/subject/providers/subject.provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [

        /// STUDENT PROVIDER
        ChangeNotifierProvider(
          create: (_) => StudentProvider()..loadStudents(),
        ),

        /// SUBJECT PROVIDER
        ChangeNotifierProvider(
          create: (_) => SubjectProvider()..loadSubjects(),
        ),

        /// SUBJECT PROVIDER
        ChangeNotifierProvider(
          create: (_) => AcademicProgramProvider()..loadAcademicPrograms(),
        ),
        
      ],

      child: const AppWidget(),
    ),
  );
}