import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/random_user.dart';

class ApiRandomUser {
  final String url = "https://randomuser.me/api/?results=100";

  Future<List<RandomUser>> fetchUsers() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      final List users = data['results'];

      return users.map((json) => RandomUser.fromJson(json)).toList();
    } else {
      throw Exception("Error al cargar usuarios");
    }
  }
}