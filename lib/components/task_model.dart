import 'package:equatable/equatable.dart';

class TaskModel extends Equatable{
  final String title;
  final DateTime date;
   bool isCompleted;

  TaskModel(this.title, {required this.date,  required this.isCompleted });
  
  @override
  // TODO: implement props
  List<Object?> get props => [title];
}
