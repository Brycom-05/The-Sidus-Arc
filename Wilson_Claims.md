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






### Competency Claim: [Versioning and Team Development] [Developed]

**GitHub Username:**  
**Relevant Game System(s):**  

#### Claim

We organized weekly team meetings to ensure everyone understood what their contributions are and the expectations we had for completing this project on time. This allowed separation of tasks and prevented overlaps and conflicts over responsibility. I personally have been proactive when it came to our weekly meetings and we would inform each other of the progress we have made for the week, and keeping the development process smooth. As for our GitHub repo, I made sure to write consistent commit messages as to make my changes clearer, as well as regularly pushing large updates to separate labeled branches to maintain development history.

#### Technical Approach

I used Git version control while coordinating work between team members. I created individual branches to separate code logic and prevent serious conflicts which would make merging a nightmare. We each clearly divided tasks and communicated with one another about merge conflicts and resolving problems collaboratively as to not accidentally delete each other's work. We also created pull requests before merging and confirmed with one another before making final merges to keep everyone on the same page as well as letting them know to git fetch in order to keep their codebase updated with main.

#### Development and Iteration

Over the course of the project, our project manager Byran organized a clear outline of responsibilities as well as due dates so that our game will be finished before the due date. Communication was a big factor in our success and I would say we did a great job as a group being collaborative and open to each other's requests and updates. We made sure to stick to our weekly meeting as well as updating each other actively on Discord which helped a lot. 

#### Testing and Evaluation

Merging everyone's work into main was smooth with conflicts being minimal. Once again, our active communication is what enabled us to effectively accomplish the game we made. In addition, after large updates the group and I would create pull requests that we'd review so there were never any discrepancies with our final product. Overall, everything went smooth both in version control and working as a group.

### Your Contribution

Everything linked below is a list of my commits and examples of version control.

#### Supporting Evidence

