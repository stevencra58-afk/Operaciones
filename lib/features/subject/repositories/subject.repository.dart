import '../models/subject.model.dart';

class SubjectRepository {
  /// Simulación de base de datos en memoria
  final List<Subject> _subjects = [
    Subject(
      id: 1,
      code: "SUB001",
      name: "Programación I",
      credits: 5,
      hours: 96,
      knowledgeArea: "Tecnologías de la Información",
      career: "Ingeniería en Software",
      level: 1,
    ),

    Subject(
      id: 2,
      code: "SUB002",
      name: "Base de Datos",
      credits: 4,
      hours: 80,
      knowledgeArea: "Ciencias Computacionales",
      career: "Ingeniería en Sistemas",
      level: 3,
    ),

    Subject(
      id: 3,
      code: "SUB003",
      name: "Redes de Computadoras",
      credits: 5,
      hours: 90,
      knowledgeArea: "Infraestructura Tecnológica",
      career: "Ingeniería en Sistemas",
      level: 5,
    ),

    Subject(
      id: 4,
      code: "SUB004",
      name: "Inteligencia Artificial",
      credits: 6,
      hours: 120,
      knowledgeArea: "Ciencias Computacionales",
      career: "Ingeniería en Software",
      level: 7,
    ),

    Subject(
      id: 5,
      code: "SUB005",
      name: "Matemática Discreta",
      credits: 4,
      hours: 72,
      knowledgeArea: "Matemáticas",
      career: "Ingeniería en Software",
      level: 2,
    ),
  ];

  /// GET ALL
  List<Subject> getAll() {
    return _subjects;
  }

  /// GET BY ID
  Subject? getById(int id) {
    return _subjects.firstWhere(
      (s) => s.id == id,
      orElse: () => throw Exception("Subject not found"),
    );
  }

  /// INSERT
  void add(Subject subject) {
    _subjects.add(subject);
  }

  /// UPDATE
  void update(Subject subject) {
    final index = _subjects.indexWhere(
      (s) => s.id == subject.id,
    );

    if (index != -1) {
      _subjects[index] = subject;
    }
  }

  /// DELETE
  void delete(int id) {
    _subjects.removeWhere(
      (s) => s.id == id,
    );
  }
}