import 'package:flutter/material.dart';
import '../model/task.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback? onDelete;
  final VoidCallback? onComplete;

  const TaskCard({
    super.key,
    required this.task,
    this.onDelete,
    this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  task.name,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.delete_outline, color: Colors.red, size: 24),
                  onPressed: onDelete,
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.blue),
                  ),
                  child: Text('Start', style: TextStyle(color: Colors.blue)),
                ),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.blue),
                  ),
                  child: Text('Continue', style: TextStyle(color: Colors.blue)),
                ),
                ElevatedButton(
                  onPressed: task.isCompleted ? null : onComplete,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: task.isCompleted ? Colors.grey : Colors.blue,
                    disabledBackgroundColor: Colors.grey,
                  ),
                  child: Text(
                    task.isCompleted ? 'Done' : 'Complete',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  '🎵 Pause Today (Use ${task.tokensCost} Token${task.tokensCost > 1 ? 's' : ''})',
                  style: TextStyle(color: Colors.blue, fontSize: 14),
                ),
                Text(
                  task.frequency,
                  style: TextStyle(color: Colors.blue, fontSize: 14),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
