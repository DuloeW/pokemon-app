import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/model/pokemon_model.dart';

class DetailPokemon extends StatelessWidget {
  final PokemonModel pokemonModel;

  const DetailPokemon({Key? key, required this.pokemonModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pokemonModel.name),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              pokemonModel.image,
              height: 200,
              width: 200,
            ),
            SizedBox(height: 20),
            Text(
              pokemonModel.name,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
