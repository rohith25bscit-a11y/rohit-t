import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'notice_model.dart';

class NoticeRepository {
  List<NoticeCategory> getCategories() => const [
        NoticeCategory(
          id: 'education',
          nameEn: 'Education',
          nameTa: 'கல்வி',
          iconName: 'school',
          noticeCount: 14,
        ),
        NoticeCategory(
          id: 'scholarships',
          nameEn: 'Scholarships',
          nameTa: 'கல்வி உதவித்தொகை',
          iconName: 'workspace_premium',
          noticeCount: 9,
        ),
        NoticeCategory(
          id: 'employment',
          nameEn: 'Employment',
          nameTa: 'வேலைவாய்ப்பு',
          iconName: 'work',
          noticeCount: 18,
        ),
        NoticeCategory(
          id: 'schemes',
          nameEn: 'Govt Schemes',
          nameTa: 'அரசு திட்டங்கள்',
          iconName: 'account_balance',
          noticeCount: 22,
        ),
        NoticeCategory(
          id: 'taxation',
          nameEn: 'Taxation',
          nameTa: 'வரிவிதிப்பு',
          iconName: 'receipt_long',
          noticeCount: 7,
        ),
        NoticeCategory(
          id: 'property',
          nameEn: 'Property',
          nameTa: 'சொத்து',
          iconName: 'home_work',
          noticeCount: 6,
        ),
        NoticeCategory(
          id: 'health',
          nameEn: 'Health',
          nameTa: 'சுகாதாரம்',
          iconName: 'health_and_safety',
          noticeCount: 11,
        ),
        NoticeCategory(
          id: 'public_services',
          nameEn: 'Public Services',
          nameTa: 'பொது சேவைகள்',
          iconName: 'public',
          noticeCount: 15,
        ),
      ];

