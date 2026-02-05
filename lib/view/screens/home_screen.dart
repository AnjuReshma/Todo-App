import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/todo_model.dart';
import '../../viewmodel/todo_provider.dart';
import '../widgets/todo_tile.dart';


class HomeScreen extends StatelessWidget {
const HomeScreen({super.key});


@override
Widget build(BuildContext context) {
final provider = context.watch<TodoProvider>();


return Scaffold(
appBar: AppBar(
elevation: 0,
flexibleSpace: Container(
decoration: BoxDecoration(
gradient: LinearGradient(
colors: [Colors.deepPurple, Colors.purpleAccent],
begin: Alignment.topLeft,
end: Alignment.bottomRight,
),
),
),
title: const Text('Todo App', style: TextStyle(fontWeight: FontWeight.bold)),
actions: [
IconButton(
icon: Icon(provider.isDark ? Icons.light_mode : Icons.dark_mode),
onPressed: provider.toggleTheme,
)
],
),
floatingActionButton: FloatingActionButton.extended(
onPressed: () => _showAddDialog(context),
icon: const Icon(Icons.add),
label: const Text('Add Task'),
elevation: 8,
),
body: provider.todos.isEmpty
? Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Icon(Icons.task_alt, size: 80, color: Colors.grey[400]),
const SizedBox(height: 16),
Text('No tasks yet!', style: TextStyle(fontSize: 20, color: Colors.grey[600])),
const SizedBox(height: 8),
Text('Tap + to add your first task', style: TextStyle(color: Colors.grey[500])),
],
),
)
: ListView.builder(
padding: const EdgeInsets.all(8),
itemCount: provider.todos.length,
itemBuilder: (context, index) {
final todo = provider.todos[index];
return TodoTile(todo: todo);
},
),
);
}
void _showAddDialog(BuildContext context) {
final controller = TextEditingController();
String category = 'General';
Color color = Colors.blue;


showDialog(
context: context,
builder: (_) => AlertDialog(
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
title: const Text('Add New Task', style: TextStyle(fontWeight: FontWeight.bold)),
content: TextField(
controller: controller,
autofocus: true,
decoration: InputDecoration(
hintText: 'Enter task...',
border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
prefixIcon: const Icon(Icons.task),
),
),
actions: [
TextButton(
onPressed: () => Navigator.pop(context),
child: const Text('Cancel'),
),
ElevatedButton(
onPressed: () {
if (controller.text.isNotEmpty) {
context.read<TodoProvider>().addTodo(
Todo(
title: controller.text,
category: category,
color: color.toARGB32(),
),
);
Navigator.pop(context);
}
},
style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
child: const Text('Add'),
)
],
),
);
}
}