import 'package:flutter/material.dart';
import '../models/random_user.dart';
import '../services/api_random_user.dart';
import '../widgets/random_user_card.dart';

class RandomUserScreen extends StatefulWidget {
  @override
  _RandomUserScreenState createState() => _RandomUserScreenState();
}

class _RandomUserScreenState extends State<RandomUserScreen> {
  late Future<List<RandomUser>> users;

  @override
  void initState() {
    super.initState();
    users = ApiRandomUser().fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Random Users")),
      body: FutureBuilder<List<RandomUser>>(
        future: users,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error al cargar datos"));
          } else if (!snapshot.hasData) {
            return Center(child: Text("Sin datos"));
          }

          final list = snapshot.data!;

          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              return RandomUserCard(user: list[index]);
            },
          );
        },
      ),
    );
  }
}