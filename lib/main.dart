import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'model/todo_model.dart';
import 'viewmodel/todo_provider.dart';
import 'view/screens/home_screen.dart';


void main() async {
WidgetsFlutterBinding.ensureInitialized();
await Hive.initFlutter();
Hive.registerAdapter(TodoAdapter());
await Hive.openBox<Todo>('todos');


runApp(const MyApp());
}


class MyApp extends StatelessWidget {
const MyApp({super.key});


@override
Widget build(BuildContext context) {
return ChangeNotifierProvider(
create: (_) => TodoProvider(),
child: Consumer<TodoProvider>(
builder: (context, provider, _) {
return MaterialApp(
debugShowCheckedModeBanner: false,
themeMode: provider.isDark ? ThemeMode.dark : ThemeMode.light,
theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
darkTheme: ThemeData.dark(useMaterial3: true),
home: const HomeScreen(),
);
},
),
);
}
}