import 'package:flutter/material.dart';
import 'package:weather/model/todo.dart';
import 'package:weather/service/todo_service.dart';

class Toprovider extends ChangeNotifier {
  final TodoService _service = TodoService();
  List<Todo> todos = [];
  void loadTodos() {
    todos = _service.gettodos();
    notifyListeners();
  }

  void toggleTodo(Todo todo) {
    _service.toggletodo(todo);
    loadTodos();
  }

  void deleteTodo(Todo todo) {
    _service.deletetodo(todo);
    loadTodos();
  }

  void addTodo(String title) {
    _service.addtodo(title);
    loadTodos();
  }
}
