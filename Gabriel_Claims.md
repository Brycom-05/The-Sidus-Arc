### Competency Claim: Debugging and Testing | Developed

**GitHub Username:Gobrielm**  
Relevant Game System(s): Game logic, testing, ui

#### Claim

Throughout the process of adding features and intergrating with the other members, I've done debugging and testing around each feature. Sometimes they involve components I dealt with and some times it involved code I didn't write.

One such example was a visual glitch<sup>1</sup>. We have have multiple TileMapLayers for different things. One for the map, one for objects, one for visual indicators, etc. There are also sprites that are dynamically created and then moved to each tile using local positions. However, there was an offset between the layers and the characters. It was not obvious as why there was a offset causing problems. This is becasue the problem could have come from many possible sources. The multiple maps, dynamic offsets in code, position problems, scaling problems, etc.

This was further complicated by stages 2/3 having problems, but stage 1 not having a problem.

I went through the game to find and fix this problem. The solution itself was fairly simple, changing the texture_origin offset on each tile individually, but finding it was harder.
I am claiming the ability to go through and debug and find the problem to fix.

#### Technical Approach

The process that I took to fix this involved trying to isolate the problem. First was figuring out why stage 2 and 3 had a problem, but not 1. I looked if the level data had differences, or if offsets were applied dynamically. But there were no changes in stage 2/3. All the stages use the same map, so it couldn't have been a problem with different maps. So then I looked at each tilemaplayer and saw that the same map asset produced one map with offsets and one with. That got me to realize that there must be some map offset. After looking around the editor, and at docs on tilemaplayers I found out that each tile could have a tile offset individually and the new map assets (for stage 2/3) didn't have those offsets applied. So after switching them over, it fixed the issue.

In fixing the problem, it didn't fix the underlying issue at hand however. Why should every tile need to have an offset applied? This is something most likely related to the map assets and how they are formmated. Additionally, since this problem came up at the end, there was not as much value to fix the underlying problem, so I just fixed the obvious problem. With more time, fixing each assets would prevent it from happening again, but the scalability didn't matter much at the end.

Additionally, for the sake of this problem, manual inspection was the best solution. Using automated tests for something like this would have been a large time sync for a very tiny practical gain. If we had a lot more time, some automated testing might be appropriate and may catch an error like this from occuring. More likely, a style guide or formatting guide would exist to ensure developers created assets at a certain set of dimensions.

#### Development and Iteration

Broadly, my debugging changed with the project. Near the beginning, most of my testing was domain-specific. Examples were when I was creating the main_camera<sup>2</sup>. I had to debug and test through the bounds checking, how to deal with zooming, and how to get camera dragging to work with the viewport. It involved manually testing and tweaking that was focused almost exclusively on the changes I was making. When I had to make changes to the camera and test them<sup>3</sup>, I just needed to look at the camera and the hex map a bit.

Later on however, debugging grew out of scope. In the TileMapLayer example, I had to look through many files and at different domains. The map layers, the game logic, the scene information, the level data, etc. As the project grew, the type of debugging necessary also changed to leak over many domains.

#### Testing and Evaluation

The actual testing itself and actual validation. For the map, I verified the offset across each stage, noting the different characters, tile indications, hovers, etc. I looked at each component to see if it had a problem. 

For the camera, I tested moving the camera while zooming to see how they interact. Looking at how mouse panning works with zooming. When I changed the camera bounds, I tested to make sure the camera bounds form a rectangle around the map and don't have a strange asymmetry. I verified and created bounds for zoom and position and tested to make sure the camera couldn't escape from where it should be.

Overall, I tested across that different components and saw how they interact and verfied they did so as intended.

### Your Contribution

For the sake of the testing for the camera and tilemaplayers, I have attached the commits that show my changes. In each commit, all work is mine.

#### Supporting Evidence

