// funçãoi principal para começar o projeto
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  // precisamos começar com runApp - quem vai rodar a aplicação
  // aqui passamos a classe que acabamos de criar
  runApp(PokemonStarterApp());
}

class PokemonStarterApp extends StatelessWidget {
  const PokemonStarterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: PokemonStarterScreen(),
    );
  }
}

// primeiro componente
// vai ter estado - é statefull
class PokemonStarterScreen extends StatefulWidget {
  const PokemonStarterScreen({super.key});

  @override
  State<PokemonStarterScreen> createState() => _PokemonStarterScreenState();
}

final starters = [
  Pokemon(name: "Bulbassaur", image: "images/bulbassaur.png"),
  Pokemon(name: "Charmander", image: "images/charmander.png"),
  Pokemon(name: "Squirtle", image: "images/squirtle.png"),
];

Pokemon pokemonSelected = starters.first;

class _PokemonStarterScreenState extends State<PokemonStarterScreen> {
  // criando lista

  @override
  Widget build(BuildContext context) {
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: isPortrait 
          ? PokemonStarterScreenPortrait(
            pokemonSelected: pokemonSelected, 
            options: starters, 
            onSelected: (pokemon){
              setState(() {
                pokemonSelected = pokemon;
              });
            })
            : PokemonStarterScreenLandscape(
              pokemonSelected: pokemonSelected, 
              options: starters, 
              onSelected: (pokemon){
                setState(() {
                  pokemonSelected = pokemon;
                });
              })
        ))   
    );
    
    // return antigo >> Vamos alterar para inserir os widgets de responsividade
    // return Scaffold(
    //   // body - onde vamos começar a montar a tela do aplicativo
    //   // para organizar - elemntos em coluna
    //   body: Column(
    //     // alinhamento no eixo principal
    //     // mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //     // precisamos colocar os elementos na coluna
    //     children: [
    //       PokeHeader("Escolha seu Pokemon inicial "),
    //       //  vamos colocar o pokerHeader aqui dentro
    //       // informar quem é o pokemon
    //       PokemonCard(pokemon: pokemonSelected),
    //       // componente para renderizar a lista com os pokemons
    //       PokemonOptionList(
    //         options: starters, 
    //         pokemonSelected: pokemonSelected, 
    //         onSelected: (pokemon){
    //           setState(() {
    //             pokemonSelected = pokemon;
    //           });
    //         }
    //         )
    //     ],
    //   ),
    // );
  }
}

// vamos componentizar o app
class PokeHeader extends StatelessWidget {
  // construtor da classe para criar a instância
  // const PokeHeader({super.key}); -- mudamos para isso
  // o primeiro parâmetro que passarmos será o texto
  const PokeHeader(
    this.text, {
    super.key,
  }); // {super.key} - indica que usamos os parâmetros de forma numerada - dessa forma não precisa do parâmetro em cima > Passamos o texto direto
  // colocando um parâmetro nele - PokeHeader precisa de um parâmetro que vai ser o texto
  // precisamos passar o parâmetro por ser final - imutável
  final String text;

  @override
  Widget build(BuildContext context) {
    // colocamos o texto e centralizamos
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    );
  }
}

class Pokemon {
  final String name;
  final String image;

  Pokemon({required this.name, required this.image});
}

// criando um stl - mostrar o pokemon
// está vindo por posição
class PokemonCard extends StatelessWidget {
  const PokemonCard({super.key, required this.pokemon});

  final Pokemon pokemon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(pokemon.image, width: 250, height: 250),
        const SizedBox(height: 8,),
        Text(
          pokemon.name,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}


//componente para representar cada item da lista
class PokemonOption extends StatelessWidget {
  final bool selected;
  final Pokemon pokemon;
  final Function(Pokemon) onSelected;

  const PokemonOption({super.key, required this.selected, required this.pokemon, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onSelected(pokemon),
      child: Column(
        children: [
          Image.asset(
            selected 
            ?  "images/pokeball_selected.png"
            : "images/pokeball_unselected.png",
            width: 40,
            height: 40,
          ),
          const SizedBox(height: 4,),
          Text(pokemon.name, style: const TextStyle(fontSize: 18))
        ],
      ),
    );
  }
}

//vai receber a lista dos pokemons iniciais - usa o PokemonOption 
class PokemonOptionList extends StatelessWidget {
  final List<Pokemon> options;
  final Pokemon pokemonSelected;
  final Function(Pokemon) onSelected;


  const PokemonOptionList({super.key, required this.options, required this.pokemonSelected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: options.map((pokemon){
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: PokemonOption(
            selected: pokemon == pokemonSelected, 
            pokemon: pokemon, 
            onSelected: onSelected
            ),
        );
      }).toList(),

    );
  }
}



// **** RESPONSIVIDADE ****

// Portrait
class PokemonStarterScreenPortrait extends StatelessWidget {
  final Pokemon pokemonSelected;
  final List<Pokemon> options;
  final Function(Pokemon) onSelected;

  const PokemonStarterScreenPortrait({super.key, required this.pokemonSelected, required this.options, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // adicionando logo
        const PokeLogo(),
        const PokeHeader("Escolha seu Pokemon inicial"),
        PokemonCard(pokemon: pokemonSelected),
        PokemonOptionList(
          options: options, 
          pokemonSelected: pokemonSelected, 
          onSelected: onSelected)
      ],
    );
  }
}

// Landscape
class PokemonStarterScreenLandscape extends StatelessWidget {
  final Pokemon pokemonSelected;
  final List<Pokemon> options;
  final Function(Pokemon) onSelected;

  const PokemonStarterScreenLandscape({super.key, required this.pokemonSelected, required this.options, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // adicionando logo
        //faltou ajustar para ficar acima do Pokemon 
        const PokeLogo(),
        Expanded(child: Center(child: PokemonCard(pokemon: pokemonSelected))
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const PokeHeader("Escolha seu Pokemon inicial"),
              const SizedBox(height: 32),
              PokemonOptionList(
                options: options, 
                
                pokemonSelected: pokemonSelected, 
                onSelected: onSelected)
            ],
          ),
        )
      ],
    );
  }
}


// **** EXERCICIO ****
class PokeLogo extends StatelessWidget {
  const PokeLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // altura 
      height: 100,
      child: Image.asset("images/logo_pokemon.png", fit: BoxFit.contain) //manter a proporção da imagem
    );
  }
}