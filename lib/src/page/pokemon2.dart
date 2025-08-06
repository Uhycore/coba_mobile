import 'package:flutter/material.dart';
import 'package:coba/src/data/pokemon_model.dart';

class Pokemon2 extends StatelessWidget {
  Pokemon2({super.key});

  final List<PokemonModel> listPokemon = [
    PokemonModel('Pikachu', 'img/aril.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokemon App'),
      ),
      // body: Container(
      //   child: Image.asset(
      //     'img/aril.jpg',
      //   ),
      // ),
      body: ListView.builder(
        itemCount: listPokemon.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Image.asset(
              listPokemon[index].img, // ambil gambar dari model
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(
              listPokemon[index].name, // ambil nama dari model
              style: const TextStyle(fontSize: 18),
            ),
          );
        },
      ),
    );
  }
}
