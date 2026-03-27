import 'package:hive/hive.dart';
import 'package:weather/model/todo.dart';

class TodoService {
  final Box<Todo> _box = Hive.box<Todo>('todos');
  List<Todo> gettodos() => _box.values.toList();
  void addtodo(String title) {
    _box.add(Todo(title: title));
  }

  void toggletodo(Todo todo) {
    todo.isDone = !todo.isDone;
    todo.save();
  }

  void deletetodo(Todo todo) {
    todo.delete();
  }
}
