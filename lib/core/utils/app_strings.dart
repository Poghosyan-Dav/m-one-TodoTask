
class AppStrings {

 static String get todosOverviewAppBarTitle => 'Todos';

 static String get todosOverviewFilterTooltip => 'Filter';

 static String get todosOverviewFilterAll => 'All';

 static String get todosOverviewFilterActiveOnly => 'Active only';

 static String get todosOverviewFilterCompletedOnly => 'Completed only';

 static String get todosOverviewMarkAllCompleteButtonText => 'Mark all complete';

 static  String get todosOverviewClearCompletedButtonText => 'Clear completed';

 static String get todosOverviewEmptyText =>
      'No todos found with the selected filters.';

 static String todosOverviewTodoDeletedSnackbarText(String todoTitle) {
    return 'Todo \"$todoTitle\" deleted.';
  }

 static String get todosOverviewUndoDeletionButtonText => 'Undo';

 static String get todosOverviewErrorSnackbarText => 'An error occurred while loading todos.';

 static String get todosOverviewOptionsTooltip => 'Options';

 static String get todosOverviewOptionsMarkAllComplete => 'Mark all as completed';

 static String get todosOverviewOptionsMarkAllIncomplete => 'Mark all as incomplete';

 static String get todosOverviewOptionsClearCompleted => 'Clear completed';

 static String get todoDetailsAppBarTitle => 'Todo Details';

 static String get todoDetailsDeleteButtonTooltip => 'Delete';

 static String get todoDetailsEditButtonTooltip => 'Edit';

 static String get editTodoEditAppBarTitle => 'Edit Todo';

 static String get editTodoAddAppBarTitle => 'Add Todo';

 static String get editTodoTitleLabel => 'Title';

 static String get editTodoDescriptionLabel => 'Description';

 static String get editTodoSaveButtonTooltip => 'Save changes';

 static String get statsAppBarTitle => 'Stats';

 static String get statsCompletedTodoCountLabel => 'Completed todos';

 static String get statsActiveTodoCountLabel => 'Active todos';

  static String get noTodosText => 'No todos found';

  static String? get todoList => 'list';

  static String? get todoStatics => 'Statics';

  static String get todosOverviewMarkAllIncompleteButtonText => 'InCompleted Todos';
  static String get todosOverviewMarkAllCompleteText => 'InCompleted Todos';
}