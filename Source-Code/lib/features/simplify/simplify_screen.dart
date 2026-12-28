import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/l10n/app_localizations.dart';

class SimplifyScreen extends ConsumerStatefulWidget {
  const SimplifyScreen({super.key});

  @override
  ConsumerState<SimplifyScreen> createState() => _SimplifyScreenState();
}

class _SimplifyScreenState extends ConsumerState<SimplifyScreen> {
  final _textCtrl = TextEditingController();
  bool _isProcessing = false;
  String? _selectedFileName;
  Map<String, dynamic>? _result;

  @override
  void dispose() {
    _textCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final res = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'png', 'jpg', 'jpeg', 'txt'],
    );
    if (res != null && res.files.isNotEmpty) {
      setState(() {
        _selectedFileName = res.files.first.name;
      });
    }
  }

  Future<void> _simplify() async {
    final input = _textCtrl.text.trim();
    if (input.isEmpty && _selectedFileName == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Paste notice text or upload a PDF/scan.')),
      );
      return;
    }

    setState(() => _isProcessing = true);
    await Future<void>.delayed(const Duration(milliseconds: 600));

    final isTamil = AppLocalizations.of(context).isTamil;
    setState(() {
      _isProcessing = false;
      _result = {
        'summary': isTamil
            ? 'இந்த அறிவிப்பு தகுதியான குடிமக்களுக்கான அரசு சலுகை/விண்ணப்ப நடைமுறையை விளக்குகிறது.'
            : 'This notice outlines an official public application/benefit process with specific eligibility and document requirements.',
        'eligibility': [
          'Resident citizen meeting the stated income/age criteria',
          'Valid Aadhaar & supporting proof',
        ],
        'documents': [
          'Aadhaar Card',
          'Address / Income Proof',
          'Recent Passport Photo',
        ],
        'warning':
            'Verify the official deadline on the source portal before submitting.',
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('simplify'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            l10n.t('simplifyNotice'),
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _textCtrl,
            maxLines: 6,
            decoration: const InputDecoration(
              hintText: 'Paste government circular or notice text here...',
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: _pickFile,
                icon: const Icon(Icons.upload_file_rounded),
                label: Text(l10n.t('uploadPdf')),
              ),
              const SizedBox(width: 12),
              if (_selectedFileName != null)
                Expanded(
                  child: Text(
                    _selectedFileName!,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _isProcessing ? null : _simplify,
            icon: _isProcessing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.auto_awesome_rounded),
            label: Text(_isProcessing ? 'Simplifying...' : 'Simplify Now'),
          ),
          if (_result != null) ...[
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Simplified Explanation',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(_result!['summary'] as String),
                    const SizedBox(height: 12),
                    const Text(
                      'Required Documents:',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    ...(_result!['documents'] as List<String>)
                        .map((d) => Text('• $d')),
                    const SizedBox(height: 12),
                    Text(
                      'Note: ${_result!['warning']}',
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
