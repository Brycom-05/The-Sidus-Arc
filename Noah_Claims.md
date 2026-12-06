### Claim 1 [Debugging and Testing] [Mastery]

**GitHub Username** `noahim03`

**Relevant game systems** Startup, hex map generation, and level resources

#### Claim
I investigated a startup failure after pulling main and used the same launch before and after the fix to verify the cause. The error log listed several scripts that failed to compile, so I traced those failures back to the first map error. After the game could start again, I checked that it could load and advance through its stages.

#### Technical Approach
A useful error in Godot's output was an undeclared _tile_outlines reference in hex_map.gd. The log also pointed to missing _outline_canvas_scale and _outline_segments variables in the same script. The card and battle scripts reported dependency errors later in the log. Since those systems use the hex map for targeting and movement, a parser error in the map script could prevent the root scene from loading.

I checked the remaining references against the tile-offset merge. The merge removed the state used to draw the dynamic borders, but _process() still checked whether the camera scale had changed so it could redraw them. The drawing and rebuilding methods also depended on that state, and generate_map() still called the rebuild method. I removed the remaining outline code and its call from map generation that kept the team's decision to remove the borders and left the existing tile placement and obstacle generation in place.

#### Development and Iteration
I found a parser failure, I looked at a separate warning for level_3.tres. Its resource entry still had an outdated UID for the Stage 3 snake texture. Godot could load the texture using its file path, which explained why the log reported a warning for the texture and a compile error for the map script. I updated the UID to match the imported texture and kept both corrections in one two-file patch. That made it easier to compare the broken revision with the fix without bringing in unrelated stage changes.

#### Testing and Evaluation
From the Godot project directory, I ran godot --headless --import and then godot --headless --quit-after 15. The import registered the project's resources and the launch exercised the usual startup scene without opening the editor. I used the same sequence on the broken revision and again after applying the two-file patch.
- Before the fix: Godot reported the undeclared outline variables, followed by compile errors in scripts that depended on the map. The log also showed the outdated Stage 3 texture UID.
- After the fix: The same launch ran without the GDScript errors or the texture UID warning.
- Progression check: A separate headless run exercised the menu and loaded all three stages. The log showed a first turn starting in each stage and ended with zero failed checks.

The short launch let me verify the startup repair quickly. The progression check covered what happened after startup, when the game generated new maps and loaded later stage resources. 

#### Your Contribution
I took responsibility for the startup repair and brought it into main through the team's pull request workflow. I used AI to help trace the errors, prepare the patch, and run the Godot checks. The original map and level systems were shared team work.

