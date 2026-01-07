import 'package:flutter/material.dart';
import 'package:memory_game/shared/utils.dart' as utils;

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //temática recibida:
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final String? theme = args?['theme']; //videojuegos, animales o frutas

    return Scaffold(
        backgroundColor: utils.blueColor,
        appBar: AppBar(
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: IconButton(
                  icon: const Icon(Icons.question_mark_rounded),
                  onPressed: () {
                    Navigator.pushNamed(context, 'info');
                  }),
            )
          ],
          // title: const Text('Memory Game'),
          backgroundColor: utils.blueColor,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            child: Center(
              child:
              Column(mainAxisAlignment: MainAxisAlignment.start, children: [
                const SizedBox(
                  height: 30,
                ),
                const Image(image: AssetImage('assets/images/Memories.png')),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, 'game',
                        arguments: {'level': 'easy',
                        'theme': theme});
                  },
                  child: const Text('Fácil',
                      style: TextStyle(
                          color: utils.whiteColor,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 20),
                TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, 'game',
                          arguments: {'level': 'medium',
                            'theme': theme});
                    },
                    child: const Text(
                      'Medio',
                      style: TextStyle(
                          color: utils.whiteColor,
                          fontSize: 22,
                          fontWeight: FontWeight.bold),
                    )),
                const SizedBox(height: 20),
                TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, 'game',
                          arguments: {'level': 'hard',
                            'theme': theme});
                    },
                    child: const Text('Difícil',
                        style: TextStyle(
                            color: utils.whiteColor,
                            fontSize: 22,
                            fontWeight: FontWeight.bold))),
                const SizedBox(height: 20),
              ]),
            ),
          ),
        ));
  }
}
