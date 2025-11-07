import 'package:flutter/material.dart';
import 'package:my_tasks_program/components/task_manger.dart';
import 'package:my_tasks_program/components/task_model.dart';

class TaskItem extends StatefulWidget {
  const TaskItem({super.key, required this.task, required this.taskManger,required this.onDelete});
  final TaskModel task;
  final TaskManger taskManger;
  final VoidCallback onDelete;

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> {
  bool checkedValue = false;

  final String createdDate =
      "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}";

  @override
  Widget build(BuildContext context) {
    return Container(
      //height: 70,
      padding: const EdgeInsets.symmetric(vertical: 16),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xffEFF5F3),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(40),
            spreadRadius: 0.5,
            blurRadius: 12,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      child: CheckboxListTile(
        title: Row(
          //mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.task.title,

                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xff848A88),
                    fontWeight: FontWeight.w600,
                    decoration: checkedValue
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),

                Text(
                  "Created: $createdDate",
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
              ],
            ),
            Spacer(flex: 1),

            IconButton(
              onPressed: () {
                widget.taskManger.removeTask(widget.task);
                widget.onDelete();
              },
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            ),
          ],
        ),
        value: checkedValue,
        onChanged: (newValue) {
          setState(() {
            checkedValue = newValue ?? false;
          });
        },
        controlAffinity: ListTileControlAffinity.leading,
        activeColor: Colors.teal,
      ),
    );
  }
}
