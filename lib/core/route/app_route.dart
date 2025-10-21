import 'package:auto_route/auto_route.dart';
import 'package:m_one_todos_task/core/route/app_route.gr.dart';

// ignore_for_file: constant_identifier_names

@AutoRouterConfig()
class AppRouter extends RootStackRouter {

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: HomeRoute.page,
      initial: true,
      children: [
        AutoRoute(
            page: TodosOverviewRoute.page,
        ),
        AutoRoute(page: StatsRoute.page),

      ],
    ),
    AutoRoute(page: EditTodoRoute.page),
     ];
}