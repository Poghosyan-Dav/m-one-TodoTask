
import '../../data/repository/todos_api.dart';
import '../models/todo.dart';


class TodosRepository {

  const TodosRepository({
    required TodosApi todosApi,
  }) : _todosApi = todosApi;

  final TodosApi _todosApi;

  Stream<List<Todo>> getTodos() => _todosApi.getTodos();


  Future<void> saveTodo(Todo todo) => _todosApi.saveTodo(todo);

  Future<void> deleteTodo(String id) => _todosApi.deleteTodo(id);


  Future<int> clearCompleted() => _todosApi.clearCompleted();


  Future<int> completeAll({required bool isCompleted}) =>
      _todosApi.completeAll(isCompleted: isCompleted);

  void dispose() => _todosApi.close();
}
