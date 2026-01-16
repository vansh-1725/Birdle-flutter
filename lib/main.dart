import 'package:birdle/game.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Align(
            alignment: Alignment.centerLeft,
            child: Text('Bridle'),
          ),
        ),
        body: Center(
          child: GamePage(),
        ),
      ),
      
    );
  }
}

class Tile extends StatelessWidget {
  const Tile(this.letter, this.hitType, {super.key});

  final String letter;
  final HitType hitType;

  @override
  Widget build(BuildContext context) {
    // 
    return AnimatedContainer(
      duration: Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        color: switch (hitType){
          HitType.hit => Colors.green,
          HitType.partial => Colors.yellow,
          HitType.miss => Colors.grey,
          _ => Colors.white,
        },
      ),
      child: Center(
        child: Text(
          letter.toUpperCase(),
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}

class GamePage extends StatefulWidget{
  GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();

}
class _GamePageState extends State<GamePage>{
  final Game _game = Game();

  @override
  Widget build(BuildContext context){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 5.0,
        children: [
          for (var guess in _game.guesses)
          Row(
            spacing: 5.0,
            children: [
             for (var letter in guess)
              Tile(letter.char, letter.type),
            ],
          ),
          GuessInput(onSubmitGuess: (String guess){
                setState(() {
                  if (_game.isLegalGuess(guess)) {
        _game.guess(guess);}
                });
           }
          ),
        ],
      ),
    );
  }
}

class GuessInput extends StatelessWidget{
  GuessInput({super.key, required this.onSubmitGuess});
  final void Function(String) onSubmitGuess;
  
  final TextEditingController _textEditingController = TextEditingController();
  
  final FocusNode _focusNode =FocusNode();
  
  void _onSubmit(){
       onSubmitGuess(_textEditingController.text.trim());
       _textEditingController.clear();
       _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context){
    return Row(
      children: [
        Expanded(
          child: Padding(padding: const EdgeInsets.all(8.0),
          child: TextField(
            maxLength: 5,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(35)),
              ),
            ),
             controller: _textEditingController,
             onSubmitted: (String input){
              _onSubmit();
             }
          ),
          ),
        ),
       IconButton(
          padding: EdgeInsets.zero,
          icon: Icon(Icons.arrow_circle_up),
          onPressed: _onSubmit,
        ),
      ],
    );
  }
}


