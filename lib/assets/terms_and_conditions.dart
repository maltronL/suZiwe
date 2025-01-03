import 'package:flutter/material.dart';

class TermsAndConditions extends StatelessWidget {
  const TermsAndConditions({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms and Conditions'),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'suZiwe: Financial Survival Companion\nTerms and Conditions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Text(
              '1. Acceptance of Terms',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              'By accessing and using suZiwe, you acknowledge that you have read, understood, and agree to be bound by these terms and conditions.',
            ),
            SizedBox(height: 16),
            Text(
              '2. Financial Information Disclaimer',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              'Currency rates, prices, and financial information provided through suZiwe are for informational purposes only. While we strive for accuracy, we cannot guarantee the precision of real-time data. Users should verify information before making financial decisions.',
            ),
            SizedBox(height: 16),
            Text(
              '3. User Contributions',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              'Users who contribute price updates and market information must ensure accuracy and truthfulness. Intentional submission of false information may result in account termination.',
            ),
            SizedBox(height: 16),
            Text(
              '4. Privacy and Data Security',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              'We implement security measures to protect your data but cannot guarantee absolute security. Personal financial information is encrypted and stored securely. Review our Privacy Policy for details.',
            ),
            SizedBox(height: 16),
            Text(
              '5. Service Availability',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              'suZiwe strives for continuous service availability but may experience interruptions due to maintenance, updates, or technical issues. We are not liable for any losses due to service unavailability.',
            ),
            SizedBox(height: 16),
            Text(
              '6. User Responsibilities',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              'Users are responsible for maintaining account security, providing accurate information, and using the app in compliance with Zimbabwean laws and regulations.',
            ),
            SizedBox(height: 16),
            Text(
              '7. Limitation of Liability',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              'suZiwe is not liable for financial losses, decisions, or consequences resulting from app usage. Users acknowledge that all financial decisions are made at their own risk.',
            ),
            SizedBox(height: 16),
            Text(
              '8. Updates to Terms',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              'We reserve the right to modify these terms at any time. Users will be notified of significant changes, and continued app usage constitutes acceptance of updated terms.',
            ),
            SizedBox(height: 16),
            Text(
              '9. Contact Information',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              'For questions or concerns regarding these terms, contact our support team through the app or at support@suziwe.com',
            ),
          ],
        ),
      ),
    );
  }
}
