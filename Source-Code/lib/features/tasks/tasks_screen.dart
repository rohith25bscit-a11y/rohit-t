import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/l10n/app_localizations.dart';
import 'providers/checklist_provider.dart';

class TasksScreen extends ConsumerWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tasks = ref.watch(checklistProvider);
    final completed = tasks.where((t) => t.isCompleted).length;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('myTasks'))),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ref.read(checklistProvider.notifier).addTask(
                title: 'Prepare supporting documents',
                priority: 'high',
                dueDate: DateTime.now().add(const Duration(days: 3)),
              );
        },
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Task'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Progress: $completed of ${tasks.length} completed',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: tasks.isEmpty ? 0 : completed / tasks.length,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...tasks.map(
            (task) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: CheckboxListTile(
                value: task.isCompleted,
                onChanged: (_) =>
                    ref.read(checklistProvider.notifier).toggleComplete(task.id),
                title: Text(
                  task.title,
                  style: TextStyle(
                    decoration:
                        task.isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text('Priority: ${task.priority.toUpperCase()}'),
                secondary: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () =>
                      ref.read(checklistProvider.notifier).deleteTask(task.id),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
