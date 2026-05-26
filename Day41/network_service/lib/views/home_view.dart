import 'package:flutter/material.dart';
import '../services/network_service.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() =>
      _HomeViewState();
}

class _HomeViewState
    extends State<HomeView> {

  final NetworkService service =
      NetworkService();

  String message =
      "Press button to fetch tasks";

  bool loading = false;

  Future<void> fetchData() async {

    setState(() {
      loading = true;
      message = "Fetching data...";
    });

    await service.fetchTasks();

    setState(() {
      loading = false;

      message =
          "Tasks fetched successfully!\nCheck console output.";
    });
  }

  @override
  Widget build(BuildContext context) {

   return Scaffold(

  backgroundColor:
      const Color(0xffeef2ff),


      body: Center(

        child: Padding(

          padding: const EdgeInsets.all(25),

          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              Container(
                padding:
                    const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(25),
                ),

                child: const Icon(
                  Icons.cloud_download,
                  size: 90,
                  color: Colors.indigo,
                ),
              ),

              const SizedBox(height: 30),

              Text(
                message,

                textAlign: TextAlign.center,

                style: const TextStyle(
                  fontSize: 22,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),

              const SizedBox(height: 40),

              loading
                  ? const CircularProgressIndicator()
                  : ElevatedButton.icon(

                      onPressed: fetchData,

                      icon: const Icon(
                        Icons.download,
                      ),

                      label: const Text(
                        "Fetch Tasks",
                      ),

                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.indigo,

                        foregroundColor:
                            Colors.white,

                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 18,
                        ),

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            15,
                          ),
                        ),
                      ),
                    ),

              const SizedBox(height: 30),

              const Text(
                "Uses HTTP GET request\nwith Placeholder API",

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}