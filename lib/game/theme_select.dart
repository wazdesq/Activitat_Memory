import 'package:flutter/material.dart';
import 'package:memory_game/shared/utils.dart' as utils;

class ThemeSelect extends StatelessWidget {
  const ThemeSelect({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: utils.blueColor,
      appBar: AppBar(
        title: const Text('Elige la temática'),
        backgroundColor: utils.blueColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              const Image(
                image: AssetImage('assets/images/Memories.png'),
              ),
              const SizedBox(height: 20),

              _themeButton(context, 'Videojuegos', 'videojuegos'),
              const SizedBox(height: 20),
              _themeButton(context, 'Animales', 'animales'),
              const SizedBox(height: 20),
              _themeButton(context, 'Frutas', 'frutas'),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _themeButton(BuildContext context, String text, String theme) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: utils.redColor,
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      onPressed: () {
        Navigator.pushNamed(
          context,
          'home',
          arguments: {'theme': theme},
        );
      },
      child: Text(
        text,
        style: const TextStyle(color: utils.whiteColor),
      ),
    ),
  );
}
