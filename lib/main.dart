// import 'package:flutter/material.dart';
// import 'views/yahtzee.dart';

// void main() {
//   runApp(const MaterialApp(
//     title: 'Yahtzee',
//     home: Scaffold(
//       body: Yahtzee()
//     ),
//   ));
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/game_model.dart';
import 'views/yahtzee.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => GameModel(),
      child: const MaterialApp(
        title: 'Yahtzee',
        home: Scaffold(
          body: Yahtzee(),
        ),
      ),
    ),
  );
}