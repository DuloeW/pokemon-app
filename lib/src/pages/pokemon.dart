import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/model/pokemon_model.dart';
import 'package:flutter_application_1/src/pages/detail_pokemon.dart';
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
      body: GridView.builder(
        padding: EdgeInsets.all(15),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemCount: pokemonList.length,
        itemBuilder: (context, index) {
          final pokemon = pokemonList[index];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return DetailPokemon(pokemonModel: pokemon);
                  },
                ),
              );
            },
            child: CardPokemon(
              image: pokemon.image, 
              name: pokemon.name
            ),
          );
        },
      ),
    );
  }
}
