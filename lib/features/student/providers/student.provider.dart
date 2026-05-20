import 'package:flutter/material.dart';

import '../models/student.model.dart';
import '../models/student.view.dart';
import '../repositories/student.repository.dart';
import '../../academic_program/repositories/academic.program.repository.dart';

class StudentProvider extends ChangeNotifier {
  final StudentRepository _repository = StudentRepository();
  final AcademicProgramRepository _acadProgramRepository = AcademicProgramRepository();

  List<StudentView> _students = [];

  List<StudentView> get students => _students;

  /// INIT
  void loadStudents() {
    final students = _repository.getAll();
    final careers = _acadProgramRepository.getAll();

    _students = students.map((student) {
      final academicProgram = careers.firstWhere(
        (c) => c.id == student.academicProgramId,
      );

      return StudentView(student: student, academicProgram: academicProgram);
    }).toList();

    notifyListeners();
  }

  /// CREATE
  void addStudent(Student student) {
    _repository.add(student);
    loadStudents();
  }

  /// UPDATE
  void updateStudent(Student student) {
    _repository.update(student);
    loadStudents();
  }

  /// DELETE
  void deleteStudent(int id) {
    _repository.delete(id);
    loadStudents();
  }

  Student? getById(int id) {
    return _repository.getById(id);
  }
}
