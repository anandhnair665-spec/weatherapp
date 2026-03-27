import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather/provider/toprovider.dart';
import 'package:weather/provider/weatherprovider.dart';
import 'package:weather/ui/weather_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:weather/model/todo.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register your adapter
  Hive.registerAdapter(TodoAdapter());

  // Open the Hive box before using it in the provider
  await Hive.openBox<Todo>('todos');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Weatherprovider()),
        ChangeNotifierProvider(create: (_) => Toprovider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather & Todo App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const WeatherScreen(),
    );
  }
}
