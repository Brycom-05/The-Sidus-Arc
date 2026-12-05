### Competency Claim: [Debugging and Testing] [Developed]

**GitHub Username: wilsomc**  
**Relevant Game System(s): TileSet, TileMapLayer**

#### Claim

As the Technical Artist, my focus was ensuring that the game's tiles maintained consistent dimensions, aligned correctly within the TileMap grid, and could be reliably reused across different levels. During development, I encountered issues with incorrectly scaled artwork and inconsistent tile dimensions that caused tiles to snap and align incorrectly. I investigated these issues by examining the original textures, identifying inconsistencies in their dimensions, and modifying the affected artwork to follow a standardized 64×64 pixel layout. I also tested different combinations of tiles within Godot's TileMap system to verify that they aligned correctly when placed together. Beyond testing individual tiles, I ran the completed levels to ensure that the tiles were rendered and positioned as expected during gameplay.

#### Technical Approach

The main problem I was trying to solve was inconsistency within the original tile artwork. Because our game uses an isometric environment, tiles needed to follow consistent dimensions and scaling to ensure that they aligned correctly within the TileMap grid. I identified that some textures had inconsistent dimensions and scaling. To resolve this, I modified the conflicting textures to follow the standardized 64x64 pixel dimension (an art style decision we agreed upon). I then used the texture atlas within Godot's TileSet system to organize the corrected artwork and verify that the tiles could be placed consistently. This demonstrates debugging because I investigated the underlying source of the inconsistencies and corrected the original assets so that the overall code can remain consistent. Another approach would be to resize the textures programically, but that would not have fixed the overall conflicting problem which was the texture dimensions.

#### Development and Iteration

At the beginning stages of development, our enemies were initially designed outside of the 64x64 pixel dimensions constraint because I thought certain enemies should be larger proportional to their strength. As a result, when implementing the actual texture in the game, I noticed that because sprite texture dimensions were not within the same ratio as our established 64x64 dimension of the tileset, they did not properly fit and made the game infuriating to play (the player wasn't able to clearly determine which cell the enemy was on). This test play feedback led to my next solution. As a result, I shrunk the dimension of the image to be 64x64. This worked as the enemies now fit the tiles, however, the reduced canvas size and consequently, the texture details were heavily reduced and made assets look worse. Finally, the solution I implemented was keeping a larger pixel dimension but made sure the texture fit the 64x64 ratio so that enemy sprites could be rescaled dynamically to accurately fit within the tiles, while maintaining its finer details.

#### Testing and Evaluation

Most of the verification was dependent on player feedback and noticing any visual flaws. In addition, I made sure to review the dimension sizing of conflicting textures to ensure they fit within the game during implementation. I also rendered each level in the actual game environment and made sure there were no inconsistencies. One shortcoming was that evaluation of correctness in my solution was mostly manual and does not automatically fix every possible layout problem. Although this is true, the overall game now looks better than it had originally.

### Your Contribution

Most of the tile art and sprite textures were created by me such as Stage One and PlayerCharacter. I also worked alongside Noah to create textures. Attached below are links to commits which outline my changes. 

#### Supporting Evidence

Include any additional evidence that would be useful in
assessing your claim that has not already been linked above.

- [TileMap Layer Initialization](https://github.com/Brycom-05/The-Sidus-Arc/commit/b33fbe992f3daeadb5301f96ea9b0b2d624a87e0) - Shows the changes I made for configuring TileSet and TileMapLayer.
- [StageOne Texture Initialization](https://github.com/Brycom-05/The-Sidus-Arc/commit/60bb72ecb31e873b814e29aef6c602ddc63cc642) - Added the required tilesheets for StageOne
- [Texture Fixes](https://github.com/Brycom-05/The-Sidus-Arc/commit/d255ada774e293a81949b628926d25e894b0e50b) - Shows a dimension inconsistency regarding Stage Two textures which I fixed.





### Competency Claim: [Code Standard and Review] [Developed]

**GitHub Username: wilsomc**  
**Relevant Game System(s): User Interface**  

#### Claim

What competency are you claiming? Briefly describe the work you
did on the game that demonstrates this competency. Be specific
about what you are claiming to know and be able to do.

I followed consistent coding standards writing clean, readable, and maintainable code throughout developing my contributions. I organized my code within dedicated folders with proper naming conventions as to make code functionality clear to my other team members working on this project. The code and structure of my implementations themselves are easy editable and usable, especially for when creating new characters within the game.

#### Technical Approach

For the reusable character scenes, I made a parent scene which all futures characters can simply inherit from without writing redundant code. The only thing that changes are the actual textures. This improves modularity as well as maintainability as a change for all MapCharacters can be done in one scene. All AnimationTree and AnimatedSprite2D within characters in the game including the PlayerCharacter and Enemies are consistent, easy to read, and understandable by all members of the project. I followed several standard coding practices to ensure these qualities:

- Abstraction: Breaking down complicated logic into several components with the use of helper functions.
- Simple Logic: The logic was kept simple and broken down into subcomponents which worked together to create the larger feature.
- Made code reusable so other team members could easily understand and use features I created.

#### Development and Iteration

My goal when implementing the animation to the base scene of the characters was trying to make transitions as straightforward as I could so it would be easier to debug. I initially tried creating individual characters for each enemy we had, but I realized there was redundancy. Since each character shared identical animation logic, I opted for a more reusable implementation where the base scene ```MapCharacter``` could be inherited to create a separate enemy. This allowed me to simplify the debugging process as a problem with how the animations transitioned between the characters were all in one place. This was the final design choice I made for the characters.

#### Testing and Evaluation

Verification of code correctness was based on playtesting and identifying how characters would behave after an interaction. Because my code was broken down into several parts, I could easily test the condition for each animation by changing ```_ready()```. This made debugging much easier and I could identify sources of problems much quicker.

### Your Contribution

I used AI to help debug some issues I had when trying to patch bugs that had occured while creating transition logic for the animations. All knowledge of AnimationPlayer and AnimationTrees were primarily learned from Exercise 1 and I reused similar transition logic to create my own implementation outlined in ```MapCharacter```. All animations sheets and sprite sheets were created by me using an online pixel art maker called [Pixilart](https://www.pixilart.com/).

#### Supporting Evidence

Include any additional evidence that would be useful in
assessing your claim that has not already been linked above.

- [Main Menu](https://github.com/Brycom-05/The-Sidus-Arc/commit/be5f07104ef094a4264364bda1fd413fe177e891) - Demonstration of writing clean code for the game menus.
- [MapCharacter](https://github.com/Brycom-05/The-Sidus-Arc/commit/9cc894fd7e4661cb2ad95b64b5f854b7430d018e) - Character scene implementation.


