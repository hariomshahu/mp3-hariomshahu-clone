import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_model.dart';
import '../models/scorecard.dart';

class ScorecardView extends StatelessWidget {
  const ScorecardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameModel>(
      builder: (context, gameModel, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Scorecard',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Card(
                elevation: 2,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildSectionHeader("Upper Section"),
                      _buildCategoryGroup(
                        context,
                        gameModel,
                        [
                          ScoreCategory.ones,
                          ScoreCategory.twos,
                          ScoreCategory.threes,
                          ScoreCategory.fours,
                          ScoreCategory.fives,
                          ScoreCategory.sixes,
                        ],
                      ),
                      const Divider(height: 32),
                      _buildSectionHeader("Lower Section"),
                      _buildCategoryGroup(
                        context,
                        gameModel,
                        [
                          ScoreCategory.threeOfAKind,
                          ScoreCategory.fourOfAKind,
                          ScoreCategory.fullHouse,
                          ScoreCategory.smallStraight,
                          ScoreCategory.largeStraight,
                          ScoreCategory.yahtzee,
                          ScoreCategory.chance,
                        ],
                      ),
                      const Divider(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'TOTAL SCORE',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            '${gameModel.scorecardModel.totalScore}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildCategoryGroup(
    BuildContext context,
    GameModel gameModel,
    List<ScoreCategory> categories,
  ) {
    return Column(
      children: categories.map((category) {
        return _buildScoreRow(context, gameModel, category);
      }).toList(),
    );
  }

  Widget _buildScoreRow(
    BuildContext context,
    GameModel gameModel,
    ScoreCategory category,
  ) {
    final isUsed = gameModel.scorecardModel.isCategoryUsed(category);
    final isSelectable = gameModel.turnActive && 
                         !isUsed && 
                         gameModel.rollsUsed > 0; // Must roll at least once
    
    // Calculate potential score for this category
    final potentialScore = isSelectable 
        ? gameModel.calculatePotentialScore(category) 
        : null;

    return InkWell(
      onTap: isSelectable 
          ? () => gameModel.selectCategory(category) 
          : null,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelectable ? Colors.blue.withOpacity(0.1) : null,
          border: isSelectable 
              ? Border.all(color: Colors.blue, width: 1) 
              : null,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 5,
              child: Text(
                category.name,
                style: TextStyle(
                  fontWeight: isUsed ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            if (isSelectable && potentialScore != null)
              Expanded(
                flex: 3,
                child: Text(
                  '(${potentialScore})',
                  style: TextStyle(
                    color: Colors.blue[700],
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
            Expanded(
              flex: 2,
              child: Text(
                isUsed ? '${gameModel.scorecardModel.getScore(category)}' : '-',
                style: TextStyle(
                  fontWeight: isUsed ? FontWeight.bold : FontWeight.normal,
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ],
        ),
      ),
    );
  }
}