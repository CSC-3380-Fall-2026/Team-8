# Alchemy VS Magic : Team 8

# Members
Project Manager: Hamza Farah ([hamzafarah11](https://github.com/hamzafarah11))\
Communications Lead: Chase Cangelosi ([Chasecan308](https://github.com/Chasecan308))\
Git Master: Isaac Salinas ([isaacsalinas](https://github.com/isaacsalinas))\
Design Lead: Phillip Shoats ([Phillip11037](https://github.com/Phillip11037))\
Quality Assurance Tester: Dionie Alexander ([D10n1eAlex](https://github.com/D10n1eAlex))

# About Our Software

Alchemy VS Magic is an RPG roguelike, made in Godot, where you play as a pair of alchemists. You travel through a randomly generated map, fighting enemies to go deeper into a dungeon. Apart from basic RPG actions, you can combine status ailments to create new ones, and the result depends on which ones you mix. You're encouraged to try out new combos based on what you find as you travel through the dungeon to make it to the end.

## Platforms Tested on
- Windows

# Important Links
Kanban Board: [Team 8 Kanban Board](https://github.com/orgs/CSC-3380-Fall-2026/projects/10)\
Designs: [Team 8 Designs](https://drive.google.com/drive/folders/1BMknJBwJv0eNyIEq9Nib3oTM8oFjuf-9?usp=drive_link)\
Styles Guide(s): [Team 8 Code Standards](CodeStandards.md)

# How to Run Dev and Test Environment

## Dependencies
- [Godot Engine 4.4](https://godotengine.org/download/archive/4.4-stable/) (Standard version, not .NET)
- [Git](https://git-scm.com/downloads) (any recent version)

No plugins, add-ons or IDE extensions are required. The game is written in GDScript, which runs inside the Godot editor.

### Downloading Dependencies
1. Download Godot 4.4 (Standard) for your operating system from the [Godot 4.4 download page](https://godotengine.org/download/archive/4.4-stable/). Godot doesn't need to be installed: unzip it and open the Godot editor.
2. Download and install Git from [git-scm.com](https://git-scm.com/downloads).

## Commands
Clone the repository:

```sh
git clone https://github.com/CSC-3380-Fall-2026/Team-8.git
cd Team-8
```

Open and run the project in the Godot editor:
1. Open Godot 4.4.
2. In the Project Manager, click **Import**, select the `project.godot` file in the cloned `Team-8` folder, then click **Import & Edit**.
3. The first time the project opens, Godot imports the assets. Wait for it to finish.
4. Press **F5** (or the Play button in the top right) to run the game. It starts on the title screen (`Scenes/title_screen.tscn`).

Or run it from the command line, from inside the `Team-8` folder (replace `godot` with the path to the Godot 4.4 program you downloaded):

```sh
godot --path .
```

## Checking That It Works
1. On the title screen, click **Start**. A new map with traversable nodes appears.
2. Pick a combat node. Combat starts, and both players and enemies interact.
3. Combat ends when everyone on one side reaches 0 HP.
4. The boss spawns at the final map node. Beating it plays the end scene.

## Running Unit Tests
1. In the Godot editor, open `Tests/HealthTest.tscn`.
2. Press **F6** (Run Current Scene).
3. Check the Output panel at the bottom of the editor. Each test prints `PASS: ...` when it succeeds.