- [MapCharacter](https://github.com/Brycom-05/The-Sidus-Arc/commit/9cc894fd7e4661cb2ad95b64b5f854b7430d018e) - Merging of MapCharacter scene described in previous competency claim.
- [Version Control](https://github.com/Brycom-05/The-Sidus-Arc/commit/ac0f5ac03010b6443ab2e19c9ac4fbd8ee050ef6) - Example of git fetch to keep my codebase updated with origin/main.
- [Main Menu](https://github.com/Brycom-05/The-Sidus-Arc/commit/be5f07104ef094a4264364bda1fd413fe177e891) - Commit of my main menu and commit messages.




### Competency Claim: [Design Context] [Developed]

**GitHub Username: wilsomc**  
**Relevant Game System(s): MapCharacter, Animations**  

#### Claim

The competency I am claiming is design context. Since our game featured a turn based attack system, I wanted the character to have animations. Given the time constraint of this project, I created simple animations for the character which make the attack sequences feel more alive. I designed a structured animation system to manage character animations and transitions consistently across different gameplay states. By separating animation behavior from combat logic, I aimed to make character animations reusable, easier to maintain, and responsive to gameplay events. This allowed animations such as idle and attack to be triggered based on character actions without binding visual behavior to the combat logic.

#### Technical Approach

Used Godot's built-in ```AnimationTree``` and ```AnimationPlayer``` nodes to implement the overall animations. I reworked our collaborative ```MapCharacter.gd``` script to dynamically manage character actions such as attacking, idle, and dying. In addition, I created a reusable ```MapCharacter.tscn``` scene which could be inherited to create new characters such as the ```PlayerCharacter``` and ```EnemyCharacter```. I chose this approach to centralize shared MapCharacter functionality, reduce code duplication, and ensure new characters could reuse existing animation logic while maintaining their own specialized behaviors (e.g Enemies having their own AI).

#### Development and Iteration

Initially, I used the AnimationTreeStateMachine to manage character animations, but encountered issues with animations repeating and transitioning incorrectly. I then opted for a programic solution where the ```MapCharacter.gd``` script was responsible for animation management by playback tracking and queued attacks. This worked much better and gave one source of truth for animation management that worked effectively.

#### Testing and Evaluation

The testing mainly came from testing and playing the game to see how they felt and if there were any noticeable bugs that had to be addressed. The animations work as intended as they smoothly transition from one state to another. This implementation satisfied its intended purpose where the animations provide a visual response for their actions and help inform what their actions did in the game.

### Your Contribution

Everything in the evidence below is stuff that I worked on. I used AI to help debug some issues I had when trying to patch bugs that had occured while creating transition logic for the animations. All knowledge of AnimationPlayer and AnimationTrees were primarily learned from Exercise 1 and I reused similar transition logic to create my own implementation outlined in ```MapCharacter```. All animations sheets and sprite sheets were created by me using an online pixel art maker called [Pixilart](https://www.pixilart.com/).

#### Supporting Evidence

- [MapCharacter Initial Version](https://github.com/Brycom-05/The-Sidus-Arc/commit/8f2e4e7262e28fa44ca4bed21fa7632c854a1de4) - Character scene implementation and foundational nodes.
- [MapCharacter](https://github.com/Brycom-05/The-Sidus-Arc/commit/9cc894fd7e4661cb2ad95b64b5f854b7430d018e) - Final animation implementation and MapCharacter scene.


### Competency Claim: [Evaluation and Iteration] [Developed]

**GitHub Username: wilsomc**  
**Relevant Game System(s): Animation Manager**  

#### Claim

I demonstrated my ability to evaluate gameplay systems through repeated testing, debugging, and refinement. I tested the reliability of my character animation system by testing and playing different character actions and identifying issues with animation playback, state transitions, and consecutive attacks.

#### Technical Approach

I evaluated my implementations by testing individual character behaviors and examining how they interacted with other gameplay systems. I focused on verifying that character animations and visual feedback behaved as expected under different gameplay conditions.

Animation testing and state management
- Tested character animations across different states, including idle, movement, attacking, and death.
- Evaluated animation transitions to ensure that characters returned to the appropriate state after completing an action.
- Used _current_animation to track animation playback and prevent unnecessary animation restarts.
- Implemented _pending_attacks to manage consecutive attacks without interrupting the current animation.
- Used the animation_finished signal to evaluate when an attack had completed and trigger the appropriate subsequent animation.
- Verified animation priority through _update_animation(), ensuring that death took priority over attacking, attacking over movement, and movement over idle.

#### Development and Iteration

Throughout development, I tried several different implementations, some of which did not work and had me refine my implementation before I finally landed on a program animation state manager solution. As explained in the previous competency claim for Design Systems, there were many bugs that I had to address and test for how well it worked during gameplay. The main issue was after a single attack, the attack animation would loop continuously or forever remain stuck in the idle animation. After investigating the animation transition logic and making the change to ```MapCharacter.gd```, was I able to find a working and final iteration of the animation. 

#### Testing and Evaluation

I evaluated the final implementation by checking whether character functionality met its intended gameplay and technical requirements. This was mainly through extensive gameplay testing and testing of many possible scenarios. In such, I verified that idle, attack, and death animations corresponded to the character's current state. I also tested consecutive attacks to ensure that queued animations played without unnecessarily interrupting the current attack. Lastly, I made sure that characters returned to idle animations after completing an attack and that at death, its state remained on "dead."

### Your Contribution

Everything in the evidence below is stuff that I worked on. I used AI to help debug some issues I had when trying to patch bugs that had occured while creating transition logic for the animations. All knowledge of AnimationPlayer and AnimationTrees were primarily learned from Exercise 1 and I reused similar transition logic to create my own implementation outlined in ```MapCharacter```. All animations sheets and sprite sheets were created by me using an online pixel art maker called [Pixilart](https://www.pixilart.com/).

#### Supporting Evidence

Include any additional evidence that would be useful in
assessing your claim that has not already been linked above.

- [MapCharacter](https://github.com/Brycom-05/The-Sidus-Arc/commit/9cc894fd7e4661cb2ad95b64b5f854b7430d018e) - Final animation implementation and MapCharacter scene.
- [Demo](https://drive.google.com/file/d/1GOKqhT1cmG0u5Dd_I_L1A_h18Q7fi55t/view?usp=sharing) - Gameplay test, video demonstrating intended behavior.
