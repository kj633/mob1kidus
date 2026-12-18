import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_spacing.dart';
import 'package:todo_domain/todo.dart';

import '../todo_provider.dart';

class TodoDetailScreen extends ConsumerWidget {
  const TodoDetailScreen({required this.todoId, super.key});

  final String todoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todoProvider);
    final matches = todos.where((todo) => todo.id == todoId);
    final theme = Theme.of(context);

    if (matches.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Task details')),
        body: const Center(child: Text('Task not found.')),
      );
    }

    final todo = matches.first;

    return Scaffold(
      appBar: AppBar(title: const Text('Task details')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.l),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        todo.isCompleted
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        color: todo.isCompleted
                            ? theme.colorScheme.primary
                            : theme.colorScheme.secondary,
                      ),
                      const SizedBox(width: AppSpacing.s),
                      Text(
                        todo.isCompleted ? 'Completed' : 'Not completed',
                        style: theme.textTheme.labelLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.l),
                  Text(
                    todo.title,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      decoration: todo.isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.m),
                  Text('Description', style: theme.textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.s),
                  Text(
                    todo.description.isEmpty
                        ? 'No description was added.'
                        : todo.description,
                    style: theme.textTheme.bodyLarge,
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => ref
                          .read(todoProvider.notifier)
                          .toggleTodo(todo.id),
                      icon: Icon(
                        todo.isCompleted
                            ? Icons.undo
                            : Icons.check,
                      ),
                      label: Text(
                        todo.isCompleted
                            ? 'Mark as not completed'
                            : 'Mark as completed',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
