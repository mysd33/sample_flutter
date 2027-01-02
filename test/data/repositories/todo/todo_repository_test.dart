import 'package:flutter_test/flutter_test.dart';
import 'package:sample_flutter/data/repositories/todo/todo_repository_api.dart';
import 'package:sample_flutter/data/repositories/todo/todo_repository_stub.dart';
import 'package:sample_flutter/data/services/local/local_data_service.dart';
import 'package:sample_flutter/domain/models/todo/todo.dart';

void main() {
  group('StubTodoRepository', () {
    late StubTodoRepository repository;
    late Todo todo;

    setUp(() {
      repository = StubTodoRepository(LocalDataService());
      todo = Todo('1', 'Task', DateTime(2027));
    });

    test('creates, reads, updates and deletes a todo', () async {
      expect(await repository.getAll(), isEmpty);
      expect(await repository.findOne(todo.id), isNull);

      await repository.create(todo);
      expect(await repository.findOne(todo.id), same(todo));
      expect(await repository.getAll(), [todo]);
      expect(await repository.findAll(), [todo]);

      final updated = Todo.withFinished(todo, true);
      await repository.update(updated);
      expect(await repository.findOne(todo.id), same(updated));

      await repository.delete(todo.id);
      expect(await repository.findOne(todo.id), isNull);
      expect(await repository.findAll(), isEmpty);
    });

    test(
      'rejects duplicate IDs and updates or deletes of missing todos',
      () async {
        await expectLater(repository.update(todo), throwsStateError);
        await expectLater(repository.delete(todo.id), throwsStateError);
        await repository.create(todo);
        await expectLater(repository.create(todo), throwsStateError);
        expect(await repository.findOne(todo.id), same(todo));
      },
    );

    test('returns a list that does not change the stored todos', () async {
      await repository.create(todo);
      final todos = await repository.getAll();
      todos.clear();
      expect(await repository.findAll(), [todo]);
    });
  });

  test('ApiTodoRepository methods are not implemented', () async {
    final repository = ApiTodoRepository();
    final todo = Todo('1', 'Task', DateTime(2027));

    await expectLater(repository.getAll(), throwsUnimplementedError);
    await expectLater(repository.findOne(todo.id), throwsUnimplementedError);
    await expectLater(repository.findAll(), throwsUnimplementedError);
    await expectLater(repository.create(todo), throwsUnimplementedError);
    await expectLater(repository.update(todo), throwsUnimplementedError);
    await expectLater(repository.delete(todo.id), throwsUnimplementedError);
  });
}
