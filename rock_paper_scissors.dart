import 'dart:io';
import 'dart:math';

void main() {
  print('===Rock Paper Scissors===');
  print('r=Rock, p=Paper, s=Scissors');
  print('q= Quit Game');

  Random random = Random();

  while (true) {
    stdout.write('\nChoose (r/ p / s / q): ');
    String? userInput = stdin.readLineSync();

    if (userInput == null) {
      print("No input try again");
      continue;
    }

    String userChoice = userInput.trim().toLowerCase();

    //Quit
    if (userChoice == 'q') {
      print('Game over! Thanks for playing');
      break;
    }

    //valid input cheking

    if (userChoice != 'r' && userChoice != 'p' && userChoice != 's') {
      print('Invalid Input, please enter a valid value');
      continue;
    }

    //Computer choice
    List<String> options = ['r', 'p', 's'];
    String computerChoice = options[random.nextInt(3)];

    //show user choice

    if (userChoice == 'r') {
      print('\nYour choice is: Rock');
    } else if (userChoice == 'p') {
      print('\nYour choice is : Paper');
    } else {
      print('\nYour Choice is: Scissors');
    }

    //show computer choice

    if (computerChoice == 'r') {
      print('\nComputer choose : Rock');
    } else if (computerChoice == 'p') {
      print('\nYour choose : Paper');
    } else {
      print('\nYour Choose : Scissors');
    }

    //Result logic
    if (userChoice == computerChoice) {
      print('Its a tie, play again....');
    } else if ((userChoice == 'r' && computerChoice == 's') ||
        (userChoice == 'p' && computerChoice == 'r') ||
        (userChoice == 's' && computerChoice == 'p')) {
      print('You won .... lets celebrate:)');
    } else {
      print('Computer won .... try again');
    }
  }
}
