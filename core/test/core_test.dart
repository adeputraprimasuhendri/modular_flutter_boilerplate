import 'package:flutter_test/flutter_test.dart';
import 'package:core/core.dart';

void main() {
  group('Result', () {
    test('Success returns data in fold', () {
      const result = Success('data');
      final value = result.fold(
        onSuccess: (data) => data,
        onFailure: (e) => 'error',
      );
      expect(value, 'data');
      expect(result.isSuccess, true);
      expect(result.isFailure, false);
    });

    test('Failure returns error in fold', () {
      const result = FailureResult(NetworkFailure());
      final value = result.fold(
        onSuccess: (data) => 'data',
        onFailure: (e) => e.toString(),
      );
      expect(value, 'Network error');
      expect(result.isSuccess, false);
      expect(result.isFailure, true);
    });
  });

  group('StringExtensions', () {
    test('capitalize works', () {
      expect('hello'.capitalize, 'Hello');
      expect(''.capitalize, '');
    });

    test('isEmail works', () {
      expect('test@example.com'.isEmail, true);
      expect('invalid-email'.isEmail, false);
    });
  });
}
