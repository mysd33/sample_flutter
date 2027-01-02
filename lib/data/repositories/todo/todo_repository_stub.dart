import 'package:sample_flutter/data/repositories/todo/todo_repository.dart';
import 'package:sample_flutter/data/services/local/local_data_service.dart';
import 'package:sample_flutter/domain/models/todo/todo.dart';

class StubTodoRepository implements TodoRepository {
  StubTodoRepository(this._localDataService);

  final LocalDataService _localDataService;

  @override
  Future<List<Todo>> getAll() => _localDataService.getTodos();

  @override
  Future<Todo?> findOne(String id) => _localDataService.findTodo(id);

  @override
  Future<List<Todo>> findAll() => _localDataService.getTodos();

  @override
  Future<void> create(Todo todo) => _localDataService.createTodo(todo);

  @override
  Future<void> update(Todo todo) => _localDataService.updateTodo(todo);

  @override
  Future<void> delete(String id) => _localDataService.deleteTodo(id);
}
