### Competency Claim: [Debugging and Testing] [Developed]

**GitHub Username:NathonLo**  
**Relevant Game System(s): Testing, Hand**  

#### Claim

What competency are you claiming? Briefly describe the work you
did on the game that demonstrates this competency. Be specific
about what you are claiming to know and be able to do.

I wrote a test script and made a test scene in order to test the implementation of the hand with an artificial deck of cards before the card effects were implemented. This also tested the interaction between the card from the hand and the discard pile and mana pool from the player. 

I am also capable of debugging through viewing error logs, pinpointing the problem, and performing fixes.

#### Technical Approach

The problem that I was trying to solve was, early on, whether specific pieces of the game were flowing smoothly. This included deck creation, the hand, turn management, and the mana pool. I was also using the test script to test scenarios despite having missing parts. For instance, despite not having the cards be playable yet, I was able to see the turn setup or if the cards are actually in the hand. By making my own test scene, this also allowed me to have a controlled or isolated environment that connects game systems, but isn't an actual part of the game. This also ensured that I didn't break anything or interfere with other peoples' work. [^1]

In terms of most of my debugging, I would consider it brute forced. I would trace back problems from the error log one at a time. For instance, if one function was having a problem in the error log, I would fix that one, run the scene again, and then move on to the next broken function. I also had print statements so I could keep track of what is working, and what isn't. 

#### Development and Iteration

Over the course of the project, as the scale grew larger and larger, I kept my form of logging in the form of print statements, which proved very helpful by saving time during debugging, made it easier to see where issues would arise, and allows me to see what is explicitly happening while the game runs. A great example of this was logging during movement effects. These logs would be for when the player moves on the map: where the player is moving, if the destination is rejected and the player cannot move there, or if the character is actively moving. I would also have print statements in my can_play() function in card_controller.gd to pinpoint reasons why a card cannot be played. Examples of this includes the card being missing, the character being missing, or the cell that the player wants to target not being a valid cell. [^3] 

#### Testing and Evaluation

I knew my implementation worked by the outputted print messages that I wrote. This includes the cards that would be displayed in the hand from the test script, the movements of the character, or the reason a card can be played or not. 

### Your Contribution

The test script was written by me, and the test scene was created by me. It took me a while to figure out how to create the test scene. Such as what nodes I should even be using, how to copy previously created nodes (such as the canvas layer) into the test scene, and how to run a test scene. For that case, I had the help of google and the Godot docs.

I did also use google in order to understand what certain debugging messages or errors meant.

- Google Gemini in google's search engine
- [https://docs.godotengine.org/en/4.7/getting_started/step_by_step/nodes_and_scenes.html] - Godot node and scene documentation

#### Supporting Evidence

1. [https://github.com/Brycom-05/The-Sidus-Arc/commit/2d17d3e2a6806c9db5a6a7991ea7fdc64edef961] - Commit of testing (Look in "Test" folder)
2. Bug fixes
   - [https://github.com/Brycom-05/The-Sidus-Arc/commit/0f68dcc8db3788177e2a49c19ab6d990226af345] - Preventing character from accessing mana pool when dead
3. [https://github.com/Brycom-05/The-Sidus-Arc/commit/3bcae784bc8692343a53462ae6e3777b2271eaa6] - Logging

### Competency Claim: [Versioning and Team Development] [Mastery]

**GitHub Username:NathonLo**  
**Relevant Game System(s): Card Logic**  

#### Claim

This one was definitely an interesting one for me, because I've rarely used Git. And even when I have, it has been at Hackathons which are short and where you can communicate with everyone and always be on the same page. I was even confused on the difference between "current changes" and "incoming changes". Not to mention, I've used git on Ubuntu, but never GitHub Desktop before. 

I've learned how to create separate branches and merge them for development, the difference between local and origin, how to fix merge conflict signifiers, creating and authorizing pull requests, and how to request review from other teammates. I'm claiming that I now developed my understanding of git, and am capable of working with version control and in a team environment with it.

#### Technical Approach

One of the original issues was how we could all be on the same page together. Bryan did an amazing job in setting deadlines such as using a Trello board, which organizes tasks and deadlines. 

The team tried to split up our roles in a way that we wouldn't be overlapping. One instance of doing so was even though Gabriel and I were both working on game systems, we made sure to emphasize what our domains would be. While I would be working on card logic, he would work on other game logic such as camera controls, turn tracking, etc. In a sense, we were working modularly where one person would work on level design, another on cards, another on enemies, etc. until we could all come together in the final week and put it all together.

#### Development and Iteration

One of the problems, as I mentioned earlier, was how we could all be on the same page to work together and get progress done by when we said we would get things done. An idea that I had was standardizing the values that I needed from the cards, such as mana cost, attack or movement capabilities, and the range and/or amount of damage it does [^1]. Over the course of the project, we had an issue where we would get too sidetracked or obsess over certain aspects that we each individually wanted. For instance, our UI team may get sidetracked in making more funky hex tile obstacles, when we actually needed the card animations or characters first. Or, I may have gotten sidetracked in making more cards when we needed the targetting system done first. Thus, Bryan would send a list of goals almost weekly into our groupchat so that we knew what to prioritize. Such as "(1) Fix this bug, (2) Get the sprites ready, by the end of the week". We also set up weekly meetings to see what everyone's working on, if anyone needed more time or help from another teammate, any issues that arised, etc.

#### Testing and Evaluation

How do you know your implementation works? Does it accomplish
what you wanted it to from both a technical and a game design
perspective?

Include evidence of testing, debugging, and/or playtesting.
Discuss any interesting edge cases, shortcomings of your
implementation, or problems that remain unsolved.

We know that our implementation worked because we were actually on good pace with our game, and I believe it all came together really well. We got things done when we said we would get them done, we all made sure we were on the same page, and we had fun.

### Your Contribution

An idea that I had was standardizing the values that I needed from the cards, such as mana cost, attack or movement capabilities, and the range and/or amount of damage it does into one cohesive document [^1]. This way, the team could write up the card ideas that they had, and I would be tasked with actually adding it to our database, implementing the card effects and capabilities.

I also contributed to opening and closing pull requests that consisted of commits from myself, and from my teammates. I had to review that their branches worked first, fix merge conflicts, and request reviews from my fellow teammates if needed. An instance of fixing merge conflicts would be when I would have to touch files related to the map and characters. One simple merge conflict consisted of varying initialized mana_pool values, as well as making TurnManager an object rather than a singleton.[^2][^3]

In order to learn how to use github desktop, I actually mostly learned it by myself on the fly and figured majority of the things out by myself. Though, for the things I couldn't figure out (such as merge conflict signifiers), I used the following:
- [https://docs.github.com/en/desktop/overview/getting-started-with-github-desktop] - W3 Schools Git Merge Signifiers
- [https://docs.github.com/en/desktop/overview/getting-started-with-github-desktop] - Github desktop tutorial
- Google Gemini from google's search engine

#### Supporting Evidence

1. [https://docs.google.com/document/d/1mMv0V8J8TFmfdU9ZJ9zcoqaNVrv_u4_H8Nma0qMSxVw/edit?usp=sharing] - Cards ideas
2. [https://github.com/Brycom-05/The-Sidus-Arc/commit/695e60bada3ebb6092d01c228e33808589baa91b] - Fixing merge conflict signifiers in turn_manager.gd and map_characters.gd
3. Instances of closed pull requests
   - [https://github.com/Brycom-05/The-Sidus-Arc/commit/6d668c27de787082d66bc9ef5f37dfa6f8ec7ed8]
   - [https://github.com/Brycom-05/The-Sidus-Arc/commit/0c9f5b878ddce1aeb01db11521f12070a6ee947b]
   - [https://github.com/Brycom-05/The-Sidus-Arc/commit/379344e064e6fc5675f6f9b9a6b9efc7b44af26d]

### Competency Claim: [Game Systems] [Mastery]

**GitHub Username:NathonLo**  
**Relevant Game System(s):Card capabilites and effects, mana, tile targetting, hex map**  

#### Claim

What competency are you claiming? Briefly describe the work you
did on the game that demonstrates this competency. Be specific
about what you are claiming to know and be able to do.

I implemented the rules and process for the cards: including card capabilities that define targetting, attack effects, and movement effects, a plan (in the form of a queue) then resolve turn loop, mana cost system, and interactions with the map, such as tile targetting and mountains acting as obstacles.

#### Technical Approach

The cards were very intricate in having to be connected with essentially every system in the game. From characters and the map, to the turn manager and mana pool. 

One problem was how to apply different effects (such as movement and area damage) without having to make a different script for every single card, that implemented every capability that a card had. 
- A way of solving this was standardizing each card: this includes giving each card a specific mana cost, its name and id, and a dictionary of capabilities for its movement or attack values (damage and range). These would all be implemented into a dictionary (our "database" in card_db.gd) so that the cards could be created as objects. There was also polymorphism in the classes CardCapability and CardEffect, that were extended by MoveCapability, AttackCapability, MoveEffect, and DamageEffect.

#### Development and Iteration

When initially implementing when the card effects would proc, the effects would just apply right when the player casted them. Though, I later implemented a queued resolution instead where CardController.play_card() queues the effect on the caster, as we wanted the player to have their cards be casted in their same turn, before moving on to the enemies' turns. We were also in a dilemna of whether movement should be applied first, or attacks, as that would fundamentally change how the player would play the game. Thus, I have BattleController.resolution_phase(), which sorts the queue so movement runs first.

Another dilemna that came up was whether the player should be allowed to attack through an obstacle such as a mountain. Initially, we just opted with letting the player attack through a mountain. In order to first combat this problem, I was thinking of just calculating if there was an obstacle in between where the player wanted to target their spell and the player, or if there was one in between the enemy and player. But, I wanted something that allows the player to feel in control and actually have foresight of what they can and cannot attack or move to. Thanks to Gabriel making the tile mapping so easy, and Guilherme for setting up the mountains, I was able to have the player locate the obstacles that surround them in the form of a depth-first search. For the range of a spell/card, we would check the surrounding tiles, and then the tiles that surround those tiles, as if they were branches of the previous tiles. And we only stop when we hit a mountain or off-map tile.

#### Testing and Evaluation

I know that the implementation for the tile targeting works, because of the distinguishable highlighted cells of where you can, and cannot attack. The aforementioned print statement for when a targetted cell is invalid, and the prevention of the caster from playing a card through an obstacle. 

The cards and queue works as the character applies movement first, and the cards only apply their effects after the end turn butto is pressed.

### Your Contribution

I used google in order to find built in functions in godot that may have provided useful to me. I used claude to get started on building the logic of cards in the game.

- [https://claude.ai/chat/0b1fa846-05ee-4de5-9caa-aec3d7cd61ba] - Claude to get started
- Google Gemini

#### Supporting Evidence

- [https://github.com/Brycom-05/The-Sidus-Arc/commit/2114d74172b09991b0a64641aeaae82f3f147c37] - Dictionary for cards
- [https://github.com/Brycom-05/The-Sidus-Arc/commit/0c94ee28236af6729e9d1db9330008d7185cb653] - _card_effects queue
- [https://github.com/Brycom-05/The-Sidus-Arc/commit/c439e05ec5df2190ad883af3edf3fee420f18cbb] - get_footprint() breadth first search

### Competency Claim: [Engine Usage] [Developed]

**GitHub Username:NathonLo**  
**Relevant Game System(s):Hex Map, MoveEffect**  

#### Claim

I'm able to make good use with Godot's game engines, libraries, and tools. This includes TileMapLayer for the grid and highlight layers, signals for communication between nodes, Tweening for movement and hit feedback, and using drawing/draw_colored_polygon for custom overlays. 

#### Technical Approach

One problem was allowing the player to have feedback, or juice if you will, for where they could target in order to move and attack. An idea I had for this is having the hover and range overlays be colored per cell, such as white denoting where a player can move or attack, and red signifying areas that the player cannot attack. This can be seen in the hover functions in hex_map.gd such as _draw_hover(), which first uses _cell_corners to draw the outlines of the hexagon tiles, and fills in the color of hovered cells to a valid tile color or invalid tile color using draw_colored_polygon.

Another problem was making the wizard, or character, be able to glide smoothly when moving instead of looking choppy. This was solved through the use of tweening, where we can initialize the tween with character.create_tween(), and animate its position to the end for a specific duration. (move_effect.gd)

#### Development and Iteration

Originally when I wanted to highlight the entire map in white for areas that the player can attack or move to, and red for areas that the player cannot attack or move to. Though, I found that it was much cleaner for the player to just see the tiles that they can move to or attack in a highlighted manner. Only when the player moved their cursor outside of the range is when the cells turn red. 

#### Testing and Evaluation

The implementation works visually, we can see that when the player wants to cast a spell, the tiles that are in range light up. When the player hovers over a valid tile (in range), it lights up in the valid color (in this case blue). When the player hovers over an invalid tile (hitting an obstacle for instance), the tile highlights red.

When the player casts a movement spell, we can see the player visibly move cleanly and smoothly.

### Your Contribution

I used the basic tweening tutorial and Godot's documentations to get started. I then used Google search's Gemini for more specific help such as the built in function called draw_colored_polygon.

- [Basic Tweening](https://www.youtube.com/watch?v=NB64GQX9mrw)
- [TileMapLayer](https://docs.godotengine.org/en/stable/classes/class_tilemaplayer.html)
- Google search's Gemini
- [Tween](https://docs.godotengine.org/en/stable/classes/class_tween.html)

#### Supporting Evidence

- [https://github.com/Brycom-05/The-Sidus-Arc/commit/c439e05ec5df2190ad883af3edf3fee420f18cbb] - Card targeting ui (hovering mechanics in hex_map.gd)
- [https://github.com/Brycom-05/The-Sidus-Arc/commit/3bcae784bc8692343a53462ae6e3777b2271eaa6] - Tweening in move_effect.gd

