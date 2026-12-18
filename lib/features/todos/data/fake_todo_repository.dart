import 'package:todo_domain/todo.dart';
import 'package:todo_domain/todo_repository.dart';

class FakeTodoRepository implements TodoRepository {
  final List<Todo> _todos = [];

  @override
  List<Todo> getTodos() => List.unmodifiable(_todos);

  @override
  void addTodo(Todo todo) {
    _todos.insert(0, todo);
  }

  @override
  void toggleTodo(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index == -1) return;

    final current = _todos[index];
    _todos[index] = current.copyWith(isCompleted: !current.isCompleted);
  }
}
