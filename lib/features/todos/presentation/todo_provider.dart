import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_domain/todo.dart';
import 'package:todo_domain/todo_repository.dart';

import '../data/fake_todo_repository.dart';

final todoRepositoryProvider = Provider<TodoRepository>((ref) {
  return FakeTodoRepository();
});

final todoProvider =
    NotifierProvider<TodoNotifier, List<Todo>>(TodoNotifier.new);

class TodoNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    return ref.watch(todoRepositoryProvider).getTodos();
  }

  void addTodo({
    required String title,
    required String description,
  }) {
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty) return;

    ref.read(todoRepositoryProvider).addTodo(
          Todo.create(
            title: cleanTitle,
            description: description.trim(),
          ),
        );
    state = ref.read(todoRepositoryProvider).getTodos();
  }

  void toggleTodo(String id) {
    ref.read(todoRepositoryProvider).toggleTodo(id);
    state = ref.read(todoRepositoryProvider).getTodos();
  }
}
