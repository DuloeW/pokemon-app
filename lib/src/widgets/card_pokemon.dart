import 'package:flutter/material.dart';

class CardPokemon extends StatelessWidget {
  const CardPokemon({Key? key, required this.image, required this.name})
    : super(key: key);

  final String image;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Card(
      key: key,
      elevation: 5,
      child: Container(
        height: 220,
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Image.asset(image),
            // SizedBox(height: 10),
            Text(name, style: TextStyle(fontSize: 25)),
          ]
        ),
      ),
    );
  }
}
