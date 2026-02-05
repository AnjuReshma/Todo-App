import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/todo_model.dart';
import '../../viewmodel/todo_provider.dart';


class TodoTile extends StatelessWidget {
final Todo todo;
const TodoTile({super.key, required this.todo});


@override
Widget build(BuildContext context) {
final provider = context.read<TodoProvider>();


return Card(
elevation: 3,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
child: Container(
decoration: BoxDecoration(
borderRadius: BorderRadius.circular(16),
gradient: LinearGradient(
colors: [Color(todo.color).withAlpha((0.1*255).round()), Color(todo.color).withAlpha((0.05*255).round())],
begin: Alignment.topLeft,
end: Alignment.bottomRight,
),
),
child: ListTile(
contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
leading: Checkbox(
value: todo.isDone,
onChanged: (_) => provider.toggleTodo(todo),
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
),
title: Text(
todo.title,
style: TextStyle(
fontWeight: FontWeight.w600,
fontSize: 16,
decoration: todo.isDone ? TextDecoration.lineThrough : null,
color: todo.isDone ? Colors.grey : null,
),
),
subtitle: Padding(
padding: const EdgeInsets.only(top: 4),
child: Row(
children: [
Icon(Icons.label, size: 14, color: Color(todo.color)),
const SizedBox(width: 4),
Text(todo.category, style: TextStyle(color: Color(todo.color), fontWeight: FontWeight.w500)),
],
),
),
trailing: Row(
mainAxisSize: MainAxisSize.min,
children: [
IconButton(
icon: const Icon(Icons.edit_outlined, size: 20),
onPressed: () => _showEditDialog(context, provider),
color: Colors.blue,
),
IconButton(
icon: const Icon(Icons.delete_outline, size: 20),
onPressed: () => provider.deleteTodo(todo),
color: Colors.red,
),
],
),
),
),
);
}
void _showEditDialog(BuildContext context, TodoProvider provider) {
final controller = TextEditingController(text: todo.title);


showDialog(
context: context,
builder: (_) => AlertDialog(
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
title: const Text('Edit Task', style: TextStyle(fontWeight: FontWeight.bold)),
content: TextField(
controller: controller,
autofocus: true,
decoration: InputDecoration(
border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
prefixIcon: const Icon(Icons.edit),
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
provider.editTodo(todo, controller.text);
Navigator.pop(context);
}
},
style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
child: const Text('Save'),
)
],
),
);
}
}