import 'package:app_academico/features/student/pages/students.form.page.dart';
import 'package:app_academico/features/student/pages/students.home.page.dart';
import 'package:app_academico/features/subject/pages/subject.detail.page.dart';
import 'package:app_academico/features/subject/pages/subject.page.dart';
import 'package:app_academico/features/welcome/welcome.page.dart';
import 'package:go_router/go_router.dart';

import '../../../features/student/models/student.model.dart';
import '../../../page/chat.page.dart';
import '../../../page/home.page.dart';
import '../../../page/profile.page.dart';
import '../../../features/student/pages/students.detail.page.dart';
import '../../../features/student/pages/students.page.dart';
import '../../../app/app.shell.widget.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',

  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return AppShellWidget(child: child);
      },

      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) {
            return const HomePage();
          },
        ),        
        GoRoute(
          path: '/subjects',
          builder: (context, state) {
            return const SubjectPage();
          },
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) {
            return const ProfilePage();
          },
        ),
      ],
    ),
   
    GoRoute(
          path: '/',
          builder: (context, state) {
            return WelcomePage();
          },
        ),        
    
    GoRoute(
      path: '/students',
      builder: (context, state) {        
        return StudentsHomePage();
      },
    ),

    GoRoute(
      path: '/student/form',
      builder: (context, state) {   
        final student = state.extra as Student?;        
        return StudentsFormPage(student: student);
      },
    ),    

    GoRoute(
      path: '/student/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return StudentDetailPage(id: id);
      },
    ),

     GoRoute(
      path: '/subject/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return SubjectDetailPage(id: id);
      },
    ),

    GoRoute(
      path: '/chat',
      builder: (context, state) {
        return const ChatPage();
      },
    ),

  ],
);
