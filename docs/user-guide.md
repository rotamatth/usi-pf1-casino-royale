# User guide


This is how you can play our casino.
You run the code as a start, that allows you to interact with the world state.
You need to create your profile:
- If you already have a profile, type (GAME_STATE_CREATOR “your name”) to “log in” and place your profile as the player in use
- If you don’t own a profile yet, type (GAME_STATE_CREATOR “your name”) to create your profile and then type (GAME_STATE_CREATOR “your name”) again to set it as player in use

Then to start playing, type in the console: (main player_in_use).
An interface will open.
From there you have different options:
- Press “s” to play a spin at the slot machine
- Press “d” to play a spin at the dices
- Press “1” to play a spin at the roulette, betting on black
- Press “0” to play a spin at the roulette, betting on red
- Press “b” to select a number by writing in a box in the console to bet on roulette, press “r” to end number selection and do a spin at the roulette
- Press “q” to save your current monetary progress to your profile and see in the console how much money you own in the casino

To exit the casino, close the interface window with the mouse.

Then if a second player arrives, another call of (GAME_STATE_CREATOR “your name”) is needed to reset the player in use.


