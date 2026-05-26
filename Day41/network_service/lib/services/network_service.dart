import 'dart:convert';
import 'package:http/http.dart' as http;

class NetworkService {

  Future<void> fetchTasks() async {

    final url = Uri.parse(
      'https://jsonplaceholder.typicode.com/todos?_limit=10',
    );

    try {

      final response = await http.get(url);

      print(
        "Status Code: ${response.statusCode}",
      );

      final data = jsonDecode(response.body);

      // Proper JSON Format
      const JsonEncoder encoder =
          JsonEncoder.withIndent('  ');

      print(
        encoder.convert(data),
      );

    } catch (e) {

      print("Error: $e");
    }
  }
}