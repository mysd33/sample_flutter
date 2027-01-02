/// Todoリストのドメインクラス
class Todo {
  const Todo(this.id, this.title, this.createAt, {this.finished = false});

  Todo.withFinished(Todo todo, bool finished)
    : this(todo.id, todo.title, todo.createAt, finished: finished);

  final String id;
  final String title;
  final bool finished;
  final DateTime createAt;
}
