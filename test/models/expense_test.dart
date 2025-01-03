import 'package:flutter_test/flutter_test.dart';
import 'package:suziwe/models/expense.dart';
import '../helpers/test_helpers.dart';

void main() {
  group('Expense Model', () {
    late DateTime testDate;
    
    setUp(() {
      testDate = TestData.testDate;
    });

    test('should create from constructor', () {
      final expense = Expense(
        id: 'test-id',
        amount: 100.0,
        category: 'Food',
        date: testDate,
      );

      expect(expense.id, 'test-id');
      expect(expense.amount, 100.0);
      expect(expense.category, 'Food');
      expect(expense.date, testDate);
    });

    test('should create from JSON', () {
      final json = TestData.getTestExpenseJson();
      final expense = Expense.fromJson(json);

      expect(expense.id, 'test-id');
      expect(expense.amount, 100.0);
      expect(expense.category, 'Food');
      expect(expense.date, testDate);
    });

    test('should convert to JSON', () {
      final expense = Expense(
        id: 'test-id',
        amount: 100.0,
        category: 'Food',
        date: testDate,
      );

      final json = expense.toJson();

      expect(json['id'], 'test-id');
      expect(json['amount'], 100.0);
      expect(json['category'], 'Food');
      expect(json['date'], testDate.toIso8601String());
    });
  });
} 