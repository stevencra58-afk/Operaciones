import 'package:app_academico/core/router/widgets/info.title.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/subject.model.dart';
import '../providers/subject.provider.dart';

class SubjectDetailPage extends StatelessWidget {
  final String id;

  const SubjectDetailPage({
    super.key,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {

    /// Provider
    final provider = context.watch<SubjectProvider>();

    /// Convertir id a int
    final subjectId = int.tryParse(id);

    /// Buscar asignatura
    final Subject? subject = subjectId != null
        ? provider.getById(subjectId)
        : null;

    /// Si no existe
    if (subject == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Asignatura'),
        ),

        body: const Center(
          child: Text('Asignatura no encontrada'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(subject.name),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [

            /// ICONO
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.indigo.shade100,

              child: Icon(
                Icons.menu_book_rounded,
                size: 60,
                color: Colors.indigo.shade700,
              ),
            ),

            const SizedBox(height: 20),

            /// NOMBRE
            Text(
              subject.name,
              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            /// CÓDIGO
            Text(
              'Código: ${subject.code}',
              style: const TextStyle(fontSize: 16),
            ),

            const Divider(height: 30),

            InfoTile(
              Icons.confirmation_number,
              "ID",
              subject.id.toString(),
            ),

            InfoTile(
              Icons.school,
              "Créditos",
              subject.credits.toString(),
            ),

            InfoTile(
              Icons.access_time,
              "Horas",
              subject.hours.toString(),
            ),

            InfoTile(
              Icons.account_tree,
              "Área de conocimiento",
              subject.knowledgeArea,
            ),

            InfoTile(
              Icons.business_center,
              "Carrera",
              subject.career,
            ),

            InfoTile(
              Icons.stacked_line_chart,
              "Nivel",
              subject.level.toString(),
            ),

            const SizedBox(height: 30),

            /// BOTÓN CHAT
            FilledButton.icon(
              onPressed: () {
                context.push('/chat');
              },

              icon: const Icon(Icons.chat),

              label: const Text('Abrir Chat'),
            ),
          ],
        ),
      ),
    );
  }
}

