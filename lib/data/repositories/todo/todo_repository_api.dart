import 'package:sample_flutter/data/repositories/todo/todo_repository.dart';
import 'package:sample_flutter/domain/models/todo/todo.dart';

class ApiTodoRepository implements TodoRepository {
  @override
  Future<List<Todo>> getAll() async => throw UnimplementedError(
    'ApiTodoRepository.getAll is not implemented yet.',
  );

  @override
  Future<Todo?> findOne(String id) async => throw UnimplementedError(
    'ApiTodoRepository.findOne is not implemented yet.',
  );

  @override
  Future<List<Todo>> findAll() async => throw UnimplementedError(
    'ApiTodoRepository.findAll is not implemented yet.',
  );

  @override
  Future<void> create(Todo todo) async => throw UnimplementedError(
    'ApiTodoRepository.create is not implemented yet.',
  );

  @override
  Future<void> update(Todo todo) async => throw UnimplementedError(
    'ApiTodoRepository.update is not implemented yet.',
  );

  @override
  Future<void> delete(String id) async => throw UnimplementedError(
    'ApiTodoRepository.delete is not implemented yet.',
  );
}
