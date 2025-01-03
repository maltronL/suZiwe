import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:mockito/mockito.dart';

class MockFirestore extends Mock implements FakeFirebaseFirestore {}

// Test data generators
class TestData {
  static DateTime testDate = DateTime(2024, 1, 1);
  
  static Map<String, dynamic> getTestExpenseJson() {
    return {
      'id': 'test-id',
      'amount': 100.0,
      'category': 'Food',
      'date': testDate.toIso8601String(),
    };
  }
} 