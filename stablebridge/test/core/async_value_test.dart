import 'package:flutter_test/flutter_test.dart';
import 'package:stablebridge/core/async_value.dart';

void main() {
  group('AsyncValue', () {
    test('Loading state', () {
      const value = AsyncValue<int>.loading();
      expect(value, isA<AsyncLoading<int>>());
    });

    test('Data state holds value', () {
      const value = AsyncValue<int>.data(42);
      expect(value, isA<AsyncData<int>>());
      expect((value as AsyncData<int>).value, 42);
    });

    test('Error state holds error and stackTrace', () {
      final error = Exception('test error');
      final stackTrace = StackTrace.current;
      final value = AsyncValue<int>.error(error, stackTrace);

      expect(value, isA<AsyncError<int>>());
      expect((value as AsyncError<int>).error, error);
      expect(value.stackTrace, stackTrace);
    });

    test('pattern matching works', () {
      const AsyncValue<String> value = AsyncValue.data('hello');

      final result = switch (value) {
        AsyncLoading() => 'loading',
        AsyncData(:final value) => 'data: $value',
        AsyncError(:final error) => 'error: $error',
      };

      expect(result, 'data: hello');
    });
  });
}
