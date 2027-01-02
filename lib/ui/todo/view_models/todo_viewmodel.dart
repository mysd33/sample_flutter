import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sample_flutter/config/dependencies.dart';
import 'package:sample_flutter/data/repositories/todo/todo_repository.dart';
import 'package:sample_flutter/domain/models/todo/todo.dart';

part 'todo_viewmodel.g.dart';

@riverpod
class TodoViewModel extends _$TodoViewModel {
  static int _nextId = 0;
  int _refreshVersion = 0;

  @override
  Future<List<Todo>> build() {
    return ref.watch(todoRepositoryProvider).findAll();
  }

  Future<void> create(String title) async {
    final repository = ref.read(todoRepositoryProvider);
    final now = DateTime.now();
    final id = '${now.microsecondsSinceEpoch}-${_nextId++}';
    await repository.create(Todo(id, title, now));
    await _refresh(repository);
  }

  Future<void> complete(Todo todo) async {
    final repository = ref.read(todoRepositoryProvider);
    await repository.update(Todo.withFinished(todo, true));
    await _refresh(repository);
  }

  Future<void> delete(String id) async {
    final repository = ref.read(todoRepositoryProvider);
    await repository.delete(id);
    await _refresh(repository);
  }

  Future<void> _refresh(TodoRepository repository) async {
    final version = ++_refreshVersion;
    final result = await AsyncValue.guard(repository.findAll);
    if (ref.mounted && version == _refreshVersion) {
      state = result;
    }
  }
}
