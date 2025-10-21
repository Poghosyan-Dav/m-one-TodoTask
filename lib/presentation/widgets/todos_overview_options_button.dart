import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_one_todos_task/core/utils/app_strings.dart';

import '../blocs/overview_bloc/todos_overview_bloc.dart';

enum TodosOverviewOption { toggleAll, clearCompleted }

class TodosOverviewOptionsButton extends StatelessWidget {
  const TodosOverviewOptionsButton({super.key});

  @override
  Widget build(BuildContext context) {

    final todos = context.select((TodosOverviewBloc bloc) => bloc.state.todos);
    final hasTodos = todos.isNotEmpty;
    final completedTodosAmount = todos.where((todo) => todo.isCompleted).length;

    return PopupMenuButton<TodosOverviewOption>(
      shape: const ContinuousRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      tooltip: AppStrings.todosOverviewOptionsTooltip,
      color: Theme.of(context).colorScheme.background,
      onSelected: (options) {
        switch (options) {
          case TodosOverviewOption.toggleAll:
            context.read<TodosOverviewBloc>().add(
              const TodosOverviewToggleAllRequested(),
            );
          case TodosOverviewOption.clearCompleted:
            context.read<TodosOverviewBloc>().add(
              const TodosOverviewClearCompletedRequested(),
            );
        }
      },
      itemBuilder: (context) {
        return [
          PopupMenuItem(
            value: TodosOverviewOption.toggleAll,
            enabled: hasTodos,
            child: Text(
              completedTodosAmount == todos.length
                  ? AppStrings.todosOverviewMarkAllIncompleteButtonText
                  : AppStrings.todosOverviewMarkAllCompleteText,
            ),
          ),
          PopupMenuItem(
            value: TodosOverviewOption.clearCompleted,
            enabled: hasTodos && completedTodosAmount > 0,
            child: Text('${AppStrings.todosOverviewClearCompletedButtonText} ($completedTodosAmount)'),
          ),
        ];
      },
      icon: const Icon(Icons.more_vert_rounded),
    );
  }
}
