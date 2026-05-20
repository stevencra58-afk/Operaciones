import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/subject.provider.dart';

class SubjectPage extends StatelessWidget {
  const SubjectPage({super.key});

  @override
  Widget build(BuildContext context) {
    
    final asignaturas = context.watch<SubjectProvider>().subjects;

    return ListView.builder(
      padding: const EdgeInsets.all(16),

      itemCount: asignaturas.length,

      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            leading: CircleAvatar(child: Text('${index + 1}')),

            title: Text(asignaturas[index].name),

            subtitle: Text(asignaturas[index].career),

            trailing: const Icon(Icons.arrow_forward_ios),

            onTap: () {
              context.push('/subject/${asignaturas[index].id}');
            },
          ),
        );
      },
    );
  }
}

