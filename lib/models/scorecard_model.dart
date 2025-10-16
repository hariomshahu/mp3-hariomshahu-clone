import 'package:flutter/foundation.dart';
import 'scorecard.dart';

class ScorecardModel extends ChangeNotifier {
  final ScoreCard scorecard = ScoreCard();
  
  // Helper method to sum a list of integers
  int _sumDice(List<int> diceValues) {
    return diceValues.fold(0, (sum, value) => sum + value);
  }
  
  // Calculate what score would be earned if current dice were placed in category
  int calculatePotentialScore(ScoreCategory category, List<int> diceValues) {
    if (diceValues.isEmpty) return 0;
    
    final uniqueVals = Set.from(diceValues);
    
    switch(category) {
      case ScoreCategory.ones:
        return diceValues.where((d) => d == 1).fold(0, (sum, die) => sum + die);
      
      case ScoreCategory.twos:
        return diceValues.where((d) => d == 2).fold(0, (sum, die) => sum + die);
      
      case ScoreCategory.threes:
        return diceValues.where((d) => d == 3).fold(0, (sum, die) => sum + die);
      
      case ScoreCategory.fours:
        return diceValues.where((d) => d == 4).fold(0, (sum, die) => sum + die);
      
      case ScoreCategory.fives:
        return diceValues.where((d) => d == 5).fold(0, (sum, die) => sum + die);
      
      case ScoreCategory.sixes:
        return diceValues.where((d) => d == 6).fold(0, (sum, die) => sum + die);
      
      case ScoreCategory.threeOfAKind:
        if (diceValues.any((d) => diceValues.where((d2) => d2 == d).length >= 3)) {
          return _sumDice(diceValues);
        }
        return 0;
        
      case ScoreCategory.fourOfAKind:
        if (diceValues.any((d) => diceValues.where((d2) => d2 == d).length >= 4)) {
          return _sumDice(diceValues);
        }
        return 0;
        
      case ScoreCategory.fullHouse:
        if (uniqueVals.length == 2 
          && uniqueVals.any((d) => diceValues.where((d2) => d2 == d).length == 3)) {
          return 25;
        }
        return 0;
      
      case ScoreCategory.smallStraight:
        if (uniqueVals.containsAll([1, 2, 3, 4]) 
            || uniqueVals.containsAll([2, 3, 4, 5]) 
            || uniqueVals.containsAll([3, 4, 5, 6])) {
          return 30;
        }
        return 0;
      
      case ScoreCategory.largeStraight:
        if (uniqueVals.containsAll([1, 2, 3, 4, 5]) 
            || uniqueVals.containsAll([2, 3, 4, 5, 6])) {
          return 40;
        }
        return 0;
      
      case ScoreCategory.yahtzee:
        if (diceValues.length == 5 && uniqueVals.length == 1) {
          return 50;
        }
        return 0;
      
      case ScoreCategory.chance:
        return _sumDice(diceValues);
    }
  }
  
  // Register the score for a specific category
  void registerScore(ScoreCategory category, List<int> diceValues) {
    // Register the score using the built-in method
    scorecard.registerScore(category, diceValues);
    notifyListeners();
  }
  
  // Get the score for a specific category
  int? getScore(ScoreCategory category) {
    return scorecard[category];
  }
  
  // Check if a category has been used
  bool isCategoryUsed(ScoreCategory category) {
    return scorecard[category] != null;
  }
  
  // Get the total score
  int get totalScore => scorecard.total;
  
  // Check if all categories have been used
  bool get isCompleted => scorecard.completed;
  
  // Clear all scores
  void clear() {
    scorecard.clear();
    notifyListeners();
  }
}