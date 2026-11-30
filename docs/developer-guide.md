# Developer guide


Used libraries are the showed in the code and are needed to be able to use graphic elements, to use big-bang and the world state, to use certain commands and function features.

The main functions of this project can be divided in three main categories: player handling system functions, visual functions and components, game functions.
Then of course there is the key-event and big-bang functions that hold all together.

---

Player handling functions

CHECK: aux. Function to check if an input name is equal to another name in the list of players.

GET_PLAYER: rewrites thanks to set! the list of players recursively.

INDEX_RETRIEVER: allows to see where in the list of players a profile with the same input name is, thanks to an increasing index.

GAME_STATE_CREATOR: function that uses CHECK and GET_PLAYER to register a name, then if there’s already a profile with that name, it sets the player_in_use to that… otherwise it creates a new profile and stops.

STRUCT_LIST_UPDATER: is the function that takes the constantly updated player_in_use and copies those information into the profile in the list of players, effectively saving, your progress in the casino.


---

Visual Elements

BACKGROUND, EMPTY-BACKGROUND, INSTRUCTION-BOX and a bunch of others are held together in the render function, they build up the interface.
We have the DICE, SLOTS and ROULETTE builds, that can be used as visual output thanks to certain functions that assembly the correct pieces depending on the random input (examples: (DICES a b c), (SLOTS a b c d e) and (ROULETTE a)/ (ROULETTE-COLORS a)).
There also are all the ICONS (for all games) that are just scaled outputs of the previously mentioned visual assemblies.

The render function keeps all the components together and passes them to big-bang thanks to the on-draw ability.


---

Games

(dice_game): gives player_in_use updates depending on the win or loss conditions of dice values randomly thrown.

(slots): same as dice_game but with a different amount random numbers and different conditions.

(roulette_color color): takes a color bet through a key event and has similar output to the previously mentioned games.

(roulette_number bet_number): through a combination of key-events, the player selects a single number to bet on, then runs the game function that uses the same kind of outputs used in previous.

---

We have in the end the key-event function handle-key that handles all the inputs from the keyboard.
And the main function that uses player_in_use as current_player with the big-bang that allows to-draw for the interface and on-key for the user input.
