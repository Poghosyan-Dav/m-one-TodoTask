// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i5;
import 'package:flutter/cupertino.dart' as _i6;
import 'package:m_one_todos_task/domain/models/todo.dart' as _i7;
import 'package:m_one_todos_task/presentation/home/pages/edit_todo_page.dart'
    as _i1;
import 'package:m_one_todos_task/presentation/home/pages/home_page.dart' as _i2;
import 'package:m_one_todos_task/presentation/home/pages/stats_page.dart'
    as _i3;
import 'package:m_one_todos_task/presentation/home/pages/todo_page.dart' as _i4;

/// generated route for
/// [_i1.EditTodoPage]
class EditTodoRoute extends _i5.PageRouteInfo<EditTodoRouteArgs> {
  EditTodoRoute({
    _i6.Key? key,
    required _i7.Todo? initialTodo,
    List<_i5.PageRouteInfo>? children,
  }) : super(
         EditTodoRoute.name,
         args: EditTodoRouteArgs(key: key, initialTodo: initialTodo),
         initialChildren: children,
       );

  static const String name = 'EditTodoRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EditTodoRouteArgs>();
      return _i1.EditTodoPage(key: args.key, initialTodo: args.initialTodo);
    },
  );
}

class EditTodoRouteArgs {
  const EditTodoRouteArgs({this.key, required this.initialTodo});

  final _i6.Key? key;

  final _i7.Todo? initialTodo;

  @override
  String toString() {
    return 'EditTodoRouteArgs{key: $key, initialTodo: $initialTodo}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EditTodoRouteArgs) return false;
    return key == other.key && initialTodo == other.initialTodo;
  }

  @override
  int get hashCode => key.hashCode ^ initialTodo.hashCode;
}

/// generated route for
/// [_i1.EditTodoView]
class EditTodoView extends _i5.PageRouteInfo<void> {
  const EditTodoView({List<_i5.PageRouteInfo>? children})
    : super(EditTodoView.name, initialChildren: children);

  static const String name = 'EditTodoView';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i1.EditTodoView();
    },
  );
}

/// generated route for
/// [_i2.HomePage]
class HomeRoute extends _i5.PageRouteInfo<void> {
  const HomeRoute({List<_i5.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i2.HomePage();
    },
  );
}

/// generated route for
/// [_i3.StatsPage]
class StatsRoute extends _i5.PageRouteInfo<void> {
  const StatsRoute({List<_i5.PageRouteInfo>? children})
    : super(StatsRoute.name, initialChildren: children);

  static const String name = 'StatsRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i3.StatsPage();
    },
  );
}

/// generated route for
/// [_i3.StatsView]
class StatsView extends _i5.PageRouteInfo<void> {
  const StatsView({List<_i5.PageRouteInfo>? children})
    : super(StatsView.name, initialChildren: children);

  static const String name = 'StatsView';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i3.StatsView();
    },
  );
}

/// generated route for
/// [_i4.TodosOverviewPage]
class TodosOverviewRoute extends _i5.PageRouteInfo<void> {
  const TodosOverviewRoute({List<_i5.PageRouteInfo>? children})
    : super(TodosOverviewRoute.name, initialChildren: children);

  static const String name = 'TodosOverviewRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i4.TodosOverviewPage();
    },
  );
}

/// generated route for
/// [_i4.TodosOverviewView]
class TodosOverviewView extends _i5.PageRouteInfo<void> {
  const TodosOverviewView({List<_i5.PageRouteInfo>? children})
    : super(TodosOverviewView.name, initialChildren: children);

  static const String name = 'TodosOverviewView';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i4.TodosOverviewView();
    },
  );
}
