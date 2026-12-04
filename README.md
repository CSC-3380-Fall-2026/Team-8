# Alchemy vs Magic : [Team Number:8]
# Members
Project Manager: Hamza Farah ([hamzafarah11](https://github.com/hamzafarah11))\
Communications Lead: Chase Cangelosi ([Chasecan308](https://github.com/Chasecan308))\
Git Master: Isaac Salinas ([isaacsalinas](https://github.com/isaacsalinas))\
Design Lead: Phillip Shoats ([Phillip11037](https://github.com/Phillip11037))\
Quality Assurance Tester: Dionie Alexander ([D10n1eAlex](https://github.com/D10n1eAlex))

# About Our Software

Describe a little about what the project is about here.

Project Alchemy vs Magic is a RPG roguelike where you play as a pair of alchemist. You travel through
a randomly generated map fighting enemies to travel deeper and deeper into a dungeon. Apart from basic
RPG actions, the player is able to combine status ailments together to create brand new ones based on what 
was used. The player is encouraged to try out new combos based on what they are able to find as they travel 
through the dungeon in order to make it too the end.

## Platforms Tested on
- Windows
# Important Links
Kanban Board: [Team 8 Kanban Board](https://github.com/orgs/CSC-3380-Fall-2026/projects/10)\
Designs: https://drive.google.com/drive/folders/1BMknJBwJv0eNyIEq9Nib3oTM8oFjuf-9?usp=drive_link
Styles Guide(s): [https://google.github.io/styleguide/cppguide.html]

# How to Run Dev and Test Environment

To open and run the project in the Godot editor:
1. Open Godot 4.4.
2. In the Project Manager, click **Import**, select the `project.godot` file in the cloned `Team-8` folder, then click **Import & Edit**.
3. The first time the project opens, Godot imports the assets. Wait for it to finish.
4. Press **F5** (or the Play button in the top right) to run the game. It should be `Scenes/title_screen.tscn`.

Note: If the play button does not open the title_screen, this can be fixed by going into project setting, selecting
the run category in general, and setting title_screen.tscn as the main scene. 

To test if the environment is properly set up

Verify title screen start button makes a new map with traversable nodes.
Verify that combat start when picking combat nodes and that both players and enemies interact.
Verify the combat ends if one sides hp reaches 0
Verify the boss is spawned from the final map node and plays the end scene when beaten.

## Dependencies
Godot Engine 4.4

### Downloading Dependencies
Describe where to download the dependencies here. Some will likely require a web download. Provide links here. For IDE extensions, make sure your project works with the free version of them, and detail which IDE(s) these are available in. 

1. Download Godot 4.4 (Standard) for your operating system from the [Godot 4.4 download page](https://godotengine.org/download/archive/4.4-stable/). Godot doesn't need to be installed: unzip it and run the Godot executable.
2. Download and install Git from [git-scm.com](https://git-scm.com/downloads).

## Commands
Clone the repository:

```sh
git clone https://github.com/CSC-3380-Fall-2026/Team-8.git
cd Team-8
```

To run from the command line, from inside the `Team-8` folder (replace `godot` with the path to your Godot 4.4 executable):

```sh
godot --path .
```



## Running Unit Tests
1. In the Godot editor, open `Tests/HealthTest.tscn`.
2. Press **F6** (Run Current Scene).
3. Check the Output panel at the bottom of the editor. Each test prints `PASS: ...` when it succeeds.

