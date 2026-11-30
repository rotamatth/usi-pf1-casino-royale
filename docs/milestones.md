# Project milestones

```text
Programming Fundamentals 1 – Project Milestone 1
Nov 28 2022
Theodor Vavassori, Patrick Magnani, Matthias Rota, Noah Salvi

Recap
Here’s what we’ve been working on since the acceptance of the proposal.

Noah is the head of the visual design part. With some brainstorming, the group got together on a design for the user interface of the application. 

Noah has also been working on cards representation and other needed visual effects to make the whole thing more pleasant to the user.

In the meanwhile Patrick, Matthias and Theodor have been working on the raw coding of the various game-functions and user information setup.
As of today, the functions to operate the games of dice, slot machines and roulette are completed, and the code for blackjack is currently being worked on (will be completed in the next couple of days).
Note: the coding is missing the design recipe, but that will be added once we have all the inputs, functions and outputs figured out.

Most of the time though was spent on trying to figure out a way to give the application a user profile function. 
We tried and tried to make it possible for a user to insert its own name and have almost like a profile with an updating monetary balance whenever he/she/they played a round of any game.
We found major problems with this part and we are trying to solve this and implement such feature.
Until we fix this, we diverted the goal of the application to be a flash-type of application, where a player would gamble and keep gaining or losing money until the application is closed and all the achievements are deleted.

Here’s the code we’ve come up so far, it’s not much but the functions are working, they just need to have the visual outputs and be connected through a big-bang.


;----------------------------------------------------------------------------


Programming Fundamentals 1 - Project Milestone 2
Dec 5 2022
Theodor Vavassori, Patrick Magnani, Matthias Rota, Noah Salvi

base_login and main_design are graphic related racket codes
main4 is the main functional code where we're compiling the different pieces of out building.

We have completed the player information handling system, both in a way to use set! and a way without set!.
We have 4 functions (check, update-game, update-player, add-player) that after every action update the GAME1 (which is the list of profiles) in order to have the possibility to add new players and keep the information of all past players (both name and current score) for as long the program is running.

We are figuring out a way to implement an additional feature regarding the "current player" profile (we'll get clarification on it on Wednesday 7 Dec on the most elegant way of doing it).

We already have all the game functions except blackjack.

Goal for the next week (which is already work-in-progress): get every function together in Big Bang (already have a skeleton), code the correct outputs in the various win-loss cases in the games (we already know how to, we just miss the visual output references), place in the correct visual outputs where needed and assemble the canvas for the graphic part of the project.

The code is a bit messy, but we have in mind what our finished product will be and we're also starting a cleaning process in order to make it a presentable code.

If there are any questions, don't hesitate on contacting us.

Regards
Theodor and the Team

;-----------------------------------------------------------------------------
PF1 Project - Written Report

Group components: Matthias Rota, Theodor Vavassori, Patrick Magnani, Noah Salvi

Early stages of development
We decided to go with the idea of building a casino application that could let you play classic casino games like slo0t machines, roulette and similar money-winning games.
We designed a good division of work where Noah would concentrate on building the visual components, while the rest was building the more mathematical and logic defined functions such as the various games, the big-bang function and the player handling system.
Noah began to manually build the text rectangles, the dices, the canvas where most of the outputs can be seen and all that. In the end we have a windowed screen that shows you the results of the various spins you perform.
The rest of the teams began with the design of some of the simpler games, such as dices, slot machines and roulette... all characterized by a randomly generated output of numbers and an automatic win/loss attribution to the player balance through numerical modifiers.
The player handling system crisis.
While the basic visual components and the basic game functions were being built, we decided how our player handling system would work. We wanted a way to give each player its own profile, containing their name and their balance. In this way, for as long the casino app is running, anyone could play with their own balance and in any moment access to said profile to have some fun betting.
Right here problems occurred. We tried to make a sketch on how this whole system would work in a big bang scenario, we failed and resorted to a code using set! to save volatile information, then with the help of TAs we came up with a way to save information with recursive functions that would later interact with big bang. From there though we encountered lots of problems with our desired amount of information to be saved, which was just too much to handle with our recursive functions of the time.
In the end we came back to the use of set!, with a feeling of defeat.
The final version uses a mix of the capabilities of big-bang and set!. We discovered some functionalities of big bang that could have helped us reducing the amount of usage of set!, but we were too far deep into coding and had to stick to the end with what we designed at the beginning.

The big bang assembling
Due to the way the visual components were built, we had a bunch of difficulties in setting up all the correct connections through the big-bang functions.
In the end we succeeded, and the product works, even if it's a bit clunky. Given more time and libraries implementing other countless games would be possible. Also depending on how the testing of such app feels, one might want to change a bit how the window/console relation works and the key-event design.

This is what we've done from the beginning, including the work done in the last 2 weeks

Regards
Theodor and the Team
```
