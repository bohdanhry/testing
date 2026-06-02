import 'package:flutter_test/flutter_test.dart';
import 'package:testing/utils/validators.dart';

void main() {
  group('Validators Unit Tests', () {
    test('validateTitle flags empty text values', () {
      expect(Validators.validateTitle(''), 'Title cannot be empty');
      expect(Validators.validateTitle(null), 'Title cannot be empty');
    });

    test('validateTitle accepts non-empty task titles', () {
      expect(Validators.validateTitle('Check testing suite'), isNull);
    });
  });
}
