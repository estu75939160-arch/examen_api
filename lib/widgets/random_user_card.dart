import 'package:flutter/material.dart';
import '../models/random_user.dart';

class RandomUserCard extends StatelessWidget {
  final RandomUser user;

  const RandomUserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(user.image),
        ),
        title: Text("${user.firstName} ${user.lastName}"),
        subtitle: Text(user.email),
      ),
    );
  }
}