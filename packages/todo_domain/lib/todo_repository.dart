import 'todo.dart';

abstract interface class TodoRepository {
  List<Todo> getTodos();
  void addTodo(Todo todo);
  void toggleTodo(String id);
}
