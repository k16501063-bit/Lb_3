import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/student.dart';

class StudentsNotifier extends StateNotifier<List<Student>> {
  StudentsNotifier()
    : super([
        Student(
          firstName: 'Anastasiia',
          lastName: 'Melnyk',
          department: Department.it,
          grade: 5,
          gender: Gender.female,
        ),
        Student(
          firstName: 'John',
          lastName: 'Dow',
          department: Department.law,
          grade: 4,
          gender: Gender.male,
        ),
        Student(
          firstName: 'Alice',
          lastName: 'Cooper',
          department: Department.finance,
          grade: 5,
          gender: Gender.female,
        ),
        Student(
          firstName: 'Johnny',
          lastName: 'Depp',
          department: Department.medical,
          grade: 3,
          gender: Gender.male,
        ),
      ]);

  void addStudent(Student student) {
    state = [...state, student];
  }

  void editStudent(Student updatedStudent) {
    state = [
      for (final student in state)
        if (student.id == updatedStudent.id) updatedStudent else student,
    ];
  }

  void removeStudent(Student student) {
    state = state.where((m) => m.id != student.id).toList();
  }

  void insertStudent(int index, Student student) {
    final newState = [...state];
    newState.insert(index, student);
    state = newState;
  }
}

final studentsProvider = StateNotifierProvider<StudentsNotifier, List<Student>>(
  (ref) {
    return StudentsNotifier();
  },
);
