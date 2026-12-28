import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/document_manager_provider.dart';

class DocumentsScreen extends ConsumerWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docs = ref.watch(documentManagerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Personal Document Manager')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ref.read(documentManagerProvider.notifier).addDocument(
                name: 'Community_Certificate_${docs.length + 1}.pdf',
                category: 'Identity',
              );
        },
        icon: const Icon(Icons.upload_file_rounded),
        label: const Text('Add Document'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: docs.length,
        itemBuilder: (context, index) {
          final doc = docs[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const Icon(Icons.picture_as_pdf_rounded),
              title: Text(doc.name),
              subtitle: Text('${doc.category} • ${doc.fileSizeLabel}'),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => ref
                    .read(documentManagerProvider.notifier)
                    .deleteDocument(doc.id),
              ),
            ),
          );
        },
      ),
    );
  }
}
