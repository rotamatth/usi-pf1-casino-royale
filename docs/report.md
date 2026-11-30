*PF1 Project - Written Report*

***Group components:*** Matthias Rota, Theodor Vavassori, Patrick
Magnani, Noah Salvi

Early stages of development

We decided to go with the idea of building a casino application that
could let you play classic casino games like slot machines, roulette and
similar money-winning games.

We designed a good division of work where Noah would concentrate on
building the visual components, while the rest was building the more
mathematical and logic defined functions such as the various games, the
big-bang function and the player handling system.

Noah began to manually build the text rectangles, the dices, the canvas
where most of the outputs can be seen and all that. In the end we have a
windowed screen that shows you the results of the various spins you
perform.

The rest of the teams began with the design of some of the simpler
games, such as dices, slot machines and roulette... all characterized by
a randomly generated output of numbers and an automatic win/loss
attribution to the player balance through numerical modifiers.

The player handling system crisis.

While the basic visual components and the basic game functions were
being built, we decided how our player handling system would work. We
wanted a way to give each player its own profile, containing their name
and their balance. In this way, for as long the casino app is running,
anyone could play with their own balance and in any moment access to
said profile to have some fun betting.

Right here problems occurred. We tried to make a sketch on how this
whole system would work in a big bang scenario, we failed and resorted
to a code using set! to save volatile information, then with the help of
TAs we came up with a way to save information with recursive functions
that would later interact with big bang. From there though we
encountered lots of problems with our desired amount of information to
be saved, which was just too much to handle with our recursive functions
of the time.

In the end we came back to the use of set!, with a feeling of defeat.

The final version uses a mix of the capabilities of big-bang and set!.
We discovered some functionalities of big bang that could have helped us
reducing the amount of usage of set!, but we were too far deep into
coding and had to stick to the end with what we designed at the
beginning.

The big bang assembling

Due to the way the visual components were built, we had a bunch of
difficulties in setting up all the correct connections through the
big-bang functions.

In the end we succeeded, and the product works, even if it's a bit
clunky. Given more time and libraries implementing other countless games
would be possible. Also depending on how the testing of such app feels,
one might want to change a bit how the window/console relation works and
the key-event design.

# Developer guide

Used libraries are the showed in the code and are needed to be able to
use graphic elements, to use big-bang and the world state, to use
certain commands and function features.

The main functions of this project can be divided in three main
categories: player handling system functions, visual functions and
components, game functions.

Then of course there is the key-event and big-bang functions that hold
all together.

---------------------------------------------------------------------------------------------------------

Player handling functions

CHECK: aux. Function to check if an input name is equal to another name
in the list of players.

GET_PLAYER: rewrites thanks to set! the list of players recursively.

INDEX_RETRIEVER: allows to see where in the list of players a profile
with the same input name is, thanks to an increasing index.

GAME_STATE_CREATOR: function that uses CHECK and GET_PLAYER to register
a name, then if there’s already a profile with that name, it sets the
player_in_use to that… otherwise it creates a new profile and stops.

STRUCT_LIST_UPDATER: is the function that takes the constantly updated
player_in_use and copies those information into the profile in the list
of players, effectively saving, your progress in the casino.

---------------------------------------------------------------------------------------------------------

Visual Elements

BACKGROUND, EMPTY-BACKGROUND, INSTRUCTION-BOX and a bunch of others are
held together in the render function, they build up the interface.

We have the DICE, SLOTS and ROULETTE builds, that can be used as visual
output thanks to certain functions that assembly the correct pieces
depending on the random input (examples: (DICES a b c), (SLOTS a b c d
e) and (ROULETTE a)/ (ROULETTE-COLORS a)).

There also are all the ICONS (for all games) that are just scaled
outputs of the previously mentioned visual assemblies.

The render function keeps all the components together and passes them to
big-bang thanks to the on-draw ability.

--------------------------------------------------------------------------------------------------------

Games

(dice_game): gives player_in_use updates depending on the win or loss
conditions of dice values randomly thrown.

(slots): same as dice_game but with a different amount random numbers
and different conditions.

(roulette_color color): takes a color bet through a key event and has
similar output to the previously mentioned games.

(roulette_number bet_number): through a combination of key-events, the
player selects a single number to bet on, then runs the game function
that uses the same kind of outputs used in previous.

--------------------------------------------------------------------------------------------------------------

We have in the end the key-event function handle-key that handles all
the inputs from the keyboard.

And the main function that uses player_in_use as current_player with the
big-bang that allows to-draw for the interface and on-key for the user
input.

# User guide

This is how you can play our casino.

You run the code as a start, that allows you to interact with the world
state.

You need to create your profile:

- If you already have a profile, type (GAME_STATE_CREATOR “your name”)
  > to “log in” and place your profile as the player in use

- If you don’t own a profile yet, type (GAME_STATE_CREATOR “your name”)
  > to create your profile and then type (GAME_STATE_CREATOR “your
  > name”) again to set it as player in use

Then to start playing, type in the console: (main player_in_use).

An interface will open.

From there you have different options:

- Press “s” to play a spin at the slot machine
- Press “d” to play a spin at the dices
- Press “1” to play a spin at the roulette, betting on black
- Press “0” to play a spin at the roulette, betting on red
- Press “b” to select a number by writing in a box in the console to bet
  on roulette, press “r” to end number selection and do a spin at the
  roulette
- Press “q” to save your current monetary progress to your profile and
  see in the console how much money you own in the casino

*To exit the casino*, close the interface window with the mouse.

Then if a second player arrives, another call of (GAME_STATE_CREATOR
“your name”) is needed to reset the player in use.