1. [TileMapLayer Debugging](https://github.com/Brycom-05/The-Sidus-Arc/commit/29d6c87f4b954035fdb2533a8166d16d50ae16af) - Shows the changes from debugging the tile map offsets
2. [Camera adding bounds](https://github.com/Brycom-05/The-Sidus-Arc/commit/2137e00c4e709bf8a2cac276e3c1b8a02ca0ebcf) - Shows the changes to add map bounds from testing
3. [Initial Camera commit](https://github.com/Brycom-05/The-Sidus-Arc/commit/770b3dedbc2ff78e7c6af74011949806aa994dc3) - Shows the inital changes that came after testing the camera and verifying output





### Competency Claim: Code Standards and Review | Mastery

**GitHub Username:Gobrielm**  
Relevant Game System(s): Game logic

#### Claim

I am claiming the ability to write clean and readable code that others can understand. I have written a portion of the game logic code which needs to be understood by my team members easily without having to ask me or look at long comments. I've written code that other people will and have editted, so that code needs to be easy to understand. It also needs to be easy to change in itself. Changes should not cause ripples or need to be made in multiple places. 

#### Technical Approach

The problem is trying to write code that easy to see for what purpose it exists for and what parts of the system it interacts with. This is done in a couple ways. Here are 2 examples:

- Abstraction/Containerization<sup>1</sup>: Writing code and objects that discrete and easily to see where information passes in and out. This is shown most by the card system I set up. I set up each card to have a list of capabilities. Each card itself is more or less just a wrapper. Putting all of the capabilities inside an array makes it easy to abstract what a card does from the hand or decks perspective, and what it does when played. Then the capabilities have all the information to create a new CardEffect that then is seperate from the card entirely and can represents the effect the card has when played. All of this works to make a design that is better to scale and doesnt involve repeating code for each new card. There are tradeoffs into the complexity that this brings, but I believe it is a small tradeoff of compelxity for a simpler design at scale.

- Singleton structures<sup>2</sup>: Keeping centralized logic in one central object, so repeatable logic can be easily tracked. Also good for establishing ownership. The example taken would be hex_map.gd. This class represents a singleton that holds information about the map. In the case of our game, we only have 1 map. This makes sense for a singleton structure. Lots of different classes need to refer to the map, so it acts as a communication coordinator between different sources. In the case of the commit attached, it allows other classes to add, place, and remove characters. These simple functions are easy to reason about, and interact with.

#### Development and Iteration

The start of writing software and code is the most important part for clean code standards. At the beginning, there are no system interrelations to track, so establishing clear standards and flows is essential. I tried to do this when creating the main structures used throughout the system.

As development goes further and changes need to inevitably be made. Logic should be kept simple and readable through good use of names, functions, new smaller structures. 

This keeps new code easy to review in pull requests, easy to change later, and easy to integrate with. This eases developement time and complexity. An example of this is when a teammate had to change code that I wrote<sup>3</sup>. This is shown in hex_map.gd, where my teammate had to fix the function I wrote to reveal enemy moves. Because of the readable nature of variables, function names, etc he was able to edit the code and add his changes. He even improved the readability by adding constants.

The structures establish clearer boundaries as well. It is possible that instead of having this function in a singleton, the logic was spread out in every enemy when they play a card. This would be much more painful to change later. Therefore, the centralized function makes changes easier.

#### Testing and Evaluation

Generally writing cleaner code makes testing a bit easier. Debugging and finding out what code does is simplier when side-effects are obvious and code describes what it does. The two main examples that come from clean code is that others can debug and edit code easily which was shown above, and changes can be made without many unintended effects<sup>4</sup>. I had to edit my own code to change each card from only having one capability to having at least 1 (ie use Array). The way things were written made it easy to expand and edit the interface. The underlying logic remained very similar. If for exaple Capabilities were built futrther into each card, it might make it challenging to try to add additional parts.

### Your Contribution

For the sake of the commits I've attached, all code authored by my github account is mine. One attached commit is not mine.

#### Supporting Evidence

Include any additional evidence that would be useful in
assessing your claim that has not already been linked above.
1. [Abstraction Example](https://github.com/Brycom-05/The-Sidus-Arc/commit/2fe2673c642a7b43560e12f05027a17d77275517) - Shows using abstractions within cards to allow effects, rather than creating each card individually
2. [Fundamental Logic / Singleton Ex](https://github.com/Brycom-05/The-Sidus-Arc/commit/9ffd579664787bfda4689be949b92d7d84a5a547) - Shows writing some of inital structures following standards and clean code. 
3. [Edits to my code by teammate](https://github.com/Brycom-05/The-Sidus-Arc/commit/165dafd228069aac4afaba7c6bb70937e1d26af8) - My teammate had to add on to my system after it was written, which was easy for him to do. See the changes to hex_map.gd where the enemy_telegraph_layer had to be changed a bit. The similar logic was easy to read and edit.
4. [Changing my old code](https://github.com/Brycom-05/The-Sidus-Arc/commit/3961087c59bd671bebded3a4b7b14058280bdea6) - Changing that code after the fact is easy, and the additional code is held to similar standards.





### Competency Claim: Versioning and Team Development | Developed

**GitHub Username:Gobrielm**  
Relevant Game System(s):Game logic

#### Claim

Utilizing git and informal team meetings to coordinate the project's development. We've have meetings about every week, usually wednesdays, to coordinate what everyone is working on and should be doing. This also helps later with pull requests to see what everyone has been doing. We generally coordinated to put everyone on seperated branches named for the feature that they later merge in. Usually someone reviews before merging them in, although the extent of the review was rather small.

#### Technical Approach

The broad goals were keeping the team on the same page, so two people don't change the same thing, or believe the other is working on it. Establishing clear domains near the start was helpful for development and ownership over code spaces. Later on, the barriers can fall to help debug or fill in space to fix certain things. 

One example is splitting the work between me and Nathan. We both worked on game logic, but I worked on the flow/game loops side<sup>1,2,3</sup>, where he worked on the main card logic and the individual step logic. I still did some work on the other side, but once the features started to pile up. We split it and made clear boundaries, so we can focus and keeps boundaries clear. This let us work on seperate files which made merge conflicts less likely and reduced the need for expansive communication around shared interfaces. For the sake of git, we worked on different branches, and merged in seperately.

This approach to team development is pretty good for small teams where there a set of features that need to be completed. They can be split up and the clear boundaries make system changes easy to make. The biggest problem is when multiple systems interact heavily, but for the most part I was in charge of that. Others did that as well, but I took on integrating the UI components with the game logic<sup>1, 2</sup>, and integrating the different parts of game logic with the game as a whole.

Also, most of my code was made through pull requests using git to keep commit history, so changes were easy to see and potentially revert. Some changes were pushed directly to main, but that was only done when there were no branches not merged in, and changes were simple. I personally didn't have to deal with many merge conflicts. Most of my changes were pulled and changed in a few hours and they put on a pull request. When conflicts did occur however, changes to each script were easier to deal with using a diff checker. Changes to each scene were more difficult. That required using a diff checker and the godot editor to see which change to prefer. Most of the time it was a small change and one could be prefered.


#### Development and Iteration

Over the course of project, we had more and smaller meetings to quickly update each other on what we are working on. Additionally, Bryan had a big part in facilitating communication, espcially asynchronously, and setting clean boundaries over what work needs to be done.

Near the start, communication was a bit more liberal since we hadn't established as much, hadn't worked together for as long, and goals were hard to estimate. Therefore, from my perspective all I could do was write sectioned code and attach them in pull requests. After the initial period, enough code existed so people were able to start developing. That prompted me and Nathan to split up into two domains. We communicated in the meetings on who would do what and on what shared interfaces would look like.

For using an explicit team process, we set up some deadlines before the project started in the proposal to make sure we knew when we had to get stuff done. Most our team processes just went through git pull requests which someone would approve and look over<sup>4</sup>.

#### Testing and Evaluation

For the sake of the project, using these processes were quite effective. A loose and dynamic system works well for getting stuff done and coordinated when everyone is capable and just needs to communicate what they are going to do. It would start to fail if the scope grew, the numbers of people grew, or the individuals started to lack. But overall, everyone was responsible which let us use a simple review system and informal communication.

### Your Contribution

Commits attached include code written only be me.

#### Supporting Evidence

1. [Inital Classes](https://github.com/Brycom-05/The-Sidus-Arc/commit/9ffd579664787bfda4689be949b92d7d84a5a547) - The inital classes the interact across the team. UI controller, and hex map
2. [Using signals](https://github.com/Brycom-05/The-Sidus-Arc/commit/e07b397bd2993b2eecbc5e4db223d2e24eecc175) - Signals to intergrate Ui with game logic across different domains
3. [More integration](https://github.com/Brycom-05/The-Sidus-Arc/commit/f9b35c62b2163888f8483f0ad3975d1ba19a1d08) - More integration with game logic to be written be nathon, and logic written in the UI.
4. [Example PR](https://github.com/Brycom-05/The-Sidus-Arc/pull/42) - One example pr I made to merge in some fixes to tile offsets and removing old code. Noah reviewed and merged in my changes.






### Competency Claim: Interaction Loops | Mastery

**GitHub Username:Gobrielm**  
Relevant Game System(s):Game logic, UI

#### Claim

I am claiming Interaction Loops based on the work I've done on the camera system and the game loops that the player interacts with. The main game loop involves [Enemies Choosing Moves -> Display Moves -> Player places card -> Game Logic / resolution of cards -> clean up -> repeat].

The game loop logic is built from reasoning about seeing what the best way is to show the player's inputs, and seeing the enemies' attacks and how they affect each other. I worked through a system through use of technical features described below to showcase the player's and enemies' attacks interatively so the player can easily see the affects of their actions as they apply to the system.

Additionally, I worked on showing the moves for the enemies a bit more extensively as well. I sought out creating a map layer to display enemy moves which the place can see and use every new turn.

#### Technical Approach

For the game loops, most of the technical challanges was deciding where to put the UI signals<sup>1,2,4</sup>. I ended up taking in all actions from enemies and players in an array of tuples that contained the character and their effect. Then the effect in each tuple would be applied. The effect represents the actual effect each card has, ie movement, attacking, etc. It would then get the animation from the effect and send it to the UI controller to play. I originally designed the system so effect would just describe those parameters, and not how to use them. However, the scope grew and eventually each effect represented what it did and the animation logic. So part of this was never used, so the system just takes the effect and calls apply() which does the game logic and animation all in one<sup>5</sup>. Overall, it still achieves the same outcome that lets the player see the effects of each action interactively which lets them see the effects of their actions and the enemies' actions. In both cases, each effect is played and finishes before the next one starts. My solution would have used signal callbacks, whereas the current approach just uses awaits in the apply() function.

For displaying moves, I wanted to design a similar system to `Into the Breach`<sup>3</sup>. We originally discussed this as inspiration for our game, so I wanted to design a similar system. Visually, I designed the enemy_telegraphs asset to look similar to the game. Using a red highlight for attacks, and a blue one for movement. Then I integrated it into the game loop by revealing enemy moves after the enemies pick their moves. This then goes to hex map where it clears all previous tiles, then uses the given moves to place down highlights for attacks.

#### Development and Iteration

The game loops, as described, wasn't used exactly how I originally designed it. My other teammembers devloped it slightly differently, but used a similar structure. My originial design was meant to be easier to reason about since playing the animation is seperated from the game logic. Therefore, each step would involve [game logic] -> [animation] -> [next effect]. However, that is a lofty goal and may not be as intricate as the system needs. The system that is used instead applys the game logic, then plays the animation in the same way, but there could be functionalities that exist where an animation plays, then game logic, then potentially more animation. However, this could have been integrated into my system design too, using two sets of arrays, one for animations before logic, and one for animations after. Therefore, overall the designs were functionally similar, just my teammember implemented it differently than how I set it up. Most of my work was preserved in the battle_controller.gd, its just the logic jumped from the UI controller to the effect directly.

For the telegraphing moves, the original setup I had was modified to be more encompasing of how the logic ending up working. It still followed a similar flow, but just had some expanded functionality.

#### Testing and Evaluation

For both systems, the evalutation mostly comes from testing/playing with the system to see the effects and how they feel. The game logic for the sake of how I originally wrote it got tested a bit to see how things would interact. I wrote the system to connect many parts of the system, so I couldn't test everything. Therefore, when people implemented their parts, the design changed and they tested it to fix the occassional issue. Therefore, I never got the chance to fully test the system. But evalutating from the top-level, the design works to show attack and play animations in an interative way, so the player sees and feels the effect of their actions.

The player could see which tiles were dangerous, where the enemies were moving to plan their attacks, and see their own moves as they placed them. There were some things that could have been improved such as seeing how much damage would occur at a location, or which enemy attacked which hex, but the most important features were there. With more time, those additional things could have been improved through adding small arcs from the enemy source, or showing more info when hovering a hex. The main thing was that animations each played interactively and was clear to the player what occured. It didn't make jumps in logic or be unclear as to what happened.

### Your Contribution

Every commit I attached from Gobrielm is my own work. I have attached additional commits to show how others changed my work for reference.

#### Supporting Evidence

Include any additional evidence that would be useful in
assessing your claim that has not already been linked above.

1. [Original Loops](https://github.com/Brycom-05/The-Sidus-Arc/commit/df9cf8dd3575626df2d001a0a93401376507d7d5) - The main game loops created to follow flow, see battle_controller.gd, and ui_controller.gd
2. [Changes to Loops](https://github.com/Brycom-05/The-Sidus-Arc/commit/f9b35c62b2163888f8483f0ad3975d1ba19a1d08) - Changes to show where inputs come in, and how game logic interacts with UI.
3. [Moves UI](https://github.com/Brycom-05/The-Sidus-Arc/commit/c9b0dbbe236219fb5fccf2621c95ce0987fa2851) - Shows how moves are highlighted by UI
4. [callbacks for UI](https://github.com/Brycom-05/The-Sidus-Arc/commit/e07b397bd2993b2eecbc5e4db223d2e24eecc175) - The callbacks that would come back from playing animation, never used
5. [Example effect](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Cards/CardEffects/move_effect.gd) - Example move effect, not written by me

