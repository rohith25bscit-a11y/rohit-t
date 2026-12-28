class NoticeCategory {
  const NoticeCategory({
    required this.id,
    required this.nameEn,
    required this.nameTa,
    required this.iconName,
    required this.noticeCount,
  });

  final String id;
  final String nameEn;
  final String nameTa;
  final String iconName;
  final int noticeCount;
}

class SimplifiedSummary {
  const SimplifiedSummary({
    required this.summaryEn,
    required this.summaryTa,
    required this.eligibility,
    required this.requiredDocuments,
    required this.applicationSteps,
    required this.fees,
    required this.warnings,
  });

  final String summaryEn;
  final String summaryTa;
  final List<String> eligibility;
  final List<String> requiredDocuments;
  final List<String> applicationSteps;
  final String fees;
  final List<String> warnings;
}

class NoticeModel {
  const NoticeModel({
    required this.id,
    required this.titleEn,
    required this.titleTa,
    required this.department,
    required this.categoryId,
    required this.location,
    required this.publishedAt,
    required this.deadline,
    required this.isVerified,
    required this.sourceUrl,
    required this.pdfUrl,
    required this.rawText,
    required this.simplified,
    this.isFeatured = false,
  });

  final String id;
  final String titleEn;
  final String titleTa;
  final String department;
  final String categoryId;
  final String location;
  final DateTime publishedAt;
  final DateTime? deadline;
  final bool isVerified;
  final String sourceUrl;
  final String pdfUrl;
  final String rawText;
  final SimplifiedSummary simplified;
  final bool isFeatured;
}

class ChecklistTask {
  const ChecklistTask({
    required this.id,
    required this.title,
    required this.noticeId,
    required this.priority,
    this.dueDate,
    this.notes = '',
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String noticeId;
  final String priority; // 'high', 'medium', 'low'
  final DateTime? dueDate;
  final String notes;
  final bool isCompleted;

  ChecklistTask copyWith({
    String? title,
    String? priority,
    DateTime? dueDate,
    String? notes,
    bool? isCompleted,
  }) {
    return ChecklistTask(
      id: id,
      title: title ?? this.title,
      noticeId: noticeId,
      priority: priority ?? this.priority,
      dueDate: dueDate ?? this.dueDate,
      notes: notes ?? this.notes,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
