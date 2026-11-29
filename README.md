# The Tyrant's Temple

Welcome to the Tyrant's Temple. You have been commissioned by a local at the nearby town to enter the temple and retrieve parts of the Tyrant's skeleton. There is only one problem, though. As soon as you enter, the entrance caves in, trapping you. 

Created by Jade Torres, Elise Greene, Harshith Chiluveri, and Brannon Howlett for the CPSC 355 Group Project. 


## Run

Play the game using one of the following methods.

1. **CSARM Server:** In the terminal, run `ssh <username>@csarm.ucalgary.ca` and follow the given prompts to sign in.

Clone the repository and run the main file:
```
git clone https://github.com/jadeelize/CPSC355F26GroupProject.git
cd CPSC355F26GroupProject
m4 main.asm > main.s
gcc main.s -o main
./main
```

2. **AArch64 Playground:** Download `main.asm` as a raw file. Go to https://aarch64-playground.com/playground and import the file, assemble (`F6`), and run (`F5`).


## Usage

- To move around the maze, use `WASD` on the keyboard.
- To select an action during encounters, enter `1` or `2` on the keyboard.
