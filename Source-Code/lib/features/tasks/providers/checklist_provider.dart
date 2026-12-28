import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../notices/data/notice_model.dart';

class ChecklistNotifier extends StateNotifier<List<ChecklistTask>> {
  ChecklistNotifier()
      : super([
          ChecklistTask(
            id: 't1',
            title: 'Verify Aadhaar-seeded bank account',
            noticeId: 'n1',
            priority: 'high',
            dueDate: DateTime.now().add(const Duration(days: 5)),
            notes: 'Required for Post-Matric Scholarship renewal',
          ),
          ChecklistTask(
            id: 't2',
            title: 'Download latest semester mark sheet',
            noticeId: 'n1',
            priority: 'medium',
            dueDate: DateTime.now().add(const Duration(days: 7)),
          ),
          ChecklistTask(
            id: 't3',
            title: 'Pay half-yearly property tax for 5% rebate',
            noticeId: 'n2',
            priority: 'high',
            dueDate: DateTime.now().add(const Duration(days: 10)),
            isCompleted: true,
          ),
        ]);

  void addTask({
    required String title,
    String noticeId = 'custom',
    String priority = 'medium',
    DateTime? dueDate,
    String notes = '',
  }) {
    final task = ChecklistTask(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      noticeId: noticeId,
      priority: priority,
      dueDate: dueDate,
      notes: notes,
    );
    state = [task, ...state];
  }

  void toggleComplete(String id) {
    state = [
      for (final t in state)
        if (t.id == id) t.copyWith(isCompleted: !t.isCompleted) else t,
    ];
  }

  void deleteTask(String id) {
    state = state.where((t) => t.id != id).toList();
  }
}

final checklistProvider =
    StateNotifierProvider<ChecklistNotifier, List<ChecklistTask>>(
  (ref) => ChecklistNotifier(),
);
