import 'package:flutter/material.dart';

class CategoryCircularWidget extends StatelessWidget {
  final int i;
  const CategoryCircularWidget({super.key, required this.i});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: CircleAvatar(
        radius: 32,
        backgroundColor: Colors.black,
        child: CircleAvatar(
          radius: 30,
          backgroundImage: AssetImage("assets/categories/category$i.jpg"),
        ),
      ),
    );
  }
}
