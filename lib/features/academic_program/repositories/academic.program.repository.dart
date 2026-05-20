import '../model/academic.program.model.dart';

class AcademicProgramRepository {
  /// Simulación de base de datos en memoria
  final List<AcademicProgram> _academicPrograms = [
    AcademicProgram(id: 1, name: "Ingeniería en Sistemas"),
    AcademicProgram(id: 2, name: "Administración de Empresas"),
    AcademicProgram(id: 3, name: "Contabilidad y Auditoría"),
  ];

  /// ============================
  /// GET ALL
  /// ============================
  List<AcademicProgram> getAll() {
    return List.unmodifiable(_academicPrograms);
  }

  /// ============================
  /// GET BY ID
  /// ============================
  AcademicProgram? getById(int id) {
    try {
      return _academicPrograms.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  /// ============================
  /// INSERT
  /// ============================
  void add(AcademicProgram program) {
    _academicPrograms.add(program);
  }

  /// ============================
  /// UPDATE
  /// ============================
  void update(AcademicProgram program) {
    final index = _academicPrograms.indexWhere((p) => p.id == program.id);

    if (index != -1) {
      _academicPrograms[index] = program;
    } else {
      throw Exception("Academic Program not found");
    }
  }

  /// ============================
  /// DELETE
  /// ============================
  void delete(int id) {
    _academicPrograms.removeWhere((p) => p.id == id);
  }
}
