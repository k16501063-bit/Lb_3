import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/student.dart';
import '../providers/students_provider.dart';
import 'student_item.dart';
import 'new_student.dart';

class StudentsScreen extends ConsumerStatefulWidget {
  const StudentsScreen({super.key});

  @override
  ConsumerState<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends ConsumerState<StudentsScreen> {
  void _openAddStudentOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color.fromARGB(255, 18, 18, 18),
      builder: (ctx) => NewStudent(
        onSave: (student) {
          ref.read(studentsProvider.notifier).addStudent(student);
        },
      ),
    );
  }

  void _openEditStudentOverlay(Student student) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color.fromARGB(255, 18, 18, 18),
      builder: (ctx) => NewStudent(
        studentToEdit: student,
        onSave: (updatedStudent) {
          ref.read(studentsProvider.notifier).editStudent(updatedStudent);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final studentsList = ref.watch(studentsProvider);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddStudentOverlay,
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: const Icon(Icons.add, color: Colors.grey),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      body: studentsList.isEmpty
          ? const Center(
              child: Text(
                'No students found',
                style: TextStyle(color: Colors.white),
              ),
            )
          : ListView.builder(
              itemCount: studentsList.length,
              itemBuilder: (ctx, index) {
                final student = studentsList[index];

                return Dismissible(
                  key: ValueKey(student.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red.shade900,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    margin: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  onDismissed: (direction) {
                    final notifier = ref.read(studentsProvider.notifier);
                    notifier.removeStudent(student);

                    ScaffoldMessenger.of(context).clearSnackBars();

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${student.firstName} deleted',
                          style: const TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.grey.shade900,
                        duration: const Duration(seconds: 6),
                        action: SnackBarAction(
                          label: 'UNDO',
                          textColor: Colors.tealAccent,
                          onPressed: () {
                            notifier.insertStudent(index, student);
                          },
                        ),
                      ),
                    );
                  },
                  child: InkWell(
                    onTap: () => _openEditStudentOverlay(student),
                    child: StudentItem(student: student),
                  ),
                );
              },
            ),
    );
  }
}
