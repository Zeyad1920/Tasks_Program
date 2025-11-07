import 'package:flutter/material.dart';
import 'package:my_tasks_program/components/add_task.dart';
import 'package:my_tasks_program/components/empty_state_widget.dart';
import 'package:my_tasks_program/components/task_item.dart';
import 'package:my_tasks_program/components/task_manger.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TaskManger taskManger = TaskManger();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Tasks', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Color(0xff9EF3E3),
      ),

      body: Column(
        children: [
          Expanded(
            child: taskManger.tasks.isEmpty
                ? EmptyStateWidget()
                : TaskList(taskManger: taskManger,onAllTasksDeleted: () {
                  setState(() {
                    
                  });
                },),
          ),

         
          AddTask(
            taskManger: taskManger,
            onChanged: () {
              setState(() {});
            },
          ),
        ],
      ),
    );
  }
}

class TaskList extends StatefulWidget {
  final TaskManger taskManger;
  final VoidCallback onAllTasksDeleted;

  const TaskList({
    super.key,
    required this.taskManger,
    required this.onAllTasksDeleted,
  });

  @override
  State<TaskList> createState() => _TaskListState();
}

class _TaskListState extends State<TaskList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: widget.taskManger.tasks.length,
      itemBuilder: (context, index) {
        final task = widget.taskManger.tasks[index];
        return TaskItem(
          task: task,
          taskManger: widget.taskManger,
          onDelete: () {
            if (widget.taskManger.tasks.isEmpty) {
              widget.onAllTasksDeleted();
         
            }
            else{
                   setState(() {});
            }
          },
        );
      },
    );
  }
}
