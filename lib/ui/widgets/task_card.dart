import 'package:flutter/material.dart';
import 'package:task_manager_app_01/data/models/task_model.dart';

enum TaskType { tNew, progress, completed, cancelled }

class TaskCard extends StatefulWidget {
  const TaskCard({super.key, required this.taskType, required this.taskModel});

  final TaskType taskType;
  final TaskModel taskModel;

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              // 'Lorem Ipsum is simply dummy',
              widget.taskModel.title,
              maxLines: 1,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              // "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been",
              widget.taskModel.description,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.grey.shade600),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 8),
            Text(
              // "Date:01/10/2025",
             'Date: ${widget.taskModel.createdDate}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Row(
              children: [
                Chip(
                  label: Text(
                    _getTaskTypeName(),
                    style: TextStyle(color: Colors.white),
                  ),
                  padding: widget.taskType == TaskType.tNew
                      ? EdgeInsets.symmetric(horizontal: 16)
                      : EdgeInsets.symmetric(horizontal: 8),
                  backgroundColor: _getTaskChipColor(),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  side: BorderSide.none,
                ),
                Spacer(),
                IconButton(
                  onPressed: () {
                    _showEditTaskStatusDialog();
                  },
                  icon: Icon(Icons.edit),
                ),
                IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getTaskChipColor() {
    // if (widget.taskType == TaskType.tNew) {
    //   return Colors.blue;
    // } else if (widget.taskType == TaskType.progress) {
    //   return Colors.pink;
    // } else if (widget.taskType == TaskType.completed) {
    //   return Colors.green;
    // } else {
    //   return Colors.red;
    // }

    switch (widget.taskType) {
      case TaskType.tNew:
        return Colors.blue;
      case TaskType.progress:
        return Colors.pink;
      case TaskType.completed:
        return Colors.green;
      case TaskType.cancelled:
        return Colors.red;
    }
  }

  String _getTaskTypeName() {
    // if (widget.taskType == TaskType.tNew) {
    //   return 'New';
    // } else if (widget.taskType == TaskType.progress) {
    //   return "Progress";
    // } else if (widget.taskType == TaskType.completed) {
    //   return "Completed";
    // } else {
    //   return 'Cancelled';
    // }

    switch (widget.taskType) {
      case TaskType.tNew:
        return "New";
      case TaskType.progress:
        return "Progress";
      case TaskType.completed:
        return "Completed";
      case TaskType.cancelled:
        return "Cancelled";
    }
  }

  void _showEditTaskStatusDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text('Change Status'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                onTap: () {
                  if (widget.taskType == TaskType.tNew) {
                    return;
                  }
                },
                title: Text('New'),
                trailing: _getTaskStatusTrilling(TaskType.tNew),
              ),
              ListTile(
                onTap: () {
                  if (widget.taskType == TaskType.progress) {
                    return;
                  }
                },
                title: Text('Progress'),
                trailing: _getTaskStatusTrilling(TaskType.progress),
              ),
              ListTile(
                onTap: () {
                  if (widget.taskType == TaskType.completed) {
                    return;
                  }
                },
                title: Text('Completed'),
                trailing: _getTaskStatusTrilling(TaskType.completed),
              ),
              ListTile(
                onTap: () {
                  if (widget.taskType == TaskType.cancelled) {
                    return;
                  }
                },
                title: Text('Cancelled'),
                trailing: _getTaskStatusTrilling(TaskType.cancelled),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget? _getTaskStatusTrilling(TaskType type) {
    return widget.taskType == type ? Icon(Icons.check) : null;
  }
}
