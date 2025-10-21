import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:m_one_todos_task/core/route/app_route.gr.dart';
import 'package:m_one_todos_task/core/utils/mixin/theme_mixin.dart';
import 'package:m_one_todos_task/core/utils/service_locator.dart';

import '../../../core/utils/app_strings.dart';
import '../../../core/utils/theme/model.dart';
import '../../../core/utils/theme/theme.dart';
import '../../../domain/models/todo.dart';
import 'package:animated_theme_switcher/animated_theme_switcher.dart';

import '../../provider/theme_provider.dart';
import '../../widgets/custom_switch_widget.dart';
import '../../widgets/theme_buttron.dart';



@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: [
        TodosOverviewRoute(),
        StatsRoute(),
      ],
      transitionBuilder: (context,child,animation) => FadeTransition(
        opacity: animation,
        child: child,
      ),
      builder:(context, child){
        final tabsRouter = AutoTabsRouter.of(context);
        return  Scaffold(
          body: child,
          floatingActionButton: FloatingActionButton(
            key: const Key('addTodo'),
            onPressed: (){
              context.pushRoute(EditTodoRoute(initialTodo :null));
              },
            child: const Icon(Icons.add),
          ),
          bottomNavigationBar: BottomNavigationBar(

            backgroundColor: Theme.of(context).colorScheme.background,
            currentIndex: tabsRouter.activeIndex,
            onTap: (value) {
              tabsRouter.setActiveIndex(value);
            },
              items: [
                BottomNavigationBarItem(
                  backgroundColor: Theme.of(context).colorScheme.background,
                  label: AppStrings.todoList,
                  icon: Image.asset('assets/icons/icons-clipboard-list.png'),
                ),
                BottomNavigationBarItem(
                    backgroundColor: Theme.of(context).colorScheme.background,
                    label: AppStrings.todoStatics,
                    icon:Image.asset('assets/icons/icons-statistic.png')),
              ],


          ),
        );
      },
    );
  }
}


