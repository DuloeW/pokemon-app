import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/model/pokemon_model.dart';
import 'package:flutter_application_1/src/widgets/card_pokemon.dart';

class Pokemon extends StatelessWidget {
  Pokemon({Key? key}) : super(key: key);

  final List<PokemonModel> pokemonList = [
    PokemonModel("bullbasaur", "images/bullbasaur.png"),
    PokemonModel("charmander", "images/charmander.png"),
    PokemonModel("eevee", "images/eevee.png"),
    PokemonModel("pidgey", "images/pidgey.png"),
    PokemonModel("pikachu", "images/pikachu.png"),
    PokemonModel("pokeball", "images/pokeball.png"),
    PokemonModel("rattata", "images/rattata.png"),
    PokemonModel("snorlax", "images/snorlax.png"),
    PokemonModel("squirtle", "images/squirtle.png"),
    PokemonModel("zubat", "images/zubat.png"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("List Pokemon")),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsetsGeometry.all(15),
        children: pokemonList.map((pokemon) {
          return CardPokemon(image: pokemon.image, name: pokemon.name);
        }).toList(),
      ),
    );
  }
}
