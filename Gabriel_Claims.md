### Competency Claim: Debugging and Testing | Developed

**GitHub Username:Gobrielm**  
Relevant Game System(s): Game logic, testing, ui

#### Claim

Throughout the process of adding features and intergrating with the other members, I've done debugging and testing around each feature. I haven't made any tests, but I've gone through to find why a problem occured to fix it. 

One such example was a visual glitch. We have have multiple TileMapLayers for different things. One for the map, one for objects, one for visual indicators, etc. There was a visual offset in between two of those maps. It was not obvious as why there was a offset causing problems. This also stems from there being multiple layers, so telling which layer was the problem was also challanging. This was further complicated by stages 2/3 having problems, but stage 1 not having a problem.

I went through the game to find and fix this problem. The solution itself was fairly simple, changing the texture_origin offset on each tile individually, but finding it was harder.
I am claiming the ability to go through and debug and find the problem to fix.

#### Technical Approach

In the debugging process I went through a couple changes trying to find the problem. Firstly, I tried to manually change the offset of the entire layer which did work since it would just fix the problem in one stage, but not another. I thought this may have come from a dynamic change somewhere in stage generation. After looking at that I found no obvious changes to offsets.

Therefore, the change must be something I am not seeing. After looking at each tilemaplayer in the editor I saw that the exact same asset had different tile offsets, so I realized there must be a tile offset field somewhere. After looking around, I found it in the Select and Rendering section. This let me fix the problem.

In diagonising the problem, there are potentially other solutions such as using tests that highlight the problem before it appears, but visual differences are hard to diagnose and test for, so tests would not help here. 

Additionally, the work crosses a couple different domains since it may have been influenced by the maps, stage changes, or any ui logic. 

#### Development and Iteration

Most of the iteration was described in the technical approach. Broadly however, my debugging changed with the project. Near the beginning, most of my testing was domain-specific. Examples were when I was creating the main_camera. I had to debug and test through the bounds checking, how to deal with zooming, and how to get camera dragging to work with the viewport.

My debugging was smaller scope as each feature was tested before integration, but after the project is mostly put together, smaller problems occur which require larger scope debugging. Also, more problems may appear during integration steps, as each person may not know other parts of the system as well so small errors slip through.

#### Testing and Evaluation

In doing this, that is the testing and evalutation. Most of the verification is through reading simple logic or easily verifiable visual or logic changes. In the map example, it looks correct. In the camera example, a quick test verifies that everything is in order.

In both cases, they accomplish what they needed to. Debugging and testing to make sure the logic is as intended.

### Your Contribution

For the sake of the testing for the camera and tilemaplayers, I have attached the commits that show my changes. In each commit, all work is mine.

#### Supporting Evidence

