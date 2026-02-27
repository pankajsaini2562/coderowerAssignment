import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/activity_model.dart';

class ApiService {
  Future<List<ActivityModel>> fetchActivities(int page) async {
    final response = await http.get(
      Uri.parse(
        "https://jsonplaceholder.typicode.com/posts?_limit=10&_page=$page",
      ),
      headers: {"Accept": "application/json", "User-Agent": "Mozilla/5.0"},
    );
    print("Status Code: ${response.statusCode}");
    print("Status Code: ${response.body}");
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => ActivityModel.fromJson(e)).toList();
    } else {
      throw Exception("Server error: ${response.statusCode}");
    }
  }
}
