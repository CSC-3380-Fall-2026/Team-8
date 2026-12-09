# Code Standards

Written by Isaac Salinas (Git Master)

## Style Guides Used

- [Godot GDScript style guide](https://docs.godotengine.org/en/4.4/tutorials/scripting/gdscript/gdscript_styleguide.html)
- [Godot static typing guide](https://docs.godotengine.org/en/4.4/tutorials/scripting/gdscript/static_typing.html)

## Why These Style Guides?

The game is made in Godot 4.4 and all of the code is in GDScript so Godot's own style guide was the easy choice. After reading Godot's style guide, it turned out that the team's code already did most of what it says. The static typing guide is used too since the class requires type hints. However, there are a few things done a little differently. Files are named in PascalCase because most of the team was already doing that, there's one blank line between functions (not two), and types are always written out instead of using `:=`.

## File Organization

- Pictures go in the Assets folder.
- Weapons go in Equipment.
- Scenes go in Scenes, scripts go in Scripts, and tests go in Tests.

Each script has the same name as the node it's on, so the PlayerAttack node uses `PlayerAttack.gd`. Use tabs to indent.

## Naming Conventions

- **Variables:** Use snake_case and give each one a type, like `var combat_ended: bool = false`. Constants use all caps, like `MAX_SPEED`.
- **Functions:** Use snake_case. Try to start the name with a verb, like `func defeat_enemy() -> void:`
- **Classes:** Use PascalCase, like `class_name WeaponData`.
- **Files:** Use PascalCase with no spaces, like `CombatMenu.tscn`.

## Code Conventions

- **Max Nesting Depth:** 3. If you need to go deeper, try returning early instead, like `if combat_ended: return`.
- **Comments and Docstrings:** Give things clear names so you don't need many comments. If it's not clear why some code is there, leave a comment. If a script has a `class_name`, add a short `##` line at the top that says what it does.
- **When to Make a Function:** Make a function if some code does its own job, if it's getting longer than about 30 lines, or if you're about to copy it a third time. A good example is `is_player_alive()` in the turn manager script. It gets used in a few different places.
