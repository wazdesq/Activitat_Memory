import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:memory_game/game/game_logic.dart';
import 'package:memory_game/game/widgets/board.dart';
import 'package:memory_game/shared/utils.dart' as utils;
import 'package:memory_game/game/widgets/dialog.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:confetti/confetti.dart';

class Game extends StatefulWidget {
  Game({Key? key}) : super(key: key);

  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {
  final GameLogic _game = GameLogic();
  final AudioPlayer _audioPlayer = AudioPlayer();
  late ConfettiController _confettiController;

  int recordScore = 0;
  var levelForCardCount = 0;
  var tries = 0;
  var score = 0;
  var axisNumber = 4;
  late Timer timer;
  int startTime = 60;
  String level = '';
  var complete = 0;

  void _playPairSound() async {
    final player = AudioPlayer();
    await player.play(AssetSource('sound/pair_sound.mp3'), volume: 1.0);
  }

  void startTimer(BuildContext context) {
    if (startTime == 0) {}
    const oneSecond = Duration(seconds: 1);
    timer = Timer.periodic(oneSecond, (timer) {
      if (startTime == 0) {
        timer.cancel();
        _showDialog(context, 'Game Over', 'Tu puntuación fue de: $score');
      } else {
        setState(() {
          startTime--;
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();

    startTimer(context);
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    timer.cancel();
    _confettiController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // record
    _loadRecord();

    //temática y nivel
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic?>;
    final String? levelArg = args?['level'];
    final String? themeArg = args?['theme'];

    if (levelArg != null){
      level = levelArg;
      _game.level = levelArg;}
    if (themeArg != null)
      _game.theme = themeArg;

    _game.initGame(context);
  }

  //cargar record de punutación máxima
  Future<void> _loadRecord() async {
    final prefs = await SharedPreferences.getInstance();
    setState((){
      recordScore = prefs.getInt('recordScore') ?? 0;
    });
  }

  //guardar record
  Future<void> _saveRecord(int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('recordScore', score);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async {
        bool willLeave = false;
        timer.cancel();
        // show the confirm dialog
        await showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Seguro que quiere salir de la partida?'),
              actions: [
                ElevatedButton(
                    style:
                    ElevatedButton.styleFrom(backgroundColor: utils.redColor),
                    onPressed: () {
                      willLeave = true;
                      Navigator.of(context).pop();
                    },
                    child: const Text('Yes')),
                TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      startTimer(context);
                    },
                    child: const Text(
                      'No',
                      style: TextStyle(color: utils.blueColor),
                    ))
              ],
            ));
        return willLeave;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: utils.redColor,
        ),
        backgroundColor: utils.redColor,
        body: Stack(children: [Column(children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              board('Time', '$startTime'),
              board('Score', '$score'),
              board('Moves', '$tries')
            ],
          ),
          SizedBox(
            height: screenWidth,
            width: screenWidth,
            child: GridView.builder(
                itemCount: _game.cardsImg!.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _game.axiCount,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                padding: const EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  return GestureDetector(
                      onTap: () {
                        setState(() {
                          tries++;

                          _game.cardsImg![index] = _game.card_list[index];

                          _game.matchCheck.add({index: _game.card_list[index]});

                          if (_game.matchCheck.length == 2) {
                            if (_game.matchCheck[0].values.first ==
                                _game.matchCheck[1].values.first) {
                              score += 100;
                              complete += 1;
                              _playPairSound();

                              _game.matchCheck.clear();
                              if (complete * 2 == _game.cardCount) {
                                if (score > recordScore) {
                                  _saveRecord(score);
                                  _confettiController.play();
                                }
                                _showDialog(context, 'Ganaste',
                                    'Tu puntuación fue de: $score');
                                timer.cancel();
                              }
                            } else {
                              Future.delayed(const Duration(milliseconds: 500),
                                      () {
                                    setState(() {
                                      _game.cardsImg![_game.matchCheck[0].keys
                                          .first] = _game.hiddenCard;
                                      _game.cardsImg![_game.matchCheck[1].keys
                                          .first] = _game.hiddenCard;

                                      _game.matchCheck.clear();
                                    });
                                  });
                            }
                          }
                        });

                        // _game.matchCheck
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            color: utils.whiteColor,
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                                image: AssetImage(_game.cardsImg![index]),
                                fit: BoxFit.cover)),
                      ));
                }),
          ),
        ]),
      ConfettiWidget(
      confettiController: _confettiController,
      blastDirectionality: BlastDirectionality.explosive,
      shouldLoop: false,
      emissionFrequency: 0.05,
      numberOfParticles: 30,
      gravity: 0.3,
    ),
      ])),
    );
  }



  void _showDialog(BuildContext context, String title, String info) {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(title),
            content: Text(info),
            actions: <Widget>[
              TextButton(
                child: const Text('Ir a inicio'),
                onPressed: () {
                  // Navigator.of(context).pop();
                  Navigator.pushNamed(context, 'theme_select');
                },
              )
            ],
          );
        });
  }
}
