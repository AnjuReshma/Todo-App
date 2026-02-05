import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../model/todo_model.dart';


class TodoProvider extends ChangeNotifier {
final Box<Todo> _box = Hive.box<Todo>('todos');
bool isDark = false;


List<Todo> get todos => _box.values.toList();


void addTodo(Todo todo) {
_box.add(todo);
notifyListeners();
}


void toggleTodo(Todo todo) {
todo.isDone = !todo.isDone;
todo.save();
notifyListeners();
}


void editTodo(Todo todo, String title) {
todo.title = title;
todo.save();
notifyListeners();
}


void deleteTodo(Todo todo) {
todo.delete();
notifyListeners();
}


void toggleTheme() {
isDark = !isDark;
notifyListeners();
}
}