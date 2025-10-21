import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:m_one_todos_task/core/utils/theme/model.dart';


import '../core/route/app_route.dart';
import '../domain/repository/todo_repo.dart';
import 'package:provider/provider.dart';

import '../presentation/provider/theme_provider.dart';

class App extends StatelessWidget {
  const App({required this.createTodosRepository, super.key});

  final TodosRepository Function() createTodosRepository;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<TodosRepository>(
      create: (_) => createTodosRepository(),
      child: const AppView(themeType: ThemeType.light,),
    );
  }
}

class AppView extends StatelessWidget {
  final ThemeType themeType;

  const AppView({super.key, required this.themeType});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => ThemeProvider(themeType: themeType),
        child: Consumer<ThemeProvider>(
            builder: (context, ThemeProvider themeNotifier, child) {
           return   MaterialApp.router(
             theme: themeNotifier.themeType?.themeData,
                debugShowCheckedModeBanner: false,
             routerConfig:GetIt.I.get<AppRouter>().config(),
              );
            }
    ));
  }
}
