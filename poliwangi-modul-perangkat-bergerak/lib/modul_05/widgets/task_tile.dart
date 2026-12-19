import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task, required this.onToggle});
  final Task task;
  final ValueChanged<Task> onToggle;

  @override
  Widget build(BuildContext context) {
    final tanggal = Task.bacaTanggal(task);
    return Card(
      child: CheckboxListTile(
        value: task.done,
        onChanged: (_) => onToggle(task),
        controlAffinity: ListTileControlAffinity.leading,
        title: Text(task.title, style: TextStyle(
          decoration: task.done ? TextDecoration.lineThrough : null,
          fontWeight: FontWeight.w600,
        )),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text('${task.course} • Prioritas ${Task.labelPrioritas(task.prioritas)}'
            '${tanggal == null ? '' : ' • ${tanggal.day}/${tanggal.month}/${tanggal.year}'}'),
        ),
      ),
    );
  }
}
