import 'package:flutter_riverpod/flutter_riverpod.dart';

class PersonalDocument {
  const PersonalDocument({
    required this.id,
    required this.name,
    required this.category,
    required this.addedAt,
    this.expiryDate,
    this.fileSizeLabel = '1.2 MB',
  });

  final String id;
  final String name;
  final String category; // Identity, Education, Address, Application
  final DateTime addedAt;
  final DateTime? expiryDate;
  final String fileSizeLabel;
}

class DocumentManagerNotifier extends StateNotifier<List<PersonalDocument>> {
  DocumentManagerNotifier()
      : super([
          PersonalDocument(
            id: 'd1',
            name: 'Aadhaar_Card_Masked.pdf',
            category: 'Identity',
            addedAt: DateTime.now().subtract(const Duration(days: 30)),
            fileSizeLabel: '420 KB',
          ),
          PersonalDocument(
            id: 'd2',
            name: 'Income_Certificate_2026.pdf',
            category: 'Application',
            addedAt: DateTime.now().subtract(const Duration(days: 12)),
            expiryDate: DateTime.now().add(const Duration(days: 180)),
            fileSizeLabel: '890 KB',
          ),
        ]);

  void addDocument({
    required String name,
    required String category,
    String fileSizeLabel = '1.0 MB',
    DateTime? expiryDate,
  }) {
    state = [
      PersonalDocument(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: name,
        category: category,
        addedAt: DateTime.now(),
        expiryDate: expiryDate,
        fileSizeLabel: fileSizeLabel,
      ),
      ...state,
    ];
  }

  void deleteDocument(String id) {
    state = state.where((d) => d.id != id).toList();
  }
}

final documentManagerProvider =
    StateNotifierProvider<DocumentManagerNotifier, List<PersonalDocument>>(
  (ref) => DocumentManagerNotifier(),
);
