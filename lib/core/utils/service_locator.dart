import 'package:get_it/get_it.dart';
import 'package:m_one_todos_task/data/repository/todos_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/local_storage/local_storage_todos_api.dart';
import '../../domain/models/todo.dart';
import '../../domain/repository/todo_repo.dart';
import '../../presentation/blocs/edit_todo_bloc/bloc/edit_todo_bloc.dart';
import '../../presentation/blocs/overview_bloc/todos_overview_bloc.dart';
import '../../presentation/blocs/statititcs_bloc/bloc/stats_bloc.dart';
import '../route/app_route.dart';

final getIt = GetIt.instance;

Future<void> setup() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  getIt.registerFactory<Todo>(() => Todo());


  getIt.registerSingleton<TodosApi>(
    LocalStorageTodosApi(plugin: getIt<SharedPreferences>()),
  );

  getIt.registerFactory<TodosRepository>(
        () => TodosRepository(todosApi: getIt<TodosApi>()),
  );

  getIt.registerSingleton<AppRouter>(AppRouter());

  getIt.registerFactoryParam<EditTodoBloc, Todo?, void>(
        (initialTodo, _) => EditTodoBloc(
      todosRepository: getIt<TodosRepository>(),
      initialTodo: initialTodo,
    ),
  );
  getIt.registerSingleton<StatsBloc>(
      StatsBloc(todosRepository: getIt.get<TodosRepository>()));
  getIt.registerSingleton<TodosOverviewBloc>(
      TodosOverviewBloc(todosRepository: getIt.get<TodosRepository>()));
}
