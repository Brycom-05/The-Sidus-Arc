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

I've learned how to create separate branches and merge them for development, the difference between local and origin, how to fix merge conflict signifiers, and creating and authorizing pull requests. I'm claiming that I now developed my understanding of git, and am capable of working with version control and in a team environment with it.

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

One of the problems we were trying to solve included how we could all be on the same page when making ideas for our cards. An idea that I had was standardizing the values that I needed from the cards, such as mana cost, attack or movement capabilities, and the range and/or amount of damage it does [^1].

In terms of version control, the team did try to split up our roles in such a way that we wouldn't be overlapping and stepping on each other's toes. We soon found out that it was bound to happen anyways. For instance, I would have to touch files related to the map and characters. One simple merge conflict consisted of varying initialized mana_pool values, as well as making TurnManager an object rather than a singleton.[^2]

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

1. [https://docs.google.com/document/d/1mMv0V8J8TFmfdU9ZJ9zcoqaNVrv_u4_H8Nma0qMSxVw/edit?usp=sharing] - Cards ideas
2.  [https://github.com/Brycom-05/The-Sidus-Arc/commit/695e60bada3ebb6092d01c228e33808589baa91b] - Fixing merge conflict signifiers in turn_manager.gd and map_characters.gd
- [Link] - Description of what this demonstrates.
