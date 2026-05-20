import 'package:flutter/material.dart';

import '../model/academic.program.model.dart';
import '../repositories/academic.program.repository.dart';

class AcademicProgramProvider extends ChangeNotifier {
  final AcademicProgramRepository _repository =
      AcademicProgramRepository();

  List<AcademicProgram> _academicPrograms = [];

  List<AcademicProgram> get academicPrograms => _academicPrograms;

  /// ============================
  /// INIT
  /// ============================
  void loadAcademicPrograms() {
    _academicPrograms = _repository.getAll();
    notifyListeners();
  }

  /// ============================
  /// CREATE
  /// ============================
  void addAcademicProgram(AcademicProgram program) {
    _repository.add(program);
    loadAcademicPrograms();
  }

  /// ============================
  /// UPDATE
  /// ============================
  void updateAcademicProgram(AcademicProgram program) {
    _repository.update(program);
    loadAcademicPrograms();
  }

  /// ============================
  /// DELETE
  /// ============================
  void deleteAcademicProgram(int id) {
    _repository.delete(id);
    loadAcademicPrograms();
  }

  /// ============================
  /// GET BY ID
  /// ============================
  AcademicProgram? getById(int id) {
    return _repository.getById(id);
  }
}