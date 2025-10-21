import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/route/app_route.gr.dart';
import '../../../core/utils/app_strings.dart';
import '../../../core/utils/mixin/theme_mixin.dart';
import '../../../core/utils/service_locator.dart' as di;
import '../../../core/utils/theme/model.dart';
import '../../blocs/overview_bloc/todos_overview_bloc.dart';
import '../../widgets/custom_switch_widget.dart';
import '../../widgets/todo_list_tile.dart';
import '../../widgets/todos_overview_filter_button.dart';
import '../../widgets/todos_overview_options_button.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class TodosOverviewPage extends StatelessWidget {
  const TodosOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.getIt<TodosOverviewBloc>()
        ..add(const TodosOverviewSubscriptionRequested()),
      child: const TodosOverviewView(),
    );
  }
}
@RoutePage()
class TodosOverviewView extends StatefulWidget {
  const TodosOverviewView({super.key});

  @override
  State<TodosOverviewView> createState() => _TodosOverviewViewState();
}

class _TodosOverviewViewState extends State<TodosOverviewView> with ThemeMixin {
  late final ValueNotifier<bool> _darkModeNotifier = ValueNotifier(isDarkMode);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:Row(
          children: [
            Text('Theme for test',style: TextStyle(fontSize: 12),),
            ValueListenableBuilder(
              valueListenable: _darkModeNotifier,
              builder: (context, value, child) => CustomSwitchWidget(
                value: _darkModeNotifier.value,
                onChanged: (v) => _onThemeSwitch(v),
              ),
            ),
          ],
        ) ,
        backgroundColor: Theme.of(context).colorScheme.background,
        actions: [

          const TodosOverviewFilterButton(),
          const TodosOverviewOptionsButton(),

        ],
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<TodosOverviewBloc, TodosOverviewState>(
            listenWhen: (previous, current) =>
            previous.status != current.status,
            listener: (context, state) {
              if (state.status == TodosOverviewStatus.failure) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(AppStrings.todosOverviewErrorSnackbarText),
                    ),
                  );
              }
            },
          ),
          BlocListener<TodosOverviewBloc, TodosOverviewState>(
            listenWhen: (previous, current) =>
            previous.lastDeletedTodo != current.lastDeletedTodo &&
                current.lastDeletedTodo != null,
            listener: (context, state) {
              final deletedTodo = state.lastDeletedTodo!;
              final messenger = ScaffoldMessenger.of(context);
              messenger
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      AppStrings.todosOverviewTodoDeletedSnackbarText(
                        deletedTodo.title ?? '',
                      ),
                    ),
                    action: SnackBarAction(
                      label: AppStrings.todosOverviewUndoDeletionButtonText,
                      onPressed: () {
                        messenger.hideCurrentSnackBar();
                        context.read<TodosOverviewBloc>().add(
                          const TodosOverviewUndoDeletionRequested(),
                        );
                      },
                    ),
                  ),
                );
            },
          ),
        ],
        child: BlocBuilder<TodosOverviewBloc, TodosOverviewState>(
          builder: (context, state) {
            if (state.todos.isEmpty) {
              if (state.status == TodosOverviewStatus.loading) {
                return const Center(child: CupertinoActivityIndicator());
              } else if (state.status != TodosOverviewStatus.success) {
                return const SizedBox();
              } else {
                return Center(
                  child: Text(
                    AppStrings.noTodosText,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                );
              }
            }

            return CupertinoScrollbar(
              child: ListView.builder(
                itemCount: state.filteredTodos.length,
                itemBuilder: (_, index) {
                  final todo = state.filteredTodos.elementAt(index);
                  return TodoListTile(
                    todo: todo,
                    onToggleCompleted: (isCompleted) {
                      context.read<TodosOverviewBloc>().add(
                        TodosOverviewTodoCompletionToggled(
                          todo: todo,
                          isCompleted: isCompleted,
                        ),
                      );
                    },
                    onDismissed: (_) {
                      context.read<TodosOverviewBloc>().add(
                        TodosOverviewTodoDeleted(todo),
                      );
                    },
                    onTap: () {
                      context.pushRoute(EditTodoRoute(initialTodo: todo));
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
  void _onThemeSwitch(bool value) {
    _darkModeNotifier.value = value;
    themeProvider.themeType = value ? ThemeType.dark : ThemeType.light;

  }
}
