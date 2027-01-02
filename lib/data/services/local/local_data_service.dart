import 'package:sample_flutter/domain/models/todo/todo.dart';
import 'package:sample_flutter/domain/models/user/user.dart';

/// APIClientのスタブ用のローカルデータサービス
class LocalDataService {
  final Map<String, Todo> _todos = {};

  final Map<String, User> _users = const {
    "yamada@xxx.co.jp": User(
      id: "yamada@xxx.co.jp",
      name: "山田太郎",
      isAdmin: true,
      password: "password",
    ),
    "tamura@xxx.co.jp": User(
      id: "tamura@xxx.co.jp",
      name: "田村一郎",
      password: "password",
    ),
  };

  Future<List<User>> getUsers() async {
    // ダミーの遅延処理
    await Future.delayed(const Duration(seconds: 1));
    return _users.values.toList();
  }

  Future<User?> findOne(String userId) async {
    // ダミーの遅延処理
    await Future.delayed(const Duration(seconds: 1));
    return _users[userId];
  }

  Future<List<Todo>> getTodos() async => _todos.values.toList();

  Future<Todo?> findTodo(String id) async => _todos[id];

  Future<void> createTodo(Todo todo) async {
    if (_todos.containsKey(todo.id)) {
      throw StateError('Todo already exists: ${todo.id}');
    }
    _todos[todo.id] = todo;
  }

  Future<void> updateTodo(Todo todo) async {
    if (!_todos.containsKey(todo.id)) {
      throw StateError('Todo not found: ${todo.id}');
    }
    _todos[todo.id] = todo;
  }

  Future<void> deleteTodo(String id) async {
    if (_todos.remove(id) == null) {
      throw StateError('Todo not found: $id');
    }
  }
}
