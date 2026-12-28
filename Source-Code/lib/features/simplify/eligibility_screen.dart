import 'package:flutter/material.dart';

class EligibilityScreen extends StatefulWidget {
  const EligibilityScreen({super.key});

  @override
  State<EligibilityScreen> createState() => _EligibilityScreenState();
}

class _EligibilityScreenState extends State<EligibilityScreen> {
  bool _isStudent = true;
  bool _incomeUnderLimit = true;
  bool _hasAadhaar = true;
  bool _checked = false;

  @override
  Widget build(BuildContext context) {
    final matches = _isStudent && _incomeUnderLimit && _hasAadhaar;

    return Scaffold(
      appBar: AppBar(title: const Text('Eligibility Checker')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Answer a few quick questions to compare against the Post-Matric Scholarship criteria:',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            title: const Text('Enrolled in a recognized college/university?'),
            value: _isStudent,
            onChanged: (v) => setState(() => _isStudent = v),
          ),
          SwitchListTile(
            title: const Text('Annual family income below ₹2,50,000?'),
            value: _incomeUnderLimit,
            onChanged: (v) => setState(() => _incomeUnderLimit = v),
          ),
          SwitchListTile(
            title: const Text('Have Aadhaar-seeded bank account?'),
            value: _hasAadhaar,
            onChanged: (v) => setState(() => _hasAadhaar = v),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => setState(() => _checked = true),
            child: const Text('Check Eligibility'),
          ),
          if (_checked) ...[
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      matches
                          ? 'Likely Eligible (Preliminary Check)'
                          : 'Missing Criteria Detected',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Note: This is an informational check and does not guarantee final approval by the department.',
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