  List<NoticeModel> getNotices() {
    final now = DateTime.now();
    return [
      NoticeModel(
        id: 'n1',
        titleEn: 'Post-Matric Scholarship Renewal 2026-27',
        titleTa: 'கல்லூரி கல்வி உதவித்தொகை புதுப்பித்தல் 2026-27',
        department: 'Department of Higher Education',
        categoryId: 'scholarships',
        location: 'Tamil Nadu',
        publishedAt: now.subtract(const Duration(days: 2)),
        deadline: now.add(const Duration(days: 18)),
        isVerified: true,
        isFeatured: true,
        sourceUrl: 'https://scholarships.gov.in',
        pdfUrl: 'https://scholarships.gov.in/notice-2026.pdf',
        rawText:
            'Applications are invited from eligible SC/ST/BC/MBC students for renewal of Post-Matric Scholarship for the academic year 2026-27. Annual family income must not exceed Rs. 2,50,000.',
        simplified: const SimplifiedSummary(
          summaryEn:
              'College students from eligible communities can renew their annual scholarship before the deadline if family income is under ₹2.5 lakh.',
          summaryTa:
              'குடும்ப ஆண்டு வருமானம் ₹2.5 லட்சத்திற்குள் உள்ள தகுதியான கல்லூரி மாணவர்கள் தங்கள் கல்வி உதவித்தொகையைப் புதுப்பிக்கலாம்.',
          eligibility: [
            'Enrolled in recognized college/university',
            'Annual family income below ₹2,50,000',
            'Minimum 75% attendance in previous semester',
          ],
          requiredDocuments: [
            'Aadhaar Card',
            'Income Certificate (valid)',
            'Previous year mark sheet',
            'Bank passbook copy (Aadhaar-seeded)',
          ],
          applicationSteps: [
            'Log in to the State Scholarship Portal with your student ID.',
            'Verify bank account and Aadhaar details.',
            'Upload latest mark sheet and income certificate.',
            'Submit and download the acknowledgment receipt.',
          ],
          fees: 'No application fee (Free)',
          warnings: [
            'Ensure your bank account is Aadhaar-seeded to avoid payment failure.',
          ],
        ),
      ),
      NoticeModel(
        id: 'n2',
        titleEn: 'Municipal Property Tax Rebate Window',
        titleTa: 'நகராட்சி சொத்து வரி தள்ளுபடி அறிவிப்பு',
        department: 'Municipal Administration & Water Supply',
        categoryId: 'property',
        location: 'Chennai & Urban Local Bodies',
        publishedAt: now.subtract(const Duration(days: 5)),
        deadline: now.add(const Duration(days: 10)),
        isVerified: true,
        isFeatured: true,
        sourceUrl: 'https://tnurbantree.tn.gov.in',
        pdfUrl: 'https://tnurbantree.tn.gov.in/tax-rebate.pdf',
        rawText:
            'Property owners paying half-yearly property tax on or before the 15th of the first month are eligible for a 5% early-bird rebate.',
        simplified: const SimplifiedSummary(
          summaryEn:
              'Pay your half-yearly property tax early to get an automatic 5% discount on your bill.',
          summaryTa:
              'அரையாண்டு சொத்து வரியை முன்கூட்டியே செலுத்தினால் 5% தள்ளுபடி கிடைக்கும்.',
          eligibility: [
            'Residential and commercial property owners',
            'No pending arrears from previous quarters',
          ],
          requiredDocuments: [
            'Property Tax Assessment Number',
            'Previous payment receipt (optional)',
          ],
          applicationSteps: [
            'Visit the municipal tax portal or local ward office.',
            'Enter your Property Assessment Number.',
            'Pay online via UPI/NetBanking to receive the 5% rebate.',
          ],
          fees: 'Tax amount minus 5% rebate',
          warnings: [
            'Late payments after the due date incur a 1% monthly penalty.',
          ],
        ),
      ),
      NoticeModel(
        id: 'n3',
        titleEn: 'State Public Service Group IV Recruitment Notification',
        titleTa: 'அரசு பணியாளர் தேர்வாணையம் குரூப் IV வேலைவாய்ப்பு',
        department: 'Public Service Commission',
        categoryId: 'employment',
        location: 'Statewide',
        publishedAt: now.subtract(const Duration(days: 1)),
        deadline: now.add(const Duration(days: 28)),
        isVerified: true,
        isFeatured: false,
        sourceUrl: 'https://tnpsc.gov.in',
        pdfUrl: 'https://tnpsc.gov.in/group4-2026.pdf',
        rawText:
            'Direct recruitment for 6,244 vacancies in Junior Assistant, Village Administrative Officer, and Typist posts. Minimum qualification: SSLC (10th Pass).',
        simplified: const SimplifiedSummary(
          summaryEn:
              '6,244 government job openings for 10th-pass candidates across VAO, Junior Assistant, and Typist roles.',
          summaryTa:
              '10-ஆம் வகுப்பு தேர்ச்சி பெற்றவர்களுக்கு 6,244 அரசு பணியிடங்களுக்கான அறிவிப்பு.',
          eligibility: [
            'Age 18 to 32 years (relaxation for reserved categories)',
            'Passed SSLC (10th standard) or equivalent',
          ],
          requiredDocuments: [
            'One-Time Registration (OTR) ID',
            'SSLC Mark Sheet',
            'Community Certificate (if applicable)',
            'Recent passport-size photo & signature',
          ],
          applicationSteps: [
            'Complete One-Time Registration (OTR) if not done.',
            'Select Group IV Notification and fill in exam center.',
            'Pay ₹100 exam fee (if not exempted) and submit.',
          ],
          fees: '₹100 exam fee (Exemptions apply for SC/ST/PwD)',
          warnings: [
            'Double-check your photo and signature dimensions before uploading.',
          ],
        ),
      ),
      NoticeModel(
        id: 'n4',
        titleEn: 'Free Annual Health Screening Camp for Senior Citizens',
        titleTa: 'மூத்த குடிமக்களுக்கான இலவச மருத்துவ பரிசோதனை முகாம்',
        department: 'Department of Public Health',
        categoryId: 'health',
        location: 'All District Hospitals',
        publishedAt: now.subtract(const Duration(days: 3)),
        deadline: now.add(const Duration(days: 14)),
        isVerified: true,
        sourceUrl: 'https://nhm.tn.gov.in',
        pdfUrl: 'https://nhm.tn.gov.in/senior-camp.pdf',
        rawText:
            'Comprehensive diabetes, hypertension, and vision screening for citizens aged 60 and above at all Primary Health Centres.',
        simplified: const SimplifiedSummary(
          summaryEn:
              'Citizens aged 60+ can get free blood sugar, BP, and eye checkups at nearby Primary Health Centres.',
          summaryTa:
              '60 வயதுக்கு மேற்பட்டவர்கள் அருகிலுள்ள ஆரம்ப சுகாதார நிலையங்களில் இலவச சர்க்கரை, ரத்த அழுத்தம் மற்றும் கண் பரிசோதனை செய்து கொள்ளலாம்.',
          eligibility: ['Citizens aged 60 years and above'],
          requiredDocuments: ['Aadhaar Card or Senior Citizen ID'],
          applicationSteps: [
            'Visit your nearest Primary Health Centre between 9 AM and 2 PM.',
            'Show your Aadhaar card at the registration desk.',
          ],
          fees: 'Completely Free',
          warnings: ['Fasting for 8 hours is recommended for blood sugar test.'],
        ),
      ),
    ];
  }
}

final noticeRepositoryProvider = Provider<NoticeRepository>((ref) {
  return NoticeRepository();
});

final noticesProvider = Provider<List<NoticeModel>>((ref) {
  return ref.read(noticeRepositoryProvider).getNotices();
});

final categoriesProvider = Provider<List<NoticeCategory>>((ref) {
  return ref.read(noticeRepositoryProvider).getCategories();
});