#### Supporting Evidence
- The merge that removed the dynamic borders shows the starting point for reproducing the failure. [PR #42](https://github.com/Brycom-05/The-Sidus-Arc/pull/42)
- The broken revision still references the removed outline state in the redraw methods and in map generation. [References in the broken revision](https://github.com/Brycom-05/The-Sidus-Arc/blob/7ba04407769948fae92788b939026c7274dc57e6/The%20Sidus%20Arc/Map/hex_map.gd#L67-L124)
- The two-file fix removes the leftover outline code and updates the Stage 3 snake texture UID. [Startup fix commit](https://github.com/Brycom-05/The-Sidus-Arc/commit/d5eb6b09819967a16594d3d7e53aa44add595e4a)
- The repair went through a follow-up PR so the team could inspect the two-file fix. [PR #44](https://github.com/Brycom-05/The-Sidus-Arc/pull/44)

### Claim 2 [Code Standards and Review] [Developed]

**GitHub Username** `noahim03`

**Relevant game systems** Main menu settings, battle settings, and spell audio

#### Claim
I made the audio code easier to maintain by giving the main menu and battle settings one way to read and change volume. I also added spell sounds to the card. I then kept the new playback logic in a shared helper so teammates could review where each sound starts and see that the existing movement and damage rules still apply.

#### Technical Approach
Both settings screens use MasterVolume to convert slider values to decibels and mute the game at zero. The battle panel loads the current value with set_value_no_signal() so opening it leaves the volume alone. I stored spell clips in the card database and used one playback helper for attack and movement effects. The helper skips playback if the clip or audio player is missing. To change Dash's sound, a teammate only needs to edit its card entry.

#### Development and Iteration

When I added battle settings, I moved the volume conversion and mute logic out of the main menu and into MasterVolume so both screens could use it. I also added spell playback after the existing validity checks, which kept defeated casters and blocked Dashes silent and preserved Bryan's damage timing.

#### Testing and Evaluation
Headless tests confirmed that the battle slider muted and restored sound in all three stages and that the main menu showed the same value. The spell test verified the clips for all five cards, confirmed that planning and an invalid Dash stayed silent, and checked that Dash, Wind Blast, and Ice Blast finished playing before the next turn. Judging the sound mix still requires listening in-game.

#### Your Contribution
I contributed the shared volume helper, battle settings, and spell playback changes. I reused Godot's AudioServer and AudioStreamPlayer and the team's existing card-effect classes. Bryan handled the earlier integration of projectile animation with damage calculation. I used AI to help verify the settings and audio behavior with headless checks.

#### Supporting Evidence

- [Earlier main-menu settings implementation](https://github.com/Brycom-05/The-Sidus-Arc/commit/55a1d51ca2be452ab9188c1d4fc9ee71c3d3d9ed)
- [Shared volume conversion and mute handling](https://github.com/Brycom-05/The-Sidus-Arc/blob/6492e6992c6812de4b75cd2a5e5d39e9bee775f7/The%20Sidus%20Arc/Audio/master_volume.gd#L4-L15)
- [Bryan's notes on integrating projectile animation and damage](https://github.com/Brycom-05/The-Sidus-Arc/blob/6492e6992c6812de4b75cd2a5e5d39e9bee775f7/Bryan_Claims.md#L109-L115)
- [Combat audio changes in PR #46](https://github.com/Brycom-05/The-Sidus-Arc/pull/46/files)

### Claim 3 [Version and Team Development] [Mastery]

**GitHub Username** `noahim03`

**Relevant game systems** Character scenes and animations, map, and level progression

#### Claim
I used Git branches and pull requests to integrate my stage updates with Wilson's character work. When the branches conflicted in shared map and character code, I resolved the merge on character and checked that both sets of changes worked together before the branch went into main.

#### Technical Approach
I developed the Stage 2 and Stage 3 updates on Audio while Wilson built character scenes and animations on character. Our team used weekly meetings and Discord to coordinate responsibilities and deadlines. We used GitHub pull requests to share changes going into main. Combining the work on character gave us a branch where we could check the integrated level loading before merging it into the shared game.

Git reported conflicts in five files. One happened because character had moved map_character.gd into Characters/Scripts while Audio still had edits at the old path. I kept the new script structure and combined the parts that each stage needed in the level manager. Stage 1 still loaded the scene-based player and animated wolves. Stage 2 used the magma enemy data from Audio, and Stage 3 kept the boss and ward setup.

#### Development and Iteration
I merged Audio` into character and recorded the conflict resolution in a merge commit. After that, I adjusted the menu entry points and committed the stage backgrounds and player alignment changes. Wilson merged the combined branch into main through PR #45.

#### Testing and Evaluation
The post-merge smoke test checked that Stage 1 wolves could attack with their animation, Stage 2 spawned magma monsters and kept rock tiles blocked, and Stage 3 spawned the boss and two wards. It also verified that destroying both wards removed the boss's damage protection. The run reported zero failed checks.

#### Your Contribution
I brought the stage changes over from Audio and resolved conflicts in the shared scripts. I also worked with Wilson to contribute to the character scenes and animations. I used Cursor(Grok Build now) to help resolve merge conflicts we faced.

#### Supporting Evidence
- [Stage changes on Audio in PR #43](https://github.com/Brycom-05/The-Sidus-Arc/pull/43)
- [Audio-to-character merge commit and conflict list](https://github.com/Brycom-05/The-Sidus-Arc/commit/8df770615bc16944fa9bfce0bf9ebc574e24459a)
- [Combined character and stage work merged into main in PR #45](https://github.com/Brycom-05/The-Sidus-Arc/pull/45)
