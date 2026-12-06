# Competency Claim: Code Standards and Review — Developed

**GitHub Username:** [@Brycom-05](https://github.com/Brycom-05)

**Relevant Game System(s):** Enemy AI, Boss Behavior, Card Capabilities, Card Effects, Combat Resolution

#### Claim

I can write and maintain understandable gameplay code and examine existing implementations for correctness, compatibility, and maintainability. I demonstrated this while developing the enemy AI and boss behavior systems, where I needed to keep decision-making, movement, targeting, and damage calculations organized while interacting with the rest of the game.

I made use of typed GDScript variables and function signatures, named constants, enums, and smaller helper functions to keep the behavior systems understandable. I also used comments to explain gameplay constraints and non-obvious implementation decisions.

An important part of my approach was reviewing changes against existing gameplay rules rather than treating a feature as complete simply because its new functionality worked.

#### Technical Approach

One example is the boss behavior implementation in [`boss_character.gd`](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Characters/Scripts/boss_character.gd).

The boss has multiple interacting states, including its initial Ward Crystal phase, stagger period, and second phase with three rotating stances. Rather than implementing all behavior in one large decision function, I separated the logic into methods such as `pick_move()`, `get_damage_after_defenses()`, `_queue_reposition_for_firing_lane()`, and `_set_boss_stance()`.

I also used an enum to represent the three boss stances:

- `ARCANE_GUARD`
- `CHANNELING`
- `EXPOSED`

This makes the boss's current behavior explicit and avoids relying on unexplained numerical state values throughout the code. Named constants define values such as damage multipliers, attack intervals, health, and stance duration so that balance-related changes can be made without searching through unrelated logic.

For pathfinding, I used breadth-first search with a frontier, a visited dictionary, and a previous-node dictionary. This separates path discovery from path reconstruction and makes it easier to understand how the boss chooses its next movement.

Another example is the separation between [`attack_capability.gd`](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Cards/CardCapabilities/attack_capability.gd) and [`damage_effect.gd`](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Cards/CardEffects/damage_effect.gd). The attack capability determines which cells are affected and constructs the corresponding effect. The damage effect handles applying damage to characters occupying those cells.

This separation is important because card targeting and damage resolution have different responsibilities. It also allows the same damage-resolution system to support single-target attacks, area attacks, and attacks with conditional bonuses.

#### Development and Iteration

My initial implementation established the first two stages and basic enemy AI. At that point, the boss encounter still needed significant development.

I then expanded the enemy behavior and boss implementation through [PR #37: Enemy AI](https://github.com/Brycom-05/The-Sidus-Arc/pull/37). This included replacing the earlier simplistic enemy decision-making with more deliberate attack selection and pathfinding, as well as introducing the boss's multi-phase behavior.

I continued developing the encounter in [Update Boss Battle](https://github.com/Brycom-05/The-Sidus-Arc/commit/ed319d6e7fe2e2410d5d330855cb9d0bfac4263c), which introduced the boss's phases and three different Phase II stances.

Later, I encountered integration issues when changes to card effects and animations needed to coexist. In [PR #38: Fix merge issue](https://github.com/Brycom-05/The-Sidus-Arc/pull/38), I resolved conflicts and maintained the separate per-cell damage, center-target, and adjacent-bonus behavior.

I subsequently worked on [PR #39: Attack animation readdition](https://github.com/Brycom-05/The-Sidus-Arc/pull/39), which reintroduced the relevant animation functionality while preserving the damage-effect structure.

These changes required me to consider not only whether each script worked independently, but also whether its interfaces and assumptions remained compatible with the other gameplay systems.

#### Testing and Evaluation

I evaluated the implementation by examining how the systems interact and checking important edge cases.

For enemy AI, relevant cases include:
- The player is outside attack range.
- The player is in range but blocked by a mountain.
- An enemy cannot find a valid movement destination.
- Multiple possible attack or movement targets exist.

For boss behavior, important cases include:
- The Ward Crystals are still alive.
- The last Ward Crystal is destroyed.
- The boss transitions through its stagger period.
- The boss changes between defensive, area-attack, and vulnerable stances.
- A boss movement destination is blocked or unavailable.

For damage resolution, I paid particular attention to preserving per-cell damage values, area-attack centers, and conditional bonuses when modifying the effect system.

The implementation and its changes can be inspected in the linked source files and pull requests. The repository history provides development evidence, but it does not include a comprehensive automated test report or formal code-review discussion. I should supplement this section with specific Godot playtesting observations before submission.

#### Your Contribution

I implemented and maintained the enemy decision-making and boss behavior logic, including the organization of behavior into separate methods, state definitions, pathfinding, and combat-resolution integration.

I also handled integration changes that required preserving existing gameplay behavior while modifying card-effect functionality.

I used existing Godot functionality such as `Array`, `Dictionary`, signals, tweens, and typed GDScript. The AI decision-making and pathfinding logic was implemented specifically for our game rather than relying on a third-party AI framework.

The original spell-animation implementation was contributed by Noah (`noahim03`); I worked on its subsequent integration and compatibility with the existing combat systems.

#### Supporting Evidence

- [PR #37 — Enemy AI](https://github.com/Brycom-05/The-Sidus-Arc/pull/37) — Enemy decision-making, boss behavior, and combat-system changes.
- [Boss implementation](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Characters/Scripts/boss_character.gd) — Demonstrates state organization, helper methods, and behavior logic.
- [Enemy implementation](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Characters/Scripts/enemy_character.gd) — Demonstrates enemy action selection and pathfinding.
- [PR #38 — Fix merge issue](https://github.com/Brycom-05/The-Sidus-Arc/pull/38) — Demonstrates compatibility fixes and preservation of damage behavior.

---

# Competency Claim: Versioning and Team Development — Developed

**GitHub Username:** [@Brycom-05](https://github.com/Brycom-05)

**Relevant Game System(s):** Enemy AI, Boss Encounter, Card Effects, Combat Animation Integration

#### Claim

I can use Git and a structured branch-and-pull-request workflow to develop features independently, integrate changes from other team members, and resolve conflicts while maintaining the functionality of the existing project.

I demonstrated this by developing the enemy AI and boss encounter changes in a separate development branch, integrating those changes into the main project, and subsequently addressing compatibility issues involving card effects and combat animations.

I learned to treat integration as more than simply merging code. It requires understanding what each change is supposed to accomplish and checking that combining changes does not remove or alter existing gameplay functionality unintentionally.

#### Technical Approach

I used Git branches and pull requests to separate feature development from the main project.

For example, my enemy AI work was submitted through [PR #37](https://github.com/Brycom-05/The-Sidus-Arc/pull/37). This kept the AI and boss encounter changes grouped together so that the related scripts could be integrated as a cohesive feature.

Afterward, integration issues required additional work. [PR #38](https://github.com/Brycom-05/The-Sidus-Arc/pull/38) addressed merge compatibility problems involving card capabilities, damage effects, and other gameplay systems.

A particularly important example was the interaction between animation and damage logic. The original animation contribution by Noah introduced asynchronous effects and visual feedback. Other changes to the damage system introduced per-cell damage values, area-attack center tracking, and adjacent damage bonuses.

These systems could not simply overwrite one another. The animation needed to happen around the existing damage calculation rather than replace it.

I addressed this through the subsequent integration in [PR #39](https://github.com/Brycom-05/The-Sidus-Arc/pull/39), which reintroduced the relevant animation behavior while maintaining the damage-effect data and calculations.

#### Development and Iteration

My workflow evolved through several stages:

1. **Initial implementation:** I developed the basic AI and stage functionality, then expanded the enemy and boss behavior systems.
2. **Feature integration:** I used PR #37 to integrate the enemy AI and associated encounter functionality.
3. **Merge repair:** I addressed compatibility issues in PR #38, particularly around card capabilities and damage-effect behavior.
4. **Selective re-integration:** I worked on restoring the relevant combat-animation functionality in PR #39 without bringing back unrelated changes.

This process taught me to compare the responsibilities of modified scripts before accepting a merge. A change to a shared script such as `damage_effect.gd` can affect multiple cards and characters, so I needed to understand its existing interface before integrating additional functionality.

I also learned to distinguish between a change that should be accepted wholesale and one that should be selectively integrated. This was particularly important for the animation work, where I wanted to retain projectile and impact animations without introducing unrelated card-hand or camera behavior.

#### Testing and Evaluation

I evaluated integration by checking whether the merged code retained the expected responsibilities of each system.

Examples include:

- Attack targeting still produces the correct affected cells.
- Area attacks preserve their chosen center tile.
- Per-cell damage values remain available after animation changes.
- Adjacent damage bonuses are evaluated at the appropriate point in effect resolution.
- Movement effects remain compatible with the battle-resolution sequence.
- The battle controller waits for asynchronous effects before proceeding.

The pull-request history provides evidence of these integration stages and the problems addressed.

I have not documented a formal Agile schedule, sprint record, or comprehensive CI test report in the evidence collected for these claims. My evidence for this competency is primarily the actual Git workflow, feature branches, pull requests, and merge-resolution work.

#### Your Contribution

I personally developed the enemy AI and boss encounter changes and participated in the integration and merge-resolution process.

I also worked on selectively integrating animation functionality while preserving existing gameplay behavior. This should be distinguished from Noah's authorship of the original animation implementation.

I used GitHub branches, commits, pull requests, and source comparisons to coordinate the changes. GitHub was the team's version-control and collaboration platform.

#### Supporting Evidence

- [PR #37 — Enemy AI](https://github.com/Brycom-05/The-Sidus-Arc/pull/37) — Demonstrates feature-branch development and integration.
- [PR #38 — Fix merge issue](https://github.com/Brycom-05/The-Sidus-Arc/pull/38) — Demonstrates resolving compatibility problems.
- [PR #39 — Attack animation readdition](https://github.com/Brycom-05/The-Sidus-Arc/pull/39) — Demonstrates selective integration of another contribution.
- [Original animation commit by Noah](https://github.com/Brycom-05/The-Sidus-Arc/commit/1aec5b98a959196bbb787b2b5b6c690a041ea913) — Provides the original implementation against which the later integration can be compared.

---

# Competency Claim: Interaction Design — Developed

**GitHub Username:** [@Brycom-05](https://github.com/Brycom-05)

**Relevant Game System(s):** Enemy Telegraphs, Hex-Grid Targeting, Player Action Indicators, Boss Stance Feedback, Free Step

#### Claim

I can design and implement understandable game interactions through visual indicators, controls, timing, and feedback.

For The Sidus Arc, I worked on making the tactical information available to the player easier to interpret. Since the game revolves around planning actions before they resolve, players need to understand where enemies intend to move, which tiles are dangerous, and what their own planned actions will affect.

I contributed to the interaction systems that communicate this information through tile highlights, action indicators, boss stance feedback, and targeting behavior.

#### Technical Approach

A significant part of the game's interaction design is its hex-grid indicator system.

The [`hex_map.gd`](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Map/hex_map.gd) script manages visual overlays for player actions. Planned movement destinations are represented with blue indicators, while attack effects are represented with red tiles. The system also displays badges to distinguish movement actions and show how many queued attacks affect a tile.

This is particularly useful when the player queues multiple effects. Instead of requiring the player to remember all their selected targets, the map provides a visual representation of the planned actions.

I also worked on the targeting logic in [`targeting_controller.gd`](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Map/targeting_controller.gd). It validates potential targets, updates the hover indicator, and distinguishes valid and invalid selections.

The targeting system uses different visual feedback for movement and attacks. For example, valid movement tiles are highlighted differently from invalid tiles, allowing the player to determine whether a selected destination is legal before committing the action.

Another important interaction is Free Step. It allows the player to move one adjacent hex once per turn without playing a movement card. Its targeting system checks legal destinations before allowing the player to commit the action.

I also considered how the boss communicates its changing behavior. Its different stances use distinct visual colors and floating messages to explain the active mechanic. For example, Channeling announces Soul Brand and communicates that the player needs to move at least two hexes to escape its marked area.

#### Development and Iteration

The game's interaction system evolved alongside its combat mechanics.

Initially, the central interaction was selecting a card, selecting a target tile, and resolving the action. As the game developed more complicated encounters, we needed more information to be communicated before players committed to actions.

I worked on visual indicators that made planned movement and attack destinations visible. This became especially important once enemies began committing to actions during the reveal phase.

I also developed the targeting behavior for Free Step so that it could work independently of card selection without interfering with normal card targeting. The implementation checks whether a valid destination exists before activating the selection state.

The boss encounter introduced another interaction challenge: players needed to understand the significance of the boss's stance changes. The stance color and floating-text feedback provide immediate information, while the stance description explains the rules associated with the current state.

The result is a system where visual information is connected directly to the underlying gameplay state rather than being purely decorative.

#### Testing and Evaluation

I considered the interaction successful when the player could interpret the information necessary to make a decision without needing to inspect the game logic.

Important cases include:

- The player can distinguish movement destinations from attack tiles.
- An invalid target does not accidentally commit a card.
- The player can cancel an active targeting action.
- Free Step cannot be used more than once per turn.
- The player can identify the boss's current stance and understand its associated attack pattern.
- Queued actions remain visible while the player is planning.

The corresponding behavior is implemented in `hex_map.gd`, `targeting_controller.gd`, and `player_state_machine.gd`.

One remaining design consideration is visual readability when several indicators overlap on a small group of hexes. Additional playtesting would help determine whether the overlays and badges remain clear in more crowded encounters.

#### Your Contribution

My work included implementing and integrating the targeting and behavior-related visual feedback, including the player-action indicators, Free Step targeting, and boss stance communication.

I used Godot's drawing functionality, `Node2D`, `Dictionary`, signals, and UI controls to connect gameplay state with visual feedback.

I also worked on ensuring that the interaction system reflected actual gameplay rules. For instance, a destination is not shown as a valid movement choice simply because it is nearby; it must also pass the map's placement checks.

#### Supporting Evidence

- [Hex map indicators and line-of-sight](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Map/hex_map.gd#L264-L390) — Demonstrates tile-based information and player action indicators.
- [Targeting controller](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Map/targeting_controller.gd#L38-L183) — Demonstrates targeting, hover feedback, and Free Step interactions.
- [Player state machine](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/UI/player_state_machine.gd#L22-L35) — Demonstrates the state management behind Free Step.
- [Boss behavior and stance feedback](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Characters/Scripts/boss_character.gd#L72-L260) — Demonstrates stance-specific visual and combat feedback.

---

# Competency Claim: Interaction Loops — Developed

**GitHub Username:** [@Brycom-05](https://github.com/Brycom-05)

**Relevant Game System(s):** Turn Management, Enemy AI, Player Planning, Free Step, Combat Resolution, Boss Stances

#### Claim

I can implement and reason about repeated gameplay cycles where player actions produce system responses, which then create new decisions for the player.

The primary interaction loop in The Sidus Arc is the turn-based combat cycle. Enemies select and reveal their intended actions, the player responds by choosing cards or movement actions, and the game resolves the planned actions before beginning another turn.

I worked on the enemy behavior and boss encounter systems that make these cycles meaningful. In particular, I implemented enemy decisions that depend on the player's location and developed boss attacks that require the player to respond differently depending on the current stance.

#### Technical Approach

The main turn cycle is coordinated by [`battle_controller.gd`](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Game/battle_controller.gd).

The battle controller separates the game into several phases:

1. Begin the turn and refresh the relevant character state.
2. Reveal enemy intentions.
3. Allow the player to plan actions.
4. Resolve movement effects.
5. Resolve attacks and other effects.
6. Check for victory or defeat and proceed to the next turn.

The distinction between planning and resolution is important. Enemies can commit to their actions before the player selects their response, allowing the player to use positioning and movement strategically.

I implemented enemy action selection in [`enemy_character.gd`](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Characters/Scripts/enemy_character.gd). Enemies prioritize attacking when the player is within their available range. Otherwise, they search for a path toward the player and select a movement action when possible.

For pathfinding, I used breadth-first search to find a route toward an adjacent tile. If a movement card is available, the enemy chooses a valid destination farther along that route rather than simply moving one tile at a time.

The resolution system also prioritizes movement before damage. This allows the player to dodge an attack by moving away from its intended target before the damage effect is applied.

Free Step is another part of this interaction loop. It provides a limited movement option once per turn, which the player can use alongside their cards. Its availability resets at the start of the next player turn.

The boss encounter creates additional interaction loops through its three Phase II stances:

- Arcane Guard encourages the player to account for increased boss defense.
- Channeling marks an area with Soul Brand, encouraging movement of at least two hexes.
- Exposed creates an opportunity to deal increased damage while requiring the player to respond to Arcane Sweep.

Each stance remains active for two committed boss attacks, giving the player time to recognize the pattern and plan a response.

#### Development and Iteration

My initial work established basic AI and the first two stages. I then expanded the enemy behavior so that enemies would make decisions based on the player's position rather than choosing arbitrary actions.

I applied this same idea to the boss. Rather than treating the boss as an ordinary enemy with more health, I designed a separate behavior structure with multiple phases, stances, and attack patterns.

One important design consideration was the relationship between movement and damage. If attacks resolved before movement, the player would lose the opportunity to dodge telegraphed attacks. Therefore, the battle controller gathers movement effects first and resolves them before the remaining effects.

The boss's Channeling stance was also designed around the player's available movement options. Since Free Step only moves one adjacent hex, it cannot independently escape a radius-one attack. This encourages the player to consider whether to save a movement card for the next turn.

These decisions connect individual mechanics to the broader repeated combat loop.

#### Testing and Evaluation

I evaluated the interaction loop by considering whether the player and enemies could complete their actions in the correct order and whether the resulting state created a meaningful next decision.

Important scenarios include:

- An enemy approaches when the player is out of range.
- An enemy attacks when the player becomes a valid target.
- A player moves away from a telegraphed attack before damage resolves.
- Free Step is available at the beginning of a turn but unavailable after being consumed.
- The boss changes stance after the appropriate number of committed attacks.
- The game checks victory and defeat after the effects have resolved.

The implementation can be inspected in the battle controller, enemy behavior, boss behavior, and player state machine. The repository history documents the implementation, but I don't have a formal automated test report to cite.

#### Your Contribution

I developed the enemy decision-making and boss behavior systems and worked on integrating them with the existing turn-management architecture.

I also implemented the relevant behavior for Free Step and contributed to the changes that ensure player movement can respond to enemy intentions.

The turn structure itself interacts with several systems developed across the team, so my contribution was primarily in the AI decisions, boss behavior, and the integration of those decisions with the combat cycle.

#### Supporting Evidence

- [Battle controller](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Game/battle_controller.gd#L34-L168) — Demonstrates the complete turn cycle and movement-first effect resolution.
- [Enemy AI](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Characters/Scripts/enemy_character.gd#L35-L135) — Demonstrates enemy action selection and pathfinding.
- [Boss behavior](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Characters/Scripts/boss_character.gd#L108-L260) — Demonstrates stance-specific behavior and attack cycles.
- [Free Step state management](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/UI/player_state_machine.gd#L22-L35) — Demonstrates how the once-per-turn movement action is managed.

---

# Competency Claim: Evaluation and Iteration — Developed

**GitHub Username:** [@Brycom-05](https://github.com/Brycom-05)

**Relevant Game System(s):** Enemy AI, Boss Encounter, Pathfinding, Combat Balance, Combat Resolution

#### Claim

I can evaluate gameplay systems, identify behavior or interaction problems, and modify an implementation to address them while preserving the rest of the game.

I demonstrated this by iterating on enemy AI and the final boss encounter. Rather than treating the first working implementation as finished, I considered situations where enemies could make poor decisions, the boss could become blocked by terrain, or players might not have enough information to respond to boss mechanics.

I then adjusted the behavior and supporting systems to make the encounters more predictable, understandable, and tactically engaging.

#### Technical Approach

One of the main problems I addressed was enemy decision-making.

The base implementation just chooses a card to play at random. This didn't provide the level of intentional behavior needed for enemies to feel like they were responding to the player.

I changed the enemy AI so that it prioritizes attacks when the player is within range. Otherwise, it searches for a path toward the player and selects an appropriate movement destination.

I used breadth-first search because the map is a grid of connected hexagonal tiles and the enemy needs to find a short route through valid neighboring cells.

The algorithm uses:
- A frontier containing cells still to explore.
- A visited dictionary to avoid revisiting cells.
- A previous dictionary to reconstruct the path.

I also addressed an issue with boss positioning. A boss that is outside attack range or has no line of sight should attempt to reposition rather than repeatedly remain in an ineffective location.

The boss uses breadth-first search to locate the nearest reachable position that satisfies both its attack-range and line-of-sight requirements. It then queues the first movement step and reevaluates its position on a later turn.

This is preferable to choosing a random neighboring tile because the movement is directly connected to the boss's goal of obtaining a valid firing lane.

Another part of the iteration involved boss encounter pacing. I used committed attacks rather than simply counting turns when advancing attack patterns and stances. This prevents the stance and summon cadence from advancing just because the boss needed to approach the player.

I also introduced a maximum of two living summoned minions to prevent unlimited summoning from overwhelming the battlefield.

#### Development and Iteration

My work progressed through several significant iterations.

**Initial AI and stage implementation**

In [Stage Implementation + Basic AI](https://github.com/Brycom-05/The-Sidus-Arc/commit/62d1d595e65ea067a7bd5a09583caf6a450bed09), I established the initial AI and stage implementation. The commit description itself noted that the first two stages were working while the boss still needed additional development.

**Boss encounter redesign**

I developed the multi-phase boss encounter in [Update Boss Battle](https://github.com/Brycom-05/The-Sidus-Arc/commit/ed319d6e7fe2e2410d5d330855cb9d0bfac4263c).

This expanded the boss beyond a basic enemy and introduced three different Phase II stances. Each stance changes the boss's attack behavior and the player's optimal response.

**Enemy AI and pathfinding**

In [PR #37](https://github.com/Brycom-05/The-Sidus-Arc/pull/37), I developed the enemy behavior and pathfinding systems. The resulting behavior prioritizes attacks when possible and uses movement when the player is not a valid attack target.

The boss also gained logic for finding positions with both sufficient range and line of sight.

**Integration and compatibility**

In [PR #38](https://github.com/Brycom-05/The-Sidus-Arc/pull/38), I resolved integration problems involving card capabilities and damage effects.

This required ensuring that Fireball could maintain different damage amounts for its center and splash cells, and that Mana Blast could calculate its adjacent damage bonus without losing the original target information.

In [PR #39](https://github.com/Brycom-05/The-Sidus-Arc/pull/39), I worked on reintroducing the relevant animation functionality while retaining the combat logic that had been introduced during the intervening changes.

#### Testing and Evaluation

I evaluated the systems by considering whether the revised behaviors addressed their intended problems without creating new problems elsewhere.

For enemy movement, the important question was whether the enemy could find a usable route when obstacles blocked a direct approach.

For boss movement, the key condition was whether the boss could find a reachable firing position while respecting map occupancy, terrain, attack range, and line of sight.

For the boss's attack patterns, I considered whether their cadence was consistent and whether players had a reasonable opportunity to understand and respond to each stance.

For integration, I checked whether changes to the visual effect sequence retained the original damage rules, particularly area damage and conditional bonuses.

The pull-request history and resulting code provide evidence of these iterations. However, the available repository evidence does not include a formal playtesting log or automated test report. Before final submission, I should add concrete observations from actual play sessions, such as a boss getting stuck on a particular map layout before the pathfinding change, or a player's ability to escape Soul Brand after the stance explanation was added.

#### Your Contribution

I personally developed the enemy AI and boss behavior changes, including the pathfinding decisions, boss phases, stance mechanics, attack patterns, and summoning constraints.

I also made changes to the card-effect and combat integration systems when those changes were necessary to preserve the intended gameplay behavior.

I used Godot's TileMapLayer functionality and GDScript data structures to implement the pathfinding and behavior logic. The breadth-first search, path reconstruction, and encounter-specific decisions were implemented for the game's hexagonal map.

The original spell-animation code was contributed by Noah (`noahim03`). My role in that part of the development was subsequent integration and preservation of existing combat behavior, rather than original implementation of the animation.

#### Supporting Evidence

- [Initial stage and AI implementation](https://github.com/Brycom-05/The-Sidus-Arc/commit/62d1d595e65ea067a7bd5a09583caf6a450bed09) — Demonstrates the initial implementation and the need for further boss development.
- [Boss battle update](https://github.com/Brycom-05/The-Sidus-Arc/commit/ed319d6e7fe2e2410d5d330855cb9d0bfac4263c) — Demonstrates the evolution into a multi-phase boss encounter.
- [PR #37 — Enemy AI](https://github.com/Brycom-05/The-Sidus-Arc/pull/37) — Demonstrates the enemy pathfinding and boss behavior implementation.
- [Boss pathfinding and stance behavior](https://github.com/Brycom-05/The-Sidus-Arc/blob/main/The%20Sidus%20Arc/Characters/Scripts/boss_character.gd#L108-L260) — Demonstrates the behavior changes made to improve boss movement and encounter pacing.
- [PR #38 — Fix merge issue](https://github.com/Brycom-05/The-Sidus-Arc/pull/38) — Demonstrates iteration on card damage behavior and integration.
- [PR #39 — Attack animation readdition](https://github.com/Brycom-05/The-Sidus-Arc/pull/39) — Demonstrates subsequent integration while retaining combat functionality.