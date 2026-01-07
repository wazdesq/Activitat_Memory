import 'dart:async';

import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:memory_game/game/game_cards.dart';
import 'package:memory_game/game/game.dart';
import 'dart:math';

  class GameLogic {
  late String hiddenCard; //Según temática

  late String level;
  late String theme;
  late List<String> card_list = [];
  List<String>? cardsImg;

  var axiCount = 0;
  var cardCount = 0;
  List<Map<int, String>> matchCheck = [];

  void initGame(BuildContext context) {
    if (level.isEmpty || theme.isEmpty)
      {
        throw Exception('GameLogic: Nivel y temática no asignados');
      }

    switch(theme) {
      case 'videojuegos':
        hiddenCard = 'assets/images/box.png';
        break;
      case 'animales':
        hiddenCard = 'assets/images2/box.jpg';
        break;
      case 'frutas':
        hiddenCard = 'assets/images3/box.jpg';
    }

    switch(level) {
      case 'medium':
        cardCount = 24;
        axiCount = 6;
        card_list = List<String>.from(gameCards[theme]!['medium']!);
        break;
      case 'hard':
        cardCount = 30;
        axiCount = 6;
        card_list = List<String>.from(gameCards[theme]!['hard']!);
        break;
      case 'easy':
        cardCount = 16;
        axiCount = 4;
        card_list = List<String>.from(gameCards[theme]!['easy']!);
        break;

    }
    card_list.shuffle();
    cardsImg = List<String>.generate(cardCount, (index) {
      return hiddenCard;
    });
  }
}
