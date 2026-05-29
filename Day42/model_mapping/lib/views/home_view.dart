import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/api_service.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  final ApiService apiService = ApiService();

  late Future<List<TaskModel>> tasks;

  @override
  void initState() {
    super.initState();
    tasks = apiService.fetchTasks();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Task Models"),
        centerTitle: true,
      ),

      body: FutureBuilder<List<TaskModel>>(

        future: tasks,

        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          final taskList = snapshot.data!;

          return ListView.builder(

            itemCount: taskList.length,

            itemBuilder: (context, index) {

              final task = taskList[index];

              return Card(
                margin: const EdgeInsets.all(10),

                child: ListTile(

                  leading: CircleAvatar(
                    child: Text(task.id.toString()),
                  ),

                  title: Text(task.title),

                  trailing: Icon(
                    task.completed
                        ? Icons.check_circle
                        : Icons.cancel,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}