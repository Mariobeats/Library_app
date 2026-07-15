import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/student_model.dart';

class RegistrationProvider extends ChangeNotifier {
  final List<StudentModel> _students = [];

  RegistrationProvider() {
    _loadStudents();
  }

  void _loadStudents() {
    try {
      final box = Hive.box('students_box');
      for (var item in box.values) {
        if (item is Map) {
          final map = Map<String, dynamic>.from(item);
          _students.add(StudentModel.fromMap(map));
        }
      }
    } catch (_) {
      // Box not open or corrupt data, fail silently
    }
  }

  List<StudentModel> get students => List.unmodifiable(_students);

  bool _isRegistering = false;
  bool get isRegistering => _isRegistering;

  bool isSeatOccupied(String seatNo, String shift) {
    return _students.any(
      (s) => s.seatNo.toLowerCase() == seatNo.toLowerCase() &&
             s.shift.toLowerCase() == shift.toLowerCase(),
    );
  }

  Future<bool> registerStudent({
    required String name,
    required String mobile,
    required String address,
    required String shift,
    required String seatNo,
  }) async {
    _isRegistering = true;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 1500));

    final newStudent = StudentModel(
      id: 'STUD-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
      name: name,
      mobile: mobile,
      address: address,
      shift: shift,
      seatNo: seatNo,
      registrationDate: DateTime.now(),
    );

    // Save to Hive Box
    try {
      final box = Hive.box('students_box');
      await box.put(newStudent.id, newStudent.toMap());
    } catch (_) {
      // Local save failed
    }

    _students.add(newStudent);
    _isRegistering = false;
    notifyListeners();
    return true;
  }

  Future<void> removeStudent(String studentId) async {
    _students.removeWhere((s) => s.id == studentId);
    try {
      final box = Hive.box('students_box');
      await box.delete(studentId);
    } catch (_) {
      // Local delete failed
    }
    notifyListeners();
  }
}
