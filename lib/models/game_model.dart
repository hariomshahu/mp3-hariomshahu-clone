import 'package:flutter/material.dart';
import 'dice.dart';
import 'scorecard.dart';
import 'scorecard_model.dart';

class GameModel extends ChangeNotifier {
  final Dice dice = Dice(5);
  final ScorecardModel scorecardModel = ScorecardModel();
  
  // Track the state of the current turn
  int _rollsUsed = 0;
  bool _turnActive = false;
  
  GameModel() {
    // Listen to changes in the scorecard model
    scorecardModel.addListener(notifyListeners);
  }
  
  @override
  void dispose() {
    scorecardModel.removeListener(notifyListeners);
    super.dispose();
  }
  
  // Getters
  int get rollsUsed => _rollsUsed;
  int get rollsRemaining => 3 - _rollsUsed;
  bool get canRoll => _rollsUsed < 3;
  bool get turnActive => _turnActive;
  bool get isGameOver => scorecardModel.isCompleted;
  
  // Roll the dice
  void rollDice() {
    if (!canRoll) return;
    
    dice.roll();
    _rollsUsed++;
    _turnActive = true;
    notifyListeners();
  }
  
  // Select a category and end the turn
  void selectCategory(ScoreCategory category) {
    if (!_turnActive || scorecardModel.isCategoryUsed(category)) return;
    
    // Register the score using the scorecard model
    scorecardModel.registerScore(category, dice.values);
    
    // Reset for next turn
    _endTurn();
    
    notifyListeners();
  }
  
  // End the current turn
  void _endTurn() {
    _rollsUsed = 0;
    _turnActive = false;
    dice.clear();
  }
  
  // Reset the game
  void resetGame() {
    scorecardModel.clear();
    dice.clear();
    _rollsUsed = 0;
    _turnActive = false;
    notifyListeners();
  }
  
  // Calculate potential score for a category
  int calculatePotentialScore(ScoreCategory category) {
    return scorecardModel.calculatePotentialScore(category, dice.values);
  }
}