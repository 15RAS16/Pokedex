import 'package:flutter/material.dart';

import 'pokemon.dart';

class homeScreen extends StatefulWidget {
  const homeScreen({super.key});

  @override
  State<homeScreen> createState() => _homeScreenState();
}

class _homeScreenState extends State<homeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Center(
          child: Text(
            'Pokédex',
            style: TextStyle(
              color: Colors.black,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),

      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: 12,

        itemBuilder: (context, index) {
          final pokemon = pokemonList[index];

          return Container(
            margin: EdgeInsets.only(bottom: 14),
            padding: EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: typeColor(pokemon.type1).withOpacity(0.45),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: typeColor(pokemon.type1).withOpacity(0.7),
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Image.network(pokemon.image, height: 110, width: 110),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        '#${pokemon.id.toString().padLeft(3, '0')}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        pokemon.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        children: [
                          typeBadge(pokemon.type1),
                          if (pokemon.type2 != null) typeBadge(pokemon.type2!),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget typeBadge(String type) {
    return Container(
      padding: EdgeInsets.only(left: 13, top: 6 , bottom: 6,right: 13),
      decoration: BoxDecoration(
        color: typeColor(type),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        type,
        style: TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Color typeColor(String type) {
    switch (type) {
      case 'Normal':
        return const Color(0xFFA8A77A);

      case 'Fire':
        return const Color(0xFFEE8130);

      case 'Water':
        return const Color(0xFF6390F0);

      case 'Electric':
        return const Color(0xFFF7D02C);

      case 'Grass':
        return const Color(0xFF7AC74C);

      case 'Ice':
        return const Color(0xFF96D9D6);

      case 'Fighting':
        return const Color(0xFFC22E28);

      case 'Poison':
        return const Color(0xFFA33EA1);

      case 'Ground':
        return const Color(0xFFE2BF65);

      case 'Flying':
        return const Color(0xFFA98FF3);

      case 'Psychic':
        return const Color(0xFFF95587);

      case 'Bug':
        return const Color(0xFFA6B91A);

      case 'Rock':
        return const Color(0xFFB6A136);

      case 'Ghost':
        return const Color(0xFF735797);

      case 'Dragon':
        return const Color(0xFF6F35FC);

      case 'Dark':
        return const Color(0xFF705746);

      case 'Steel':
        return const Color(0xFFB7B7CE);

      case 'Fairy':
        return const Color(0xFFD685AD);

      default:
        return const Color(0xFF808080);
    }
  }
}
