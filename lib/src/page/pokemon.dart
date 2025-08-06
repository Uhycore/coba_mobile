import 'package:flutter/material.dart';

class Pokemon extends StatelessWidget {
  Pokemon({super.key});

  final List<String> listPokemon = [
    'Pikachu',
    'Bulbasaur',
    'Charmander',
    'Squirtle',
    'Jigglypuff',
    'Meowth',
    'Eevee',
    'Snorlax',
    'Mewtwo',
    'Gengar'
  ];

  @override
  Widget build(BuildContext context) {
    // print("contorh print pokemon ${listPokemon[4]}");
    listPokemon.forEach((element) {
      if (element == 'Jigglypuff') {
        print("Found Jigglypuff!");
      } else {
        print("Not Jigglypuff: $element");
      }
    });

    print("contorh print pokemon");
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
            return Container(
              padding: EdgeInsets.all(20),
              child: Text(
                listPokemon[index],
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
            );
          }),
    );
  }
}
