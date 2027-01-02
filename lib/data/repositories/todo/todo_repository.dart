import 'package:sample_flutter/domain/models/todo/todo.dart';

abstract class TodoRepository {
  Future<List<Todo>> getAll();

  /// 指定したIDのTodoが存在しない場合はnullを返す。
  Future<Todo?> findOne(String id);

  Future<List<Todo>> findAll();

  Future<void> create(Todo todo);

  Future<void> update(Todo todo);

  Future<void> delete(String id);
}
