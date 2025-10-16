// import 'package:flutter/material.dart';

// class Yahtzee extends StatelessWidget {
//   const Yahtzee({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_model.dart';
import 'dice_view.dart';
import 'scorecard_view.dart';

class Yahtzee extends StatelessWidget {
  const Yahtzee({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameModel>(
      builder: (context, gameModel, _) {
        // Check if the game is over to show the alert dialog
        if (gameModel.isGameOver) {
          // Delay to make sure the UI is built before showing the dialog
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _showGameOverDialog(context, gameModel);
          });
        }

        return Container(
          constraints: const BoxConstraints(maxWidth: 1280, maxHeight: 720),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: const Text(
                  'Yahtzee',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              
              // Game status
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Score: ${gameModel.scorecardModel.totalScore}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Roll: ${gameModel.rollsUsed}/3',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Main content
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Dice section
                    Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          const Text(
                            'Dice',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          // Dice display
                          const Expanded(
                            child: DiceView(),
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Roll button
                          ElevatedButton(
                            onPressed: gameModel.canRoll ? gameModel.rollDice : null,
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                            ),
                            child: Text(
                              gameModel.turnActive 
                                ? 'Roll Dice (${gameModel.rollsRemaining} left)' 
                                : 'Start Round',
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(width: 24),
                    
                    // Scorecard section
                    const Expanded(
                      flex: 4,
                      child: ScorecardView(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showGameOverDialog(BuildContext context, GameModel gameModel) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Game Over'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Final Score: ${gameModel.scorecardModel.totalScore}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text('Thanks for playing! Would you like to play again?'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                gameModel.resetGame();
              },
              child: const Text('Play Again'),
            ),
          ],
        );
      },
    );
  }
}