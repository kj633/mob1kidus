import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../todo_provider.dart';
import '../widgets/todo_tile.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todoProvider);
    final completed = todos.where((todo) => todo.isCompleted).length;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My To-Do List'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.m),
            child: Center(
              child: Text('${todos.length} tasks'),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/add'),
        icon: const Icon(Icons.add),
        label: const Text('Add task'),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.m),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your tasks', style: theme.textTheme.headlineMedium),
                      const SizedBox(height: AppSpacing.s),
                      Text(
                        '$completed of ${todos.length} completed',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppSpacing.m),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 250),
                          child: todos.isEmpty
                              ? Center(
                                  key: const ValueKey('empty'),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.checklist,
                                        size: 64,
                                        color: theme.colorScheme.primary,
                                      ),
                                      const SizedBox(height: AppSpacing.m),
                                      Text(
                                        'No tasks yet',
                                        style: theme.textTheme.titleLarge,
                                      ),
                                      const SizedBox(height: AppSpacing.s),
                                      const Text('Tap “Add task” to create your first task.'),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  key: const ValueKey('task-list'),
                                  itemCount: todos.length,
                                  itemBuilder: (context, index) {
                                    final todo = todos[index];
                                    return TodoTile(
                                      todo: todo,
                                      onTap: () => context.push('/task/${todo.id}'),
                                      onChanged: (_) => ref
                                          .read(todoProvider.notifier)
                                          .toggleTodo(todo.id),
                                    );
                                  },
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
