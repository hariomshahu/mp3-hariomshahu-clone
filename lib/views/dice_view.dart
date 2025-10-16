import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_model.dart';

class DiceView extends StatelessWidget {
  const DiceView({super.key});

  @override
  Widget build(BuildContext context) {
    final gameModel = Provider.of<GameModel>(context);
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: WrapAlignment.center,
          children: List.generate(5, (index) {
            final dieValue = gameModel.dice[index];
            final isHeld = gameModel.dice.isHeld(index);
            
            return GestureDetector(
              onTap: () {
                // Only allow holding/unholding dice when a turn is active and the die has a value
                if (gameModel.turnActive && dieValue != null) {
                  gameModel.dice.toggleHold(index);
                  // Need to notify listeners since Dice class isn't a ChangeNotifier
                  gameModel.notifyListeners();
                }
              },
              child: DieWidget(
                value: dieValue,
                isHeld: isHeld,
                size: 80,
              ),
            );
          }),
        ),
      ),
    );
  }
}

class DieWidget extends StatelessWidget {
  final int? value;
  final bool isHeld;
  final double size;

  const DieWidget({
    super.key,
    required this.value,
    required this.isHeld,
    this.size = 60,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: isHeld ? Colors.amber[100] : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isHeld ? Colors.amber : Colors.grey,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: value != null ? _buildDieFace(value!) : Container(),
    );
  }

  Widget _buildDieFace(int value) {
    switch (value) {
      case 1:
        return _buildDieWithDots([4]);
      case 2:
        return _buildDieWithDots([0, 8]);
      case 3:
        return _buildDieWithDots([0, 4, 8]);
      case 4:
        return _buildDieWithDots([0, 2, 6, 8]);
      case 5:
        return _buildDieWithDots([0, 2, 4, 6, 8]);
      case 6:
        return _buildDieWithDots([0, 2, 3, 5, 6, 8]);
      default:
        return Container();
    }
  }

  Widget _buildDieWithDots(List<int> positions) {
    return GridView.builder(
      padding: EdgeInsets.all(size * 0.15),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1,
      ),
      itemCount: 9,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Center(
          child: positions.contains(index)
              ? Container(
                  width: size * 0.15,
                  height: size * 0.15,
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                )
              : Container(),
        );
      },
    );
  }
}