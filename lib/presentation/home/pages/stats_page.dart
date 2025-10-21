import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:auto_route/auto_route.dart';

import '../../../core/utils/app_strings.dart';
import '../../blocs/statititcs_bloc/bloc/stats_bloc.dart';
import '../../../core/utils/service_locator.dart' as di;

@RoutePage()
class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.getIt<StatsBloc>()..add(const StatsSubscriptionRequested()),
      child: const StatsView(),
    );
  }
}

@RoutePage()
class StatsView extends StatelessWidget {
  const StatsView({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<StatsBloc>().state;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.background,        title: Text(AppStrings.statsAppBarTitle),
      ),
      body: Column(
        children: [
          ListTile(
            key: const Key('completedTodos_stats'),
            leading: const Icon(Icons.check_rounded),
            title: Text(AppStrings.statsCompletedTodoCountLabel),
            trailing: Text(
              '${state.completedTodos}',
              style: textTheme.headlineSmall,
            ),
          ),
          ListTile(
            key: const Key('statsView_activeTodos_listTile'),
            leading: const Icon(Icons.radio_button_unchecked_rounded),
            title: Text(AppStrings.statsActiveTodoCountLabel),
            trailing: Text(
              '${state.activeTodos}',
              style: textTheme.headlineSmall,
            ),
          ),
        ],
      ),
    );
  }
}
