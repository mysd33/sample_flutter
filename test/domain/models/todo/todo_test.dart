import 'package:flutter_test/flutter_test.dart';
import 'package:sample_flutter/domain/models/todo/todo.dart';

void main() {
  test('withFinished changes only the finished state', () {
    final createdAt = DateTime(2027, 1, 2);
    final original = Todo('id', 'title', createdAt);

    final finished = Todo.withFinished(original, true);
    final unfinished = Todo.withFinished(finished, false);

    for (final todo in [finished, unfinished]) {
      expect(todo.id, original.id);
      expect(todo.title, original.title);
      expect(todo.createAt, original.createAt);
    }
    expect(finished.finished, isTrue);
    expect(unfinished.finished, isFalse);
    expect(original.finished, isFalse);
  });
}
