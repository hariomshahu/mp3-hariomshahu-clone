# MP Report

## Team

- Name: Your Name
- AID: A12345678

## Self-Evaluation Checklist

Tick the boxes (i.e., fill them with 'X's) that apply to your submission:

- [X] The app builds without error
- [X] I tested the app in at least one of the following platforms (check all
      that apply):
  - [X] iOS simulator / MacOS
  - [X] Android emulator
  - [X] Google Chrome
- [X] The dice rolling mechanism works correctly
- [X] The scorecard works correctly
- [X] Scores are correctly calculated for all categories
- [X] The game end condition is correctly implemented, and the final score is
      correctly displayed
- [X] The game state is reset when the user dismisses the final score
- [X] The implementation separates layout from data, involving the use of data
      model classes separate from custom widgets

## Summary and Reflection

## Implementation Decisions

For the implementation, I made several key architectural decisions:

1. **State Management**: Used Provider and ChangeNotifier for managing game state, creating a clear separation between game logic and UI components.

2. **Model Structure**: Created separate models for different concerns - GameModel for overall game flow, ScorecardModel for score calculation and tracking, while using the provided Dice and ScoreCard classes as foundational components.

3. **UI Modularity**: Implemented modular UI components that each handle specific aspects of the game - DiceView for die rendering and interaction, ScorecardView for category selection and score display.

4. **Visual Feedback**: Added visual cues like highlighting available categories, showing potential scores, and using distinct styling for held dice to improve user experience.

5. **Input Validation**: Implemented proper validation to ensure players can only take allowed actions (e.g., can't roll more than three times, can't select already-used categories).

One challenge was ensuring proper state propagation between the models. I addressed this by implementing a listener pattern where the GameModel subscribes to changes in the ScorecardModel.

## Personal Reflection

I enjoyed building this Yahtzee game as it provided a good balance of algorithmic challenges (like implementing scoring rules) and UI/UX considerations. The most challenging aspect was managing the game state transitions between turns while keeping the UI in sync with the underlying data.

The dice visualization part was particularly fun to implement, especially designing the dot patterns for each face. If I had known beforehand how interconnected the game flow and scoring system would be, I might have sketched out the relationship between components more thoroughly before starting the implementation.

Working with stateful widgets and state management patterns was valuable practice - seeing how a seemingly simple game requires careful state tracking across multiple components gave me a better appreciation for proper architecture in interactive applications.