- [TileMapLayer Debugging](https://github.com/Brycom-05/The-Sidus-Arc/commit/29d6c87f4b954035fdb2533a8166d16d50ae16af) - Shows the changes from debugging the tile map offsets
- [Camera adding bounds](https://github.com/Brycom-05/The-Sidus-Arc/commit/2137e00c4e709bf8a2cac276e3c1b8a02ca0ebcf) - Shows the changes to add map bounds from testing
- [Initial Camera commit](https://github.com/Brycom-05/The-Sidus-Arc/commit/770b3dedbc2ff78e7c6af74011949806aa994dc3) - Shows the inital changes that came after testing the camera and verifying output





### Competency Claim: Code Standards and Review | Developed

**GitHub Username:Gobrielm**  
Relevant Game System(s): Game logic

#### Claim

I am claiming the ability to write clean and readable code that others can understand. I have written a portion of the game logic code which needs to be understood by my team members easily without having to ask me or look at long comments. I've written code that other people will and have editted, so that code needs to be easy to understand. It also needs to be easy to change in itself. Changes should not cause ripples or need to be made in multiple places.

#### Technical Approach

The problem is trying to write code that easy to see for what purpose it exists for and what parts of the system it interacts with. This is done in a couple ways.
- Abstraction/Containerization: Writing code and objects that discrete and easily to see where information passes in and out
- Singleton structures: Keeping centralized logic in one central object, so repeatable logic can be easily tracked. Also good for establishing ownership.
- Keep logic simple: Keep the logic simple and readable, writing huge masses or long functions is harder to understand, so simple functions is easy.
- And more, just named the big ones I will give examples of

#### Development and Iteration

The start of writing software and code is the most important part for clean code standards. At the beginning, there are no system interrelations to track, so establishing clear standards and flows is essential. I tried to do this when creating the main structures used throughout the system.

As development goes further and changes need to inevitably be made. Logic should be kept simple and readable through good use of names, functions, new smaller structures. 

This keeps new code easy to review in pull requests, easy to change later, and easy to integrate with. This eases developement time and complexity.

#### Testing and Evaluation

For the most part, writing the code to a standard is the way of testing. Code should therefore be easily verifiable. However, there may be smaller errors that appear or weren't accounted for. This will usually not be a huge problem. This is because the code is readable, so the person who discovered the problem should be able to diagnose the problem and apply the fix. 

### Your Contribution

For the sake of the commits I've attached, all code authored by my github account is mine.

#### Supporting Evidence

Include any additional evidence that would be useful in
assessing your claim that has not already been linked above.

- [Fundamental Logic](https://github.com/Brycom-05/The-Sidus-Arc/commit/4916112694b8c775c4a174d34042e58890601eb5) - Shows writing some of inital structures following standards and clean code
- [Debugging Clean code](https://github.com/Brycom-05/The-Sidus-Arc/commit/165dafd228069aac4afaba7c6bb70937e1d26af8) - My teammate had to add on to my system after it was written, which was easy for him to do. See the changes to hex_map.gd where the enemy_telegraph_layer had to be changed a bit. The similar logic was easy to read and edit.
- [Changes to Clean code](https://github.com/Brycom-05/The-Sidus-Arc/commit/3961087c59bd671bebded3a4b7b14058280bdea6) - Changing that code after the fact is easy, and the additional code is held to similar standards.





### Competency Claim: Versioning and Team Development | Developed

**GitHub Username:Gobrielm**  
Relevant Game System(s):Game logic

#### Claim

Utilizing git and informal team meetings to coordinate the project's development. We've have meetings about every week, usually wednesdays, to coordinate what everyone is working on and should be doing. This also helps later with pull requests to see what everyone has been doing. For myself, I've been active in the team meetings and having had my changes put into seperate pull requests that get approved by other team members.

#### Technical Approach

The broad goals were keeping the team on the same page, so two people don't change the same thing, or believe the other is working on it. Establishing clear domains near the start was helpful for development and ownership over code spaces. Later on, the barriers can fall to help debug or fill in space to fix certain things. 

One example is splitting the work between me and Nathan. We both worked on game logic, but I worked on the flow/game loops side, where he worked on the main card logic and the individual step logic. I still did some work on the other side, but once the features started to pile up. We split it and made clear boundaries, so we can focus and keeps boundaries clear.

This approach to team development is pretty good for small teams where there a set of features that need to be completed. They can be split up and the clear boundaries make system changes easy to make. The biggest problem is when multiple systems interact heavily, but for the most part I was in charge of that. Others did that as well, but I took on integrating the UI components with the game logic, and integrating the different parts of game logic with the game as a whole.

Also, most of my code was made through pull requests using git to keep commit history, so changes were easy to see and potentially revert. Some changes were pushed directly to main, but that was only done when there were no branches not merged in, and changes were simple.


#### Development and Iteration

Over the course of project, we had more and smaller meetings to quickly update each other on what we are working on. Additionally, Bryan had a big part in facilitating communication, espcially asynchronously, and setting clean boundaries over what work needs to be done.

Near the start, communication was a bit more liberal since we hadn't established as much, hadn't worked together for as long, and goals were hard to estimate. Therefore, from my perspective all I could do was write sectioned code and attach them in pull requests.

For using an explicit team process, we set up some deadlines before the project started in the proposal to make sure we knew when we had to get stuff done. Most our team processes just went through git pull requests which someone would approve and look over.

#### Testing and Evaluation

For the sake of the project, using these processes were quite effective. A lose and dynamic system works well for getting stuff done and coordinated when everyone is capable and just needs to communicate what they are going to do. It would start to fail if the scope grew, the numbers of people grew, or the individuals started to lack. But overall, everyone was responsible which let us use a simple review system and informal communication.

### Your Contribution

Commits attached include code written only be me.

#### Supporting Evidence

- [Inital Classes](https://github.com/Brycom-05/The-Sidus-Arc/commit/9ffd579664787bfda4689be949b92d7d84a5a547) - The inital classes the interact across the team. UI controller, and hex map
- [Using signals](https://github.com/Brycom-05/The-Sidus-Arc/commit/e07b397bd2993b2eecbc5e4db223d2e24eecc175) - Signals to intergrate Ui with game logic across different domains
- [More integration](https://github.com/Brycom-05/The-Sidus-Arc/commit/f9b35c62b2163888f8483f0ad3975d1ba19a1d08) - More integration with game logic to be written be nathon, and logic written in the UI.






### Competency Claim: Interaction Loops | Developed

**GitHub Username:Gobrielm**  
Relevant Game System(s):Game logic, UI

#### Claim

I am claiming Interaction Loops based on the work I've done on the camera system and the game loops that the player interacts with through playing the game. The main work is dealt through how the player interacts with the camera as related to repeated cycles, and the game logic which details the underlying systems that the player sees and interacts with every round.

For the camera, I've built a system that the user can use to move around in multiple ways, and zoom in and out. This establishes a way for the player to see the map better. The input space is built from familar game systems (map games, top-down games, etc).

The game loop logic is built from reasoning about seeing what the best way is to show the player's inputs, and seeing the enemies' attacks and how they affect each other. I worked through a system through use of technical features described below to showcase the player's and enemies' attacks interatively so the player can easily see the affects of their actions as they apply to the system.

#### Technical Approach

For the camera, the camera was built to using a familar and tested control space. using wasd, arrow keys, or the middle mouse to move the camera. Those 3 inputs come from other games, (most movement games, some top-down games, map games, rts games, etc). They are well tested and easy to use. Then scroll wheel is used to zoom in and out. That is also a familar input coming from some third-person games, top-down games, etc. The control space for the camera was built on familar concepts to make it as easy to intuitively pick up. The mouse dragging using delta position while holding down the middle-mouse and keeps in mind the zoom to be able to keep the mouse in the same spot while dragging. This is in order to make the input feel as through the player is dragging the map. Some games have a disconnect making the drag click have an offset which feels unnatural.

For the game loops, most of the technical challanges was deciding where to put the UI signals. I ended up taking in all actions from enemies and players in an array of tuples that contained the character and their effect. Then the effect in each tuple would be applied. Originally, I designed the system so that the effect would be applied using seperate functions, and each effect is just a simple object. Then I would send the animation to the UI to play. However, this was never used, so the system just takes the effect and calls apply() which does the game logic and animation all in one. Overall, it still achieves the same outcome that lets the player see the effects of each action interactively which lets them see the effects of their actions and the enemies' actions.

#### Development and Iteration

My initial approach to both approaches was generally as described. The camera changed by adding map bounds, so the player could not move away forever. Otherwise, the camera stayed mostly the same as the original approach worked quite well.

The game loops, as described, wasn't used exactly how I originally designed it. My other teammembers devloped it slightly differently, but used a similar structure. My originial design was meant to be easier to reason about since playing the animation is seperated from the game logic. Therefore, each step would involve [game logic] -> [animation] -> [next effect]. However, that is a lofty goal and may not be as intricate as the system needs. The system that is used instead applys the game logic, then plays the animation in the same way, but there could be functionalities that exist where an animation plays, then game logic, then potentially more animation. However, this could have been integrated into my system design too, using two sets of arrays, one for animations before logic, and one for animations after. Therefore, overall the designs were functionalaly similar, just my teammember implemented it differently than how I set it up.

#### Testing and Evaluation

For both systems, the evalutation mostly comes from testing/playing with the system to see the effects and how they feel. The camera feels responsive and using the mouse drag feels good. It works to allow the player to focus on different things independent of what is happening in the game. 

The game logic for the sake of how I originally wrote it got tested a bit to see how things would interact. I wrote the system to connect many parts of the system, so I couldn't test everything. Therefore, when people implemented their parts, the design changed and they tested it to fix the occassional issue. Therefore, I never got the chance to fully test the system. But evalutating for the top-level, the design works to show attack and play animations in an interative way, so the player sees and feels the effect of their actions.

### Your Contribution

Every commit I attached from Gobrielm is my own work. I have attached additional commits to show how others changed my work for reference.

#### Supporting Evidence

Include any additional evidence that would be useful in
assessing your claim that has not already been linked above.

- [Original Loops](https://github.com/Brycom-05/The-Sidus-Arc/commit/4916112694b8c775c4a174d34042e58890601eb5) - The main game loops created to follow flow
- [Changes to Loops](https://github.com/Brycom-05/The-Sidus-Arc/commit/f9b35c62b2163888f8483f0ad3975d1ba19a1d08) - Changes to show where inputs come in, and how game logic interacts with UI.
- [Moves UI](https://github.com/Brycom-05/The-Sidus-Arc/commit/c9b0dbbe236219fb5fccf2621c95ce0987fa2851) - Shows how moves are highlighted by UI
- [Camera](https://github.com/Brycom-05/The-Sidus-Arc/commit/770b3dedbc2ff78e7c6af74011949806aa994dc3) - Shows camera created and the input space
- [callbacks for UI](https://github.com/Brycom-05/The-Sidus-Arc/commit/e07b397bd2993b2eecbc5e4db223d2e24eecc175) - The callbacks that would come back from playing animation, never used

