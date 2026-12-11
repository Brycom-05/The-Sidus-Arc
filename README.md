# The-Sidus-Arc

## Summary ##

You, the player, has been summoned by Enaria, a wizard with the power to cast spells with the use of his mana pool and deck of cards. Enaria has been tracking the Astral Syndicate, an organization lead by a villain called Vael, with the goal of using the upcoming comet, The Sidus Arc, to fuel a powerful spell and cause mass destruction to society as we know it. So, you help guide Enaria on an isometric hexagonal battlefield to get to the Astral Syndicate's hideout. In this turn-based tactical card strategy game, you utilize cards to help Enaria move and attack. With your power of foresight, you are able to see the intentions of enemies, in order exploit positioning and strategize how to take down the members of the Astral Syndicate. Do you have what it takes to save the world from Vael and the Astral Syndicate?

## Project Resources

[Web-playable version of your game.](https://bryanjocom.itch.io/the-sidus-arc)  
[Trailer](https://youtu.be/k9gVq172xl0)  
[Press Kit](https://impress.games/press-kit/the-sidus-arc-team/the-sidus-arc)  
[Proposal: make your own copy of the linked doc.](https://docs.google.com/document/d/1qwWCpMwKJGOLQ-rRJt8G8zisCa2XHFhv6zSWars0eWM/edit?usp=sharing)  

## Gameplay Explanation ##

**In this section, explain how the game should be played. Treat this as a manual within a game. Explaining the button mappings and the most optimal gameplay strategy is encouraged.**

When starting the game, select `START` to begin the game. Mouse1 can be used to move through the dialogue. From here, you will regenerate 2 mana per turn and can move up 1 one space for free. You have a collection of spells in your `Hand`. You can use the card by clicking on it, selecting cast, then selecting a tile. You can cancel casting by pressing `Esc`. You will receive 1 card per turn up to 5. Some cards do damage and some move you. The card will tell you.
For the first stage, just wait for the monsters to approach before casting spells where they will move to indicated by the blueish indication. The red outlines indicate where they will attack so you can move out of those as well.

On stage 2, the strategy is very similar. For stage 3, while dodging the attacks, destroy the 2 statues to bring the boss into the next phase. From here, just dodge and use spells directly on the boss. There are also summons from the boss, killing those first may make things easier.


**Add it here if you did work that should be factored into your grade but does not fit easily into the proscribed roles! Please include links to resources and descriptions of game-related material that does not fit into roles here.**

# External Code, Ideas, and Structure #

If your project contains code that: 1) your team did not write, and 2) does not fit cleanly into a role, please document it in this section. Please include the author of the code, where to find the code, and note which scripts, folders, or other files that comprise the external contribution. Additionally, include the license for the external code that permits you to use it. You do not need to include the license for code provided by the instruction team.

If you used tutorials or other intellectual guidance to create aspects of your project, include reference to that information as well.

[Drag and Dropping in Godot](https://www.google.com/search?q=how+to+make+something+draggable+in+godot&rlz=1C1VDKB_enUS1120US1120&oq=how+to+make+something+draggable+in+godot&gs_lcrp=EgZjaHJvbWUyBggAEEUYOTIICAEQABgWGB4yCAgCEAAYFhgeMg0IAxAAGIYDGIAEGIoFMg0IBBAAGIYDGIAEGIoFMg0IBRAAGIYDGIAEGIoFMg0IBhAAGIYDGIAEGIoFMgcIBxAAGO8FMgoICBAAGIAEGKIEMgoICRAAGIAEGKIE0gEINDc3NGowajeoAgCwAgA&sourceid=chrome&source=chrome.ob&ie=UTF-8#fpstate=ive&vld=cid:463ee837,vid:3ThOxFZcie0,st:0)
[Basic Tweening](https://www.youtube.com/watch?v=NB64GQX9mrw)

# Team Member Contributions

This section be repeated once for each team member. Each team member should provide their name and GitHub user information.

The general structure is 
```
## Team Member 1
### Main Role
    Brief explanation of the role and the scope of work.
### Sub-Role
    Brief explanation of the sub-role and the scope of work.
### Contributions outside of roles.
    Documentation for contributions to the project outside of the main and sub roles.
### Joint contributions.
    What did you do that was genuinely developed in a group fashion.

###Claim 1 [Area] [Level]
    See the template below.
###Claim 2 [Area] [Level]
    See the template below.
... 

Team Member 2
  ...
...
```



## Gabriel McKay
### Game Logic
I focused on game logic, but mostly on the general gameplay loops. I created a lot of the structures and objects for the start, and created the main loops of logic.
### Tutorial and Player Onboarding
I created a tutorial that the player can reference to see general information about the game.
### Contributions outside of roles
I did work created the camera, creating tile indicators(attack, move), some debugging around tile map offsets. I helped with the story of the game as well.
### Joint Contributions
No pair programming was done, but the story for the game was created jointly.
### Claims
[Gabriel McKay's Claims Here](./Gabriel_Claims.md)

## Wilson Chan
### Technical Artist
Responsible for overlooking the game's art design choices, theme, and how textures/animations respond to gameplay.
### User Experience
Lead the team's play testing, observing how new players interact with the game, and resolve any confusing parts.
### Contributions outside of roles
I created the quality of life controls such as the main menu, settings menu, as well as helping with the organizing of each level.
### Joint Contributions
No pair programming was done, but the story for the game was created jointly. In addition, parts of the User Interface design choices were collaborated with Noah responsible for User and Interface.
### Claims
[Wilson Chan's Claims Here](./Wilson_Claims.md)

## Bryan Jocom
### Technical Producer
I took charge of the initial game concepts and plans, and what the game should look like when finished. I am also responsible in checking what needs to be done and reminding people when to get their parts done, especially parts that are bottlenecks to the progress of other members. On top of that, I am also responsible in managing Git merge conflicts and inconsistencies between commits, such as when our spell animation script randomly disappeared between commits.
### AI and Behavior Designer
I focused on the behavior and decision-making systems of the enemy characters. I also developed the boss's phases and modes.
### Contributions outside of roles
I worked on integrating the gameplay systems coded by other members into a cohesive game, such as using the existing damage mechanics and integrating the existing spell and movement animations, card effects, tile targeting, and line-of-sight behavior.
### Joint Contributions
As mentioned, the damage mechanics, animations, and card effects scripts are all created by other members. My work is simply integrating them so instead of having disjointed pieces, they become one cohesive game. Other members also helped check commits before they are pushed.
### Claims
[Bryan Jocom's Claims Here](./Bryan_Claims.md)

## Nathon Lo
### Game Systems Programmer (Card Logic)
I focused on card logic and card effects, which is the core of our game. This includes implementing the database for our cards, the card hand, and actual effects of these cards in terms of interacting with characters and the map. Fixing merge conflicts. Started up the instructions for our card ideas document.
### Narrative Design
I wrote the initial drafts and sketches for the narrative direction of the game, though, I cannot take full credit as my teammates helped revise and implement the story into the game.
### Contributions outside of roles
I worked on some parts of the initial game systems, such as the mana pool and turn management. I contributed to some visuals in the game. This included labels on the cards, tile highlighting, and indications of damage.
### Joint Contributions
The story was written jointly, and we also invented card ideas jointly.
### Claims
[Nathon Lo's Claims Here](./Nathon_Claims.md)

## Noah Im
### UI and Input
I created pixel art for the map tiles, NPCs, boss, and cards. I also worked on how players click and interact with cards and how the game feels to play.
### Audio
I picked out background music for the main menu and each stage. I also worked on the sound effects for cards, movement, and button presses.
### Contributions outside my roles
I helped fix issues with the cutscenes and adjust the background zoom so the scene displayed properly.
### Joint contributions
As a team, we came up with ideas for the spells. I also worked with Wilson to design the UI and decide how players would use it.
### Claims
[Noah Im's Claims Here](./Noah_Claims.md)

## Guilherme Bragança
### Level and World Design
I mainly created/designed the level stage resource files and level manager framework to load up different tilesets and assets to generate the three main stages of our game.
### Game Feel
I focused mainly on smooth transitions and added fade-to-black transitions between cutscenes and levels to ease progression and hide level generation from the player.
### Contributions outside my roles
I designed the framework for cutscenes in Godot and built on the game's narrative ideas to construct a script for these cutscenes, as well as the integration of cutscenes into the game's progression.
### Joint contributions
The narrative ideas that I based the scripts on were created by the team.
### Claims
[Guilherme Bragança's Claims Here](./Guilherme_Claims.md)

# Template for Claims

The purpose of a competency claim is to demonstrate what you
know and what you are able to do as a gameplay programmer. 
The work you did, your reasoning about that work, and the
process by which you arrived at your implementation are all
of interest to the instruction team.

A good claim is grounded in the work you did over the course
of the project. Make liberal use of the history of your
repository. Links to earlier versions of your code, changes
between versions, discussions with your teammates, and the
resolution of issues are particularly useful. Don't make us
hunt through your repository to find evidence of your work.

You may use the same game system as the basis for multiple
competency claims as long as each claim demonstrates a
distinct competency.

The questions are meant to guide your writing; you do not need
to answer each one individually. Not all questions will be
relevant to all claims.

Be concise sand provide few well-explained technical decisions with
good supporting evidence.

```
### Competency Claim: [Name of Competency] [Level]

**GitHub Username:**  
**Relevant Game System(s):**  

#### Claim

What competency are you claiming? Briefly describe the work you
did on the game that demonstrates this competency. Be specific
about what you are claiming to know and be able to do.

#### Technical Approach

Describe the problem you were trying to solve and how you went
about solving it.

- What were the gameplay and technical considerations?
- What techniques, algorithms, data structures, or software
  design patterns did you make use of?
- Why did you choose this approach? What other approaches did
  you consider?
- How does your work fit into the other systems of the game?

Include links to the relevant portions of the codebase as part
of your explanation. Use links to specific lines of code,
functions, scenes, and resources where appropriate.

#### Development and Iteration

Describe the evolution of your work over the course of the
project. The final implementation is only part of what we are
interested in here. How did you arrive at it?

Some things worth discussing:

- Your initial approach to the problem.
- Problems you encountered and how you went about solving them.
- Changes to your implementation and the reasoning behind them.
- Approaches that did not work out.
- Changes made as a result of playtesting or feedback from
  your teammates.
- Refactoring and integration with other game systems.

Make liberal use of links to commits, comparisons between
commits, pull requests, issues, prototypes, and other artifacts
of your development process. Explain what is of interest in
each of the things you link to.

#### Testing and Evaluation

How do you know your implementation works? Does it accomplish
what you wanted it to from both a technical and a game design
perspective?

Include evidence of testing, debugging, and/or playtesting.
Discuss any interesting edge cases, shortcomings of your
implementation, or problems that remain unsolved.

### Your Contribution

Be clear about what work was yours, particularly when working
on a system with other members of your team.

Identify any significant use of existing code, engine
functionality, third-party libraries, tutorials, or generative
AI. What did you make use of and what did you have to figure
out or implement yourself?

#### Supporting Evidence

Include any additional evidence that would be useful in
assessing your claim that has not already been linked above.

- [Link] - Description of what this demonstrates.
- [Link] - Description of what this demonstrates.
- [Link] - Description of what this demonstrates.
```
