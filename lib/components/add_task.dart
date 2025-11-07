import 'package:flutter/material.dart';
import 'package:my_tasks_program/components/task_manger.dart';
import 'package:my_tasks_program/components/task_model.dart';

class AddTask extends StatefulWidget {
  const AddTask({super.key, required this.taskManger, required this.onChanged});
  final TaskManger taskManger;
  final VoidCallback onChanged;

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  String taskTitle = '';
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xffF5FBF9),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 100, 95, 95).withAlpha(40),
            spreadRadius: 0.5,
            blurRadius: 12,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      child: Form(
        key: formKey,
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xffEEF4F2),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: TextFormField(
                  onChanged: (value) {
                    taskTitle = value;
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a task';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Add a new task...',
                    hintStyle: const TextStyle(color: Colors.black),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 3),
            Container(
              decoration: const BoxDecoration(
                color: Color(0xffDEE4E2),
                shape: BoxShape.circle,
              ),
              child: InkWell(
                onTap: () {
                  if (formKey.currentState!.validate()) {
                    TaskModel task = TaskModel(
                      taskTitle,
                      date: DateTime.now(),
                      isCompleted: false,
                    );
                    widget.taskManger.addTask(task);
                      formKey.currentState!.reset();
                    widget.onChanged();
                  }
                },
                borderRadius: BorderRadius.circular(24),
                child: const Icon(Icons.add, color: Color(0xff8B918F), size: 30),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
