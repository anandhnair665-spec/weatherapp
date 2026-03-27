import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather/provider/toprovider.dart';
import 'package:weather/provider/weatherprovider.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _todoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load weather for initial empty city
    Future.microtask(() {
      if (_cityController.text.isNotEmpty) {
        Provider.of<Weatherprovider>(
          context,
          listen: false,
        ).getweather(_cityController.text);
      }
      Provider.of<Toprovider>(context, listen: false).loadTodos();
    });
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<Weatherprovider>(context);
    final todoProvider = Provider.of<Toprovider>(context);

    return Scaffold(
      backgroundColor: Colors.blue[800],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- CITY SEARCH ---
                TextField(
                  controller: _cityController,
                  decoration: InputDecoration(
                    hintText: "Search city",
                    suffixIcon: IconButton(
                      icon: Icon(Icons.search),
                      onPressed: () {
                        weatherProvider.getweather(_cityController.text.trim());
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),

                // --- WEATHER INFO ---
                if (weatherProvider.isloading)
                  const Center(child: CircularProgressIndicator()),
                if (weatherProvider.Error != null)
                  Center(
                    child: Text(
                      weatherProvider.Error!,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                if (weatherProvider.weather != null)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.blue[600],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          weatherProvider.weather!.city,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "${weatherProvider.weather!.temp}°C",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          weatherProvider.weather!.condition,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _infoCard(
                              "Humidity",
                              "${weatherProvider.weather!.humidity}%",
                            ),
                            _infoCard(
                              "Wind",
                              "${weatherProvider.weather!.windspeed} m/s",
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 30),

                // --- TODO INPUT ---
                TextField(
                  controller: _todoController,
                  decoration: InputDecoration(
                    hintText: "Add a new todo",
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        if (_todoController.text.isNotEmpty) {
                          todoProvider.addTodo(_todoController.text);
                          _todoController.clear();
                        }
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),

                // --- TODO LIST ---
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: todoProvider.todos.length,
                  itemBuilder: (context, index) {
                    final todo = todoProvider.todos[index];
                    return Card(
                      child: ListTile(
                        title: Text(
                          todo.title,
                          style: TextStyle(
                            decoration: todo.isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                        leading: Checkbox(
                          value: todo.isDone,
                          onChanged: (value) {
                            todoProvider.toggleTodo(todo);
                          },
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            todoProvider.deleteTodo(todo);
                          },
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white24,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
