### Competency Claim: [Code Standards and Review] [Developed]

**GitHub Username:**  guilhermeluisbraganca  
**Relevant Game System(s):**  level manager, cutscenes, level data

#### Claim

I wrote understandable GDScript code using clearly defined variable names and structured my code in ways that are easy to follow along with for teammates to be able to collaborate and understand/use my code appropriately. I demonstrated this in level design files, as well as in the cutscene files primarily authored by me.

#### Technical Approach

I've split the level generation into different smaller, organized functions, such as start_level() and _run_level() to setup the starting stage and loop through all the stages, clear_level() to set the stage for the next level to be generated, and load_level() to load important stage and character information (mana, position, etc.) in each level, seen in [level_manager.gd](https://github.com/Brycom-05/The-Sidus-Arc/blob/14b26f4a2065678fc24751819c3668065cb80470/The%20Sidus%20Arc/Map/level_manager.gd). The levels themselves are resource files based on [level_data.gd](https://github.com/Brycom-05/The-Sidus-Arc/blob/14b26f4a2065678fc24751819c3668065cb80470/The%20Sidus%20Arc/Levels/level_data.gd) with exported fields that can be modified by myself or teammates to achieve the desired level structure.

#### Development and Iteration

When designing the cutscene framework, I started by making cutscenes one single frame (to indicate the entire cutscene), and later added the slide system so that cutscenes could display multiple slides that the player can click through. Thus, as I playtested, I realized that both for our team to test features and for players who have already played the game, it would be beneficial to include some form of skipping button that allows the player or tester to skip through the dialogue and avoid clicking through every slide [as seen here](https://github.com/Brycom-05/The-Sidus-Arc/blob/f5bdf18997dbe1d0378859397cb29ebe2c5454dd/The%20Sidus%20Arc/Cutscenes/cutscenes.gd). I added this feature (with a comment on how this was intended as a testing feature that could, or not, be removed after) and the team agreed to keep this feature as part of the game.

#### Testing and Evaluation

To test my implementation for level and cutscene frameworks, I played through the cutscenes (both by clicking through each slide and by utilizing the added skip button) and utilized a temporary "n" key press to skip through the boss fight without having to fight it, [seen here](https://github.com/Brycom-05/The-Sidus-Arc/blob/14b26f4a2065678fc24751819c3668065cb80470/The%20Sidus%20Arc/Map/level_manager.gd). The levels generated as they were supposed to, and the cutscenes (and respective frames) played in the right order, so this was considered a successful implementation.

### Your Contribution

All files in the Cutscenes and Levels folders were created by me and level_manager.gd had an initial skeleton that I helped fill out. While I cannot take credit for 100% of these files (primarily level_manager.gd, as the team ended up adding elements to level generation based on their assets and vision), everything I referenced above and every commit I created and uploaded via pull request is mine. AI was used to help debug some issues with accessing tileset tiles and with cutscene-to-level (and vice versa) transitions.

#### Supporting Evidence

- [PR 18](https://github.com/Brycom-05/The-Sidus-Arc/pull/18) - Pull request 18 (level generation and initial cutscene framework implementation)
- [PR 22](https://github.com/Brycom-05/The-Sidus-Arc/pull/22) - Pull request 22 (cutscene script dialogue and full framework implementation)



### Competency Claim: [Versioning and Team Development] [Developed]

**GitHub Username:**  guilhermeluisbraganca  
**Relevant Game System(s):**  level manager, cutscenes, level data  

#### Claim

I made use of branches, pull requests, and merge conflict resolution throughout my work to ensure that there were no mistakes uploaded to Github and that my work was easily identified and categorized in the repo.

#### Technical Approach

I chose to create my own folders for the majority of my work (Levels and Cutscenes), which helped ensure that there were no merge conflicts for the most part. I made use of commands like "git diff origin/main --stat" to check any difference between my current branch and main (to help make sure I didn't accidentally delete, overwrite, or ignore other teammates' content). I made frequent use of "git status" to check what I had to commit and ensure that I only committed the files I purposefully wanted to commit.

#### Development and Iteration

As it was my first time using git and github properly, [my first PR](https://github.com/Brycom-05/The-Sidus-Arc/pull/18) contained commits from other team members. Whilst this didn't produce any error or overwrite any of my teammates' work, it did create a more "confusing" PR, but I learned from my mistakes and [my second PR](https://github.com/Brycom-05/The-Sidus-Arc/pull/22) shows only the commits that I explicitly chose to include and created myself. There were also times when I was working on a certain file and a teammate happened to make a PR in the meantime that edited that file, so I was "forced" to look at the newly suggested work and compare it to mine, combining features to ensure that the code still worked the way it was intended to.

#### Testing and Evaluation

I made sure to frequently check "git status" and "git diff origin/main --stat" to make sure I was committing the correct files and that I didn't leave behind any work that I had done but not yet committed. I also made sure to run the Godot project after making any changes or pulling any changes, to make sure that systems were functional and to be able to better assess my direct impact on the project.

### Your Contribution

All files in the Cutscenes and Levels folders were created by me and level_manager.gd had an initial skeleton that I helped fill out. While I cannot take credit for 100% of these files (primarily level_manager.gd, as the team ended up adding elements to level generation based on their assets and vision), everything I referenced above and every commit I created and uploaded via pull request is mine. AI was used to help debug some issues with accessing tileset tiles and with cutscene-to-level (and vice versa) transitions.

#### Supporting Evidence

- [PR 18](https://github.com/Brycom-05/The-Sidus-Arc/pull/18) - Pull request 18 (level generation and initial cutscene framework implementation)
- [PR 22](https://github.com/Brycom-05/The-Sidus-Arc/pull/22) - Pull request 22 (cutscene script dialogue and full framework implementation)



### Competency Claim: [Interaction Design] [Mastered]

**GitHub Username:**  guilhermeluisbraganca  
**Relevant Game System(s):**  cutscene UI (overlay, character portraits, text boxes, cutscene slides, skip button, cutscene-cutscene and cutscene-level fading)

#### Claim

I designed the framework and layout of how cutscenes look and function in the game, making sure to revise where appropriate to create more visually pleasant and cohesive cutscene structures that do not interrupt the flow of the game or take the player out of the game.

#### Technical Approach

For cutscene design, I knew I wanted to create a dimming overlay that allowed players to still "see" the background, but to be able to focus on the cutscene itself [as shown here](https://github.com/Brycom-05/The-Sidus-Arc/blob/f5bdf18997dbe1d0378859397cb29ebe2c5454dd/The%20Sidus%20Arc/Cutscenes/cutscene_intro.tscn#L68-L76). As for the cutscene structure, it consists of two portraits (one for the main character and one for enemy characters) indicating who is speaking, a text box indicating what lines are being said, and ways of clicking through slides or fully skipping cutscenes, [as seen here](https://github.com/Brycom-05/The-Sidus-Arc/blob/f5bdf18997dbe1d0378859397cb29ebe2c5454dd/The%20Sidus%20Arc/Cutscenes/cutscene_before_level_1.tscn#L34-L77) and [here](https://github.com/Brycom-05/The-Sidus-Arc/blob/f5bdf18997dbe1d0378859397cb29ebe2c5454dd/The%20Sidus%20Arc/Cutscenes/cutscene_before_level_1.tscn#L92-L102). The overlay was designed to block mouse input so that players cannot interact with the world underneath the cutscenes whilst they are inside a cutscene. Additionally, cutscene layers were positioned at a "high" enough vertical layer position to avoid having elements of the game (like mana and health indicator UI) appearing over the cutscene rather than under, which is where they should appear.

#### Development and Iteration

I had considered other implementations of the cutscene structure initially, such as having both character portraits appearing at the same time (one on the left, one on the right) and dimming one when the other was speaking. I decided against this because I wanted to preserve some element of surprise in the cutscene structure and not immediately reveal who the main character was speaking to. This allowed for more unpredictability with the cutscene narrative and, to me, made the game feel more interesting and exciting to play (with regards to cutscenes specifically). Thus, I opted with showing only one portrait at a time (still keeping one on the left and one on the right for easier visual separation of speakers' identities). I also had not considered a skip button initially, but after testing and realizing it would take too long to skip through every slide manually, I chose to implement a skip button that allows both us (the creators and playtesters) and also players who have already experienced the cutscenes at least once (or who may not be interested in the narrative aspect of the story) to navigate the game more easily and not feel constrained to repeating the same events over and over again.

#### Testing and Evaluation

After conducting testing on the cutscene implementation, it was (subjectively) determined that having one speaker appear at a time was better for clarity and suspense (narrative-wise), so I chose to implement only one speaker portrait being visible at a time. There were also extensive checks of combinations of clicks, skip button presses, and other keys to ensure that there was no way that the player could "break" out of a cutscene and start affecting the world beneath them (or somehow skip to a future cutscene or future level by doing so). This was confirmed by me and by other teammates' playtests revealing no obvious issues with the cutscene implementation.

### Your Contribution

All files in the Cutscenes and Levels folders were created by me and level_manager.gd had an initial skeleton that I helped fill out. While I cannot take credit for 100% of these files (primarily level_manager.gd, as the team ended up adding elements to level generation based on their assets and vision), everything I referenced above and every commit I created and uploaded via pull request is mine. AI was used to help debug some issues with accessing tileset tiles and with cutscene-to-level (and vice versa) transitions.

#### Supporting Evidence

- [PR 18](https://github.com/Brycom-05/The-Sidus-Arc/pull/18) - Pull request 18 (level generation and initial cutscene framework implementation)
- [PR 22](https://github.com/Brycom-05/The-Sidus-Arc/pull/22) - Pull request 22 (cutscene script dialogue and full framework implementation)



### Competency Claim: [Engine Usage] [Mastered]

**GitHub Username:**  guilhermeluisbraganca  
**Relevant Game System(s):**  LevelData, LevelManager, cutscenes, TileSet

#### Claim

I made use of Godot's resource, scene, signal, canvas, and tilemap systems to generate levels and cutscenes that form the main structure of the game, comparing various possibilities for implementations along the way.

#### Technical Approach

I used various Godot elements to construct the level and cutscene frameworks. For each level's information, I used a class called LevelData (extending Resource) with various exported fields to be able to adjust level parameters with ease in Godot [shown here](https://github.com/Brycom-05/The-Sidus-Arc/blob/14b26f4a2065678fc24751819c3668065cb80470/The%20Sidus%20Arc/Levels/level_data.gd). These fields included PackedScenes, vectors, and arrays. For cutscenes, I experimented with CanvasLayers and was able to set the cutscene above the rest of the game to ensure full immersion into the cutscene and not mix it with the game's elements [seen here](https://github.com/Brycom-05/The-Sidus-Arc/blob/14b26f4a2065678fc24751819c3668065cb80470/The%20Sidus%20Arc/Map/level_manager.gd#L18). I also made use of signals like finished and level_completed so that levels and cutscenes could follow each other sequentially in the designated order [seen here](https://github.com/Brycom-05/The-Sidus-Arc/blob/14b26f4a2065678fc24751819c3668065cb80470/The%20Sidus%20Arc/Map/level_manager.gd#L6) and [here](https://github.com/Brycom-05/The-Sidus-Arc/blob/14b26f4a2065678fc24751819c3668065cb80470/The%20Sidus%20Arc/Cutscenes/cutscenes.gd#L3). Furthermore, I experimented with tweens to create the "fading to black" and "from black" effects between cutscenes. I considered various durations (mainly shorter) for this tween, but ultimately settled for 0.8s as this provided the smoothest (in my subjective opinion) transition between cutscenes [seen here](https://github.com/Brycom-05/The-Sidus-Arc/blob/14b26f4a2065678fc24751819c3668065cb80470/The%20Sidus%20Arc/Cutscenes/cutscenes.gd#L19-L32). This resulted in cutscenes that weren't super fast to transition or super slow to the point where it would ruin the immersion for the player. Lastly, I also used tilesets and referenced them in my code using their source id's to construct different levels based on the assets that were provided by my team.

#### Development and Iteration

Initially, I hardcoded the tile spawning to certain tiles depending on the level structure. Later, when I considered making level resource files, I moved this over to those, allowing each level resource to dictate what tileset it wished to use depending on which stage the player was at. I also encountered initial issues with tileset texture sizes and had to fix the region sizes to successfully access the right tiles to use for the level generation. Once this was fixed, I was then able to have each level's resource file control all aspects of the level that may differ from stage to stage.

#### Testing and Evaluation

I utilized a temporary n-key test feature where pressing 'n' would end the battle as if the player had fought and won. This allowed me to test cutscene starting as if the battle had occured and been fought normally (without needing to waste additional time playing the fight when this was not the main focus of my playtest at the time). Later, when the 'n' key testing was replaced by actual battle ending logic, I made sure that cutscenes still followed fights as they were intended to in order to ensure proper flow of the game logic.

### Your Contribution

All files in the Cutscenes and Levels folders were created by me and level_manager.gd had an initial skeleton that I helped fill out. While I cannot take credit for 100% of these files (primarily level_manager.gd, as the team ended up adding elements to level generation based on their assets and vision), everything I referenced above and every commit I created and uploaded via pull request is mine. AI was used to help debug some issues with accessing tileset tiles and with cutscene-to-level (and vice versa) transitions.

#### Supporting Evidence

- [PR 18](https://github.com/Brycom-05/The-Sidus-Arc/pull/18) - Pull request 18 (level generation and initial cutscene framework implementation)
- [PR 22](https://github.com/Brycom-05/The-Sidus-Arc/pull/22) - Pull request 22 (cutscene script dialogue and full framework implementation)