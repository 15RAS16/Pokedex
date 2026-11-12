// Pokemon Data is Genrated By Chat GPT
class Pokemon {
final int id;
final String name;
final String type1;
final String? type2;
final String image;

Pokemon({
required this.id,
required this.name,
required this.type1,
this.type2,
required this.image,
});
}

final List<Pokemon> pokemonList = [

Pokemon(
id: 1,
name: 'Bulbasaur',
type1: 'Grass',
type2: 'Poison',
image: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/1.png',
),

Pokemon(
id: 2,
name: 'Ivysaur',
type1: 'Grass',
type2: 'Poison',
image: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/2.png',
),

Pokemon(
id: 3,
name: 'Venusaur',
type1: 'Grass',
type2: 'Poison',
image: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/3.png',
),

Pokemon(
id: 4,
name: 'Charmander',
type1: 'Fire',
image: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/4.png',
),

Pokemon(
id: 5,
name: 'Charmeleon',
type1: 'Fire',
image: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/5.png',
),

Pokemon(
id: 6,
name: 'Charizard',
type1: 'Fire',
type2: 'Flying',
image: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/6.png',
),

Pokemon(
id: 7,
name: 'Squirtle',
type1: 'Water',
image: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/7.png',
),

Pokemon(
id: 8,
name: 'Wartortle',
type1: 'Water',
image: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/8.png',
),

Pokemon(
id: 9,
name: 'Blastoise',
type1: 'Water',
image: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/9.png',
),

Pokemon(
id: 10,
name: 'Caterpie',
type1: 'Bug',
image: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/10.png',
),

Pokemon(
id: 11,
name: 'Metapod',
type1: 'Bug',
image: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/11.png',
),

Pokemon(
id: 12,
name: 'Butterfree',
type1: 'Bug',
type2: 'Flying',
image: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/12.png',
),

];