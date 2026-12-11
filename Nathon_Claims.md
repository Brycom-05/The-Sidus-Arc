### Competency Claim: [Debugging and Testing] [Developed]

**GitHub Username:NathonLo**  
**Relevant Game System(s): Testing, Hand**  

#### Claim

What competency are you claiming? Briefly describe the work you
did on the game that demonstrates this competency. Be specific
about what you are claiming to know and be able to do.

I wrote a test script and made a test scene in order to test the implementation of the hand with an artificial deck of cards before the card effects were implemented. This also tested the interaction between the card from the hand and the discard pile and mana pool from the player. 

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

### Competency Claim: [Versioning and Team Development] [Developed]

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
