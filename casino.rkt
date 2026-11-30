;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-advanced-reader.ss" "lang")((modname PF1_FINAL_CASINO) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #t #t none #f () #f)))
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;PF1 PROJECT
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; required libraries

(require racket/list)
(require 2htdp/image)
(require 2htdp/universe)
(require racket/base)

(define game_state (list)) ;state definition for big-bang, a List-of-Any

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;player handling system definition
;balance2 is a Number, player and player_in_use are Struct

(define balance2 0)
(define-struct player[name balance screen bet_number])
(define player_in_use (make-player "Name" 0 (square 10 "solid" "white") 0))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;CASINO BASE BACKGROUND

; size of overall scene
(define WIDTH-OF-SCENE 1500)
(define HEIGHT-OF-SCENE 900)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; background image
(define BACKGROUND
  (empty-scene WIDTH-OF-SCENE HEIGHT-OF-SCENE "Forest Green"))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; drawing INSTRUCTION BOX
(define IBOX (rectangle 1300 200 "solid" "Mint Cream"))
(define ITEXT (text "Instructions:" 30 "Gray"))
(define GINS (text
              "1) Press 's' to play a spin at the slot machine
2) Press 'd' to play a spim at the dices
3) Press '1' to play a spin at the roulette, betting on the color black
4) Press '0' to play a spin at the roulette, betting on the color red
5) Press 'b' to select a number by writing in a box in the console to bet on roulette, press 'r' to end number selection and do a spin at the roulette
6) Press 'q' to save your current monetary progress to your profile ans see in the console how much money you own in the casinò."
              20 "Gray"))

(define INS-BOX (place-images
                 (list
                  ITEXT
                  GINS)
                 (list
                  (make-posn 90 20)
                  (make-posn 650 100))
                 IBOX))

(define X-INS-BOX 750)
(define Y-INS-BOX 780)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; drawing GAME WINDOW
(define GW (overlay
              (rectangle 900 500 "solid" "White")
              (rectangle 920 520 "solid" "Sienna")))

(define X-GW 750)
(define Y-GW (* HEIGHT-OF-SCENE 0.42))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; drawing an EMPTY-DICE

(define DICE-BASE1 (square 100 "solid" "Floral White"))
(define DICE-BASE2 (square 100 "solid" "Light Gray"))

(define FILL (crop/align "left" "top" 7 7 (circle 7 "solid" "Light Gray")))

(define EMPTY-DICE-BASE (overlay/offset DICE-BASE1
                                        7 7
                                        DICE-BASE2))

(define EMPTY-DICE1 (overlay/offset EMPTY-DICE-BASE
                                    50 -50
                                    (flip-horizontal FILL)))
(define EMPTY-DICE (overlay/offset EMPTY-DICE1
                                   -50 50
                                   (rotate 90 FILL)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; drawing dice faces
(define DICE1 (overlay
               (circle 10 "solid" "black")
               EMPTY-DICE))

(define DICE2 (place-images
               (list
                (circle 10 "solid" "black")
                (circle 10 "solid" "black"))
               (list
                (make-posn 75 25)
                (make-posn 25 75))
               EMPTY-DICE))

(define DICE3 (place-images
               (list
                (circle 10 "solid" "black")
                (circle 10 "solid" "black")
                (circle 10 "solid" "black"))
               (list
                (make-posn 75 25)
                (make-posn 50 50)
                (make-posn 25 75))
               EMPTY-DICE))

(define DICE4 (place-images
               (list
                (circle 10 "solid" "black")
                (circle 10 "solid" "black")
                (circle 10 "solid" "black")
                (circle 10 "solid" "black"))
               (list
                (make-posn 25 25)
                (make-posn 25 75)
                (make-posn 75 25)
                (make-posn 75 75))
               EMPTY-DICE))

(define DICE5 (place-images
               (list
                (circle 10 "solid" "black")
                (circle 10 "solid" "black")
                (circle 10 "solid" "black")
                (circle 10 "solid" "black")
                (circle 10 "solid" "black"))
               (list
                (make-posn 25 25)
                (make-posn 25 75)
                (make-posn 50 50)
                (make-posn 75 25)
                (make-posn 75 75))
               EMPTY-DICE))

(define DICE6 (place-images
               (list
                (circle 10 "solid" "black")
                (circle 10 "solid" "black")
                (circle 10 "solid" "black")
                (circle 10 "solid" "black")
                (circle 10 "solid" "black")
                (circle 10 "solid" "black"))
               (list
                (make-posn 25 25)
                (make-posn 25 50)
                (make-posn 25 75)
                (make-posn 75 25)
                (make-posn 75 50)
                (make-posn 75 75))
               EMPTY-DICE))       

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; drawing DICE SMALL ICON
(define D-SIBASE (square 100 "solid" "Mint Cream"))

(define D-SITEXT (text "Dice" 20 "Black"))

(define D-MAIN (overlay/xy
                DICE1
                50 50
                DICE6))

(define D-SI (place-images
              (list
               D-SITEXT
               (scale 0.5 DICE6))
              (list
               (make-posn 50 20)
               (make-posn 50 60))
              D-SIBASE))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; drawing a ROULETTE
(define R-BASE1 (circle 100 "solid" "White"))
(define R-BASE2 (circle 90 "solid" "Peru"))
(define R-BASE3 (circle 70 "solid" "Forest Green"))
(define R-BASE4 (text "+" 50 "Silver"))
(define R-BASE5 (circle 60 "solid" "Black"))

(define R-BASE2-EMPTY (circle 90 "outline" "Peru"))

(define (r-number digit)
  (overlay
   (text (number->string digit) 9 "White")
   (rectangle 11 24 "solid" "Red")))

(define (place-and-turnr digit dial)
  (rotate 19.2
          (overlay/align "center" "top"
                         (r-number digit)
                         dial)))

(define (place-numbersr dial)
  (foldl place-and-turnr
         dial
         '(32 19 21 25 34 27 36 30 23 5 16 1 14 9 18 7 12 3)))

(define SIMPLE-ROULETTE-BASE1
  (place-numbersr R-BASE2-EMPTY))

(define (b-number digit)
  (overlay
   (text (number->string digit) 9 "White")
   (rectangle 11 24 "solid" "Black")))

(define (place-and-turnb digit dial)
  (rotate 19.2
          (overlay/align "center" "top"
                         (b-number digit)
                         dial)))

(define (place-numbersb dial)
  (foldl place-and-turnb
         dial
         '(15 4 2 17 6 13 11 8 10 24 33 20 31 22 29 28 35 26)))

(define SIMPLE-ROULETTE-BASE2
  (place-numbersb R-BASE2))

(define SIMPLE-ROULETTE-BASE3 (overlay
                               (rotate -7.5 SIMPLE-ROULETTE-BASE1)
                               (rotate 2.5 SIMPLE-ROULETTE-BASE2)))

(define ZERO (overlay
              (text "0" 9 "White")
              (rectangle 11 24 "solid" "Dark Green")))

(define SIMPLE-ROULETTE-BASE
  (place-image
   ZERO
   90 12
   SIMPLE-ROULETTE-BASE3))

(define SIMPLE-ROULETTE (place-images
                         (list
                          R-BASE4
                          R-BASE5
                          R-BASE3
                          SIMPLE-ROULETTE-BASE)
                         (list
                          (make-posn 100 100)
                          (make-posn 100 100)
                          (make-posn 100 100)
                          (make-posn 100 100))
                         R-BASE1))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; drawing ROULETTE SMALL ICON
(define R-SIBASE (square 100 "solid" "Mint Cream"))

(define R-SITEXT (text "Roulette" 20 "Black"))

(define R-SI (place-images
              (list
               R-SITEXT
               (scale 0.4 SIMPLE-ROULETTE))
              (list
               (make-posn 50 15)
               (make-posn 50 60))
              R-SIBASE))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; drawing simple SLOT design
(define SLOT-BAR (overlay/xy
                  (overlay/xy
                   (rectangle 100 99 "outline" "gold")
                   100 0
                   (rectangle 100 99 "outline" "gold"))
                  200 0
                  (rectangle 99 99 "outline" "gold")))

(define SLOT-BASE1 (rectangle 300 100 "solid" "dim gray"))

(define SLOT-BASE (overlay
                   SLOT-BAR
                   SLOT-BASE1))

(define SLOT-T1 (text "7" 50 "Red"))
(define SLOT-T3 (text "6" 50 "White"))

(define SLOT-ICON (place-images
                   (list
                    SLOT-T1
                    SLOT-T1
                    SLOT-T1
                    SLOT-T3)
                   (list
                    (make-posn 50 55)
                    (make-posn 150 55)
                    (make-posn 250 20)
                    (make-posn 250 95))
                   SLOT-BASE))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; drawing SLOT MACHINE SMALL ICON
(define SL-SIBASE (square 100 "solid" "Mint Cream"))

(define SL-SITEXT (text "Slot" 20 "Black"))
(define SL-SITEXT1 (text "Machine" 20 "Black"))

(define SL-SI (place-images
               (list
                SL-SITEXT
                SL-SITEXT1
                (scale 0.3 SLOT-ICON))
               (list
                (make-posn 50 15)
                (make-posn 50 33)
                (make-posn 50 70))
               SL-SIBASE))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; drawing all the numbers of the SLOT MACHINE
(define SLOT-NBASE1 (rectangle 100 100 "solid" "dim gray"))

(define SLOT-NBAR1 (rectangle 100 100 "outline" "Gold"))

(define SLOT-NBASE (overlay
                    SLOT-NBAR1
                    SLOT-NBASE1))

(define SLOT-N1 (text "1" 50 "White"))
(define SLOT-N2 (text "2" 50 "White"))
(define SLOT-N3 (text "3" 50 "White"))
(define SLOT-N4 (text "4" 50 "White"))
(define SLOT-N5 (text "5" 50 "White"))
(define SLOT-N6 (text "6" 50 "White"))
(define SLOT-N7 (text "7" 50 "White"))
(define SLOT-N8 (text "8" 50 "White"))
(define SLOT-N9 (text "9" 50 "White"))
(define SLOT-N10 (text "10" 50 "White"))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; drawing a rectangle base for a CARD
(define CARD-BASE1 (rectangle 100 170 "solid" "Gainsboro"))
(define CARD-BASE2 (rectangle 90 160 "solid" "White Smoke"))
 
(define CARD-BASE (overlay
                   CARD-BASE2
                   CARD-BASE1))
 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
 
; drawing ACE card
(define ACE-TEXT (text "A" 50 "Red"))
(define ACE-TEXT1 (text "A" 20 "Red"))
(define ACE-TEXT2 (rotate 180 (text "A" 20 "Red")))
 
(define AR-CARD (place-images
                 (list ACE-TEXT
                       ACE-TEXT1
                       ACE-TEXT2)
                 (list (make-posn 50 85)
                       (make-posn 15 20)
                       (make-posn 85 150))
                 CARD-BASE))
 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
 
; drawing J card
(define JB-TEXT (text "J" 50 "Black"))
(define JB-TEXT1 (text "J" 20 "Black"))
(define JB-TEXT2 (rotate 180 (text "J" 20 "Black")))
 
(define JB-CARD (place-images
                 (list JB-TEXT
                       JB-TEXT1
                       JB-TEXT2)
                 (list (make-posn 50 85)
                       (make-posn 15 20)
                       (make-posn 85 150))
                 CARD-BASE))
 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
 
; drawing BJ-CARD small design
(define BJ-SC (underlay/offset
               JB-CARD
               45 75
               AR-CARD))
 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
  
; drawing BJ SMALL ICON
(define BJ-SIBASE (square 100 "solid" "Crimson"))
 
(define BJ-SITEXT (text "BlackJack - WIP" 12 "Black"))
 
(define BJ-SI (place-images
               (list
                (scale 0.2 BJ-SC)
                BJ-SITEXT)
               (list
                (make-posn 50 60)
                (make-posn 50 20))
               BJ-SIBASE))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
 
; unifying SMALL ICONS
(define SMALL-ICONS (overlay/xy
                     (overlay/xy
                      (overlay/xy
                       BJ-SI
                       0 150
                       D-SI)
                      0 300
                      R-SI)
                     0 450
                     SL-SI))

(define X-SMALL-ICONS 150)
(define Y-SMALL-ICONS (* HEIGHT-OF-SCENE 0.4))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Data types
;;;;;;;;;;;;;;;

;DICES function
; a, b and c are Numbers
; Dice1, Dice2, Dice3, Dice4, Dice5, Dice6 are Images
;Interpretation: this function allows to show the result of the dice_game function, giving an Image

;; I/O
; Number Number Number --> Image

;;Header
; (define (DICES a b c) Image)

;;Template
;; (define (DICES a b c)
;  (... overlay/xy ...
;   (... D-MAIN ...)
;   (underlay/xy ...
;    (... render ...)
;    (overlay/xy ...
;     (overlay/xy ...
;      (cond
;        [(... a ...) DICE1]
;        [(... a ...) DICE2]
;        [(... a ...) DICE3]
;        [(... a ...) DICE4]
;        [(... a ...) DICE5]
;        [(... a ...) DICE6]) ...
;      (cond
;        [(... b ...) DICE1]
;        [(... b ...) DICE2]
;        [(... b ...) DICE3]
;        [(... b ...) DICE4]
;        [(... b ...) DICE5]
;        [(... b ...) DICE6])) ...
;     (cond
;       [(... c ...) DICE1]
;       [(... c ...) DICE2]
;       [(... c ...) DICE3]
;       [(... c ...) DICE4]
;       [(... c ...) DICE5]
;       [(... c ...) DICE6])))))

;;Code
(define (DICES a b c)
  (overlay/xy
   (scale 0.75 D-MAIN)
   -682 -230
   (underlay/xy
    (render 1)
    560 450
    (overlay/xy
     (overlay/xy
      (cond
        [(equal? a 1) DICE1]
        [(equal? a 2) DICE2]
        [(equal? a 3) DICE3]
        [(equal? a 4) DICE4]
        [(equal? a 5) DICE5]
        [(equal? a 6) DICE6])
      130 0
      (cond
        [(equal? b 1) DICE1]
        [(equal? b 2) DICE2]
        [(equal? b 3) DICE3]
        [(equal? b 4) DICE4]
        [(equal? b 5) DICE5]
        [(equal? b 6) DICE6]))
     260 0
     (cond
       [(equal? c 1) DICE1]
       [(equal? c 2) DICE2]
       [(equal? c 3) DICE3]
       [(equal? c 4) DICE4]
       [(equal? c 5) DICE5]
       [(equal? c 6) DICE6])))))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;Auxiliaries functions
;;;;;;;;;;;;;;;;;;;;;;;;

; LEVER is the rappresentation as an Image of the lever of a slot machine
(define LEVER
  (overlay/xy
   (rectangle 40 20 "solid" "gray")
   10 -85
   (overlay/xy (circle 30 "solid" "red")
               20 55
               (rectangle 20 50 "solid" "gray"))))

;SLOT-MAIN rappresents the slot machine design
(define SLOT-MAIN (overlay/xy                    
                   (overlay/xy
                    (beside SLOT-NBASE
                            SLOT-NBASE
                            SLOT-NBASE
                            SLOT-NBASE
                            SLOT-NBASE)
                    -15 -15
                    (rectangle 530 130 "solid" "Crimson"))
                   530 -30
                   LEVER))

;;;;;;;;;;;;;;;;;
;;Main function;;
;;;;;;;;;;;;;;;;;

;; Data types
;;;;;;;;;;;;;;;

;SLOT function
; a, b, c, d and e are Numbers
; SLOT-MAIN and LEVER are Images
;
;Interpretation: a function that rappresents visually the result of a spin 

;; I/O
; SLOT: Number Number Number Number Number --> Image

;;Header
; (define (SLOT a b c d e) Image)

;;Template
;(define (SLOT a b c d e)
;  (underlay/xy
;   ... (render 1) ...
;   (underlay/xy
;    ... SLOT-MAIN ...
;    (overlay/xy 
;     (overlay/align 
;                    (beside
;                     (cond 
;                       [(... a ...) (overlay/align ... ...
;                                                    ...
;                                                    ... )]
;                     ... ... ... ... ... ...
;                     (cond
;                       [(... b ...) (overlay/align ... ...
;                                                    ...
;                                                    ... )]
;                     ... ... ... ... ... ...
;                     (cond
;                       [(... c ...) (overlay/align ... ...
;                                                    ...
;                                                    ... )]
;                     ... ... ... ... ... ...
;                     (cond
;                       [(... d ...) (overlay/align ... ...
;                                                    ...
;                                                    ... )]
;                     ... ... ... ... ... ...
;                     (cond
;                       [(... e ...) (overlay/align ... ...
;                                                    ...
;                                                    ... )]
;                     ... ... ... ... ... ...
;                    (rectangle ... ... )) ...
;         LEVER))))

;;Code              
(define (SLOT a b c d e)
  (underlay/xy
   (render 1)
   475 310
   (underlay/xy
    SLOT-MAIN
    0 0
    (overlay/xy
     (overlay/align "center" "center"
                    (beside
                     (cond 
                       [(equal? a 1) (overlay/align "center" "center"
                                                    SLOT-N1
                                                    SLOT-NBASE)]
                       [(equal? a 2) (overlay/align "center" "center"
                                                    SLOT-N2
                                                    SLOT-NBASE)]
                       [(equal? a 3) (overlay/align "center" "center"
                                                    SLOT-N3
                                                    SLOT-NBASE)]
                       [(equal? a 4) (overlay/align "center" "center"
                                                    SLOT-N4
                                                    SLOT-NBASE)]
                       [(equal? a 5) (overlay/align "center" "center"
                                                    SLOT-N5
                                                    SLOT-NBASE)]
                       [(equal? a 6) (overlay/align "center" "center"
                                                    SLOT-N6
                                                    SLOT-NBASE)]
                       [(equal? a 7) (overlay/align "center" "center"
                                                    SLOT-N7
                                                    SLOT-NBASE)]
                       [(equal? a 8) (overlay/align "center" "center"
                                                    SLOT-N8
                                                    SLOT-NBASE)]
                       [(equal? a 9) (overlay/align "center" "center"
                                                    SLOT-N9
                                                    SLOT-NBASE)]
                       [(equal? a 10) (overlay/align "center" "center"
                                                     SLOT-N10
                                                     SLOT-NBASE)])
                     (cond
                       [(equal? b 1) (overlay/align "center" "center"
                                                    SLOT-N1
                                                    SLOT-NBASE)]
                       [(equal? b 2) (overlay/align "center" "center"
                                                    SLOT-N2
                                                    SLOT-NBASE)]
                       [(equal? b 3) (overlay/align "center" "center"
                                                    SLOT-N3
                                                    SLOT-NBASE)]
                       [(equal? b 4) (overlay/align "center" "center"
                                                    SLOT-N4
                                                    SLOT-NBASE)]
                       [(equal? b 5) (overlay/align "center" "center"
                                                    SLOT-N5
                                                    SLOT-NBASE)]
                       [(equal? b 6) (overlay/align "center" "center"
                                                    SLOT-N6
                                                    SLOT-NBASE)]
                       [(equal? b 7) (overlay/align "center" "center"
                                                    SLOT-N7
                                                    SLOT-NBASE)]
                       [(equal? b 8) (overlay/align "center" "center"
                                                    SLOT-N8
                                                    SLOT-NBASE)]
                       [(equal? b 9) (overlay/align "center" "center"
                                                    SLOT-N9
                                                    SLOT-NBASE)]
                       [(equal? b 10) (overlay/align "center" "center"
                                                     SLOT-N10
                                                     SLOT-NBASE)])
                     (cond
                       [(equal? c 1) (overlay/align "center" "center"
                                                    SLOT-N1
                                                    SLOT-NBASE)]
                       [(equal? c 2) (overlay/align "center" "center"
                                                    SLOT-N2
                                                    SLOT-NBASE)]
                       [(equal? c 3) (overlay/align "center" "center"
                                                    SLOT-N3
                                                    SLOT-NBASE)]
                       [(equal? c 4) (overlay/align "center" "center"
                                                    SLOT-N4
                                                    SLOT-NBASE)]
                       [(equal? c 5) (overlay/align "center" "center"
                                                    SLOT-N5
                                                    SLOT-NBASE)]
                       [(equal? c 6) (overlay/align "center" "center"
                                                    SLOT-N6
                                                    SLOT-NBASE)]
                       [(equal? c 7) (overlay/align "center" "center"
                                                    SLOT-N7
                                                    SLOT-NBASE)]
                       [(equal? c 8) (overlay/align "center" "center"
                                                    SLOT-N8
                                                    SLOT-NBASE)]
                       [(equal? c 9) (overlay/align "center" "center"
                                                    SLOT-N9
                                                    SLOT-NBASE)]
                       [(equal? c 10) (overlay/align "center" "center"
                                                     SLOT-N10
                                                     SLOT-NBASE)])
                     (cond
                       [(equal? d 1) (overlay/align "center" "center"
                                                    SLOT-N1
                                                    SLOT-NBASE)]
                       [(equal? d 2) (overlay/align "center" "center"
                                                    SLOT-N2
                                                    SLOT-NBASE)]
                       [(equal? d 3) (overlay/align "center" "center"
                                                    SLOT-N3
                                                    SLOT-NBASE)]
                       [(equal? d 4) (overlay/align "center" "center"
                                                    SLOT-N4
                                                    SLOT-NBASE)]
                       [(equal? d 5) (overlay/align "center" "center"
                                                    SLOT-N5
                                                    SLOT-NBASE)]
                       [(equal? d 6) (overlay/align "center" "center"
                                                    SLOT-N6
                                                    SLOT-NBASE)]
                       [(equal? d 7) (overlay/align "center" "center"
                                                    SLOT-N7
                                                    SLOT-NBASE)]
                       [(equal? d 8) (overlay/align "center" "center"
                                                    SLOT-N8
                                                    SLOT-NBASE)]
                       [(equal? d 9) (overlay/align "center" "center"
                                                    SLOT-N9
                                                    SLOT-NBASE)]
                       [(equal? d 10) (overlay/align "center" "center"
                                                     SLOT-N10
                                                     SLOT-NBASE)])
                     (cond
                       [(equal? e 1) (overlay/align "center" "center"
                                                    SLOT-N1
                                                    SLOT-NBASE)]
                       [(equal? e 2) (overlay/align "center" "center"
                                                    SLOT-N2
                                                    SLOT-NBASE)]
                       [(equal? e 3) (overlay/align "center" "center"
                                                    SLOT-N3
                                                    SLOT-NBASE)]
                       [(equal? e 4) (overlay/align "center" "center"
                                                    SLOT-N4
                                                    SLOT-NBASE)]
                       [(equal? e 5) (overlay/align "center" "center"
                                                    SLOT-N5
                                                    SLOT-NBASE)]
                       [(equal? e 6) (overlay/align "center" "center"
                                                    SLOT-N6
                                                    SLOT-NBASE)]
                       [(equal? e 7) (overlay/align "center" "center"
                                                    SLOT-N7
                                                    SLOT-NBASE)]
                       [(equal? e 8) (overlay/align "center" "center"
                                                    SLOT-N8
                                                    SLOT-NBASE)]
                       [(equal? e 9) (overlay/align "center" "center"
                                                    SLOT-N9
                                                    SLOT-NBASE)]
                       [(equal? e 10) (overlay/align "center" "center"
                                                     SLOT-N10
                                                     SLOT-NBASE)]))
                    (rectangle 530 130 "solid" "Crimson"))
     530 -30
     LEVER))))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;Auxiliar function
;;;;;;;;;;;;;;;;;;;;;;;;

;ARROW is the triangle on top of the roulette to show the result of a spin, is a part of the finalized Image of the ROULETTE
(define ARROW (rotate 180 (triangle 10 "solid" "dark purple")))

;;;;;;;;;;;;;;;;;
;;Main function;;
;;;;;;;;;;;;;;;;;

;;Data types
;;;;;;;;;;;;;;;

;ROULETTE function:
; a is a NonNegativeInteger
; ARROW is an Image
; SIMPLE-ROULETTE is an Image
;
;Interpretation: is a function that rappresents visually the exact result of a spin in the roulette

;; I/O
; ROULETTE: Number --> Image

;;Header
; (define (ROULETTE 0) Image)

;;Template
;(define (ROULETTE a)
;  (underlay/xy
;   ... (render 1) ...
;   (overlay/xy
;   ... (scale ... ARROW ...) ...
;    (underlay/xy
;   ... (scale ... SIMPLE-ROULETTE ...) ...
;     (cond
;       [(... a ...) (... rotate ... (scale 2 SIMPLE-ROULETTE))]
;       ...
;       ... )))))

;;Code
(define (ROULETTE a)
  (underlay/xy
   (render 1)
   550 200
   (overlay/xy
    (scale 2 ARROW)
    -190 -20
    (underlay/xy
     (scale 2 SIMPLE-ROULETTE)
     0 0
     (cond
       [(equal? a 0) (rotate 0 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 1) (rotate 233 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 2) (rotate 50.5 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 3) (rotate 348.5 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 4) (rotate 31 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 5) (rotate 195 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 6) (rotate 89 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 7) (rotate 310 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 8) (rotate 146.4 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 9) (rotate 271.5 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 10) (rotate 165.4 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 11) (rotate 127 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 12) (rotate 329.2 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 13) (rotate 108 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 14) (rotate 252.4 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 15) (rotate 12 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 16) (rotate 214 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 17) (rotate 69 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 18) (rotate 290.7 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 19) (rotate 41 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 20) (rotate 223.3 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 21) (rotate 60 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 22) (rotate 261.5 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 23) (rotate 175.5 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 24) (rotate 184.7 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 25) (rotate 79.7 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 26) (rotate 338.6 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 27) (rotate 118 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 28) (rotate 300 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 29) (rotate 280.7 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 30) (rotate 156.2 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 31) (rotate 242 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 32) (rotate 22 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 33) (rotate 204 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 34) (rotate 98.8 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 35) (rotate 319 (scale 2 SIMPLE-ROULETTE))]
       [(equal? a 36) (rotate 136.5 (scale 2 SIMPLE-ROULETTE))])))))

;;;;;;;;;;;;;;;;;
;;Main function;;
;;;;;;;;;;;;;;;;;

;;Data types
;;;;;;;;;;;;;;;

;ROULETTE-COLORS function:
; a is a NonNegativeInteger
; ARROW is an Image
; SIMPLE-ROULETTE is an Image
;
;Interpretation: is a function that rappresents visually the exact result of a spin in the roulette 

;; I/O
; ROULETTE: Number --> Image

;;Header
; (define (ROULETTE-COLORS 0) Image)

;;Template

;(define (ROULETTE-COLORS a)
;  (underlay/xy
;   ... (render 1) ...
;   (overlay/xy
;    ... (scale 2 ARROW) ...
;    (underlay/xy
;    ... (scale 2 SIMPLE-ROULETTE) ...
;     (cond
;       [(... a ...) (cond [(... (random)...) (... rotate ... (... scale ... SIMPLE-ROULETTE ...))]
;                       ...
;                       ...
;                        [else ... (rotate ... (... scale ... SIMPLE-ROULETTE ...))])]
;       [else ... (cond [(... (random) ...) (... rotate ... (... scale ... SIMPLE-ROULETTE ...))]
;                   
;                   [else ... (rotate ... (... scale ... SIMPLE-ROULETTE ...))])]
;      )))))

;;Code
(define (ROULETTE-COLORS a)
  (underlay/xy
   (render 1)
   550 200
   (overlay/xy
    (scale 2 ARROW)
    -190 -20
    (underlay/xy
     (scale 2 SIMPLE-ROULETTE)
     0 0
     (cond
       [(even? a) (cond [(< (random) 1/18) (rotate 348.5 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 1/9) (rotate 329.2 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 1/6) (rotate 310 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 2/9) (rotate 290.7 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 5/18) (rotate 271.5 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 1/3) (rotate 252.4 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 7/18) (rotate 233 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 4/9) (rotate 214 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 1/2) (rotate 195 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 5/9) (rotate 175.5 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 11/18) (rotate 156.2 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 2/3) (rotate 136.5 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 13/18) (rotate 118 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 7/9) (rotate 98.8 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 5/6) (rotate 79.7 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 8/9) (rotate 60 (scale 2 SIMPLE-ROULETTE))]
                        [(< (random) 17/18) (rotate 41 (scale 2 SIMPLE-ROULETTE))]
                        [else (rotate 22 (scale 2 SIMPLE-ROULETTE))])]
       [else (cond [(< (random) 1/18) (rotate 12 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 1/9) (rotate 31 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 1/6) (rotate 50.5 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 2/9) (rotate 69 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 5/18) (rotate 89 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 1/3) (rotate 108 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 7/18) (rotate 127 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 4/9) (rotate 146.4 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 1/2) (rotate 165.4 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 5/9) (rotate 184.7 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 11/18) (rotate 204 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 2/3) (rotate 223.3 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 13/18) (rotate 242 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 7/9) (rotate 261.5 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 5/6) (rotate 280.7 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 8/9) (rotate 300 (scale 2 SIMPLE-ROULETTE))]
                   [(< (random) 17/18) (rotate 319 (scale 2 SIMPLE-ROULETTE))]
                   [else (rotate 338.6 (scale 2 SIMPLE-ROULETTE))])])))))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;
;;Main function;;
;;;;;;;;;;;;;;;;;

;;Data types
;;;;;;;;;;;;;;;

;render function:
; SMALL-ICONS is an Image 
; GW is an Image
; INS-BOX is an Image
; BACKGROUND is an Image
;
;Interpretation: is a function that renders visually all the images together in one 

;; I/O
; render: Image Image Image --> Image

;;Header
; (define (render x) Image)

;;Template
;(define (render x)
;  (... place-images ...
;   (list
;    ... SMALL-ICONS ...                            
;    ... INS-BOX ...                                 
;    ... GW ...
;  )                                      
;   (list
;    ... (make-posn ... ...)
;    ... (make-posn ... ...) 
;    ... (make-posn ... ...))
;   ... BACKGROUND ...
; ))    

;;Code
(define (render x)
  (place-images
   (list
    SMALL-ICONS                              ; SMALL-ICONS is the sum of all the games together as unic icon
    ;NAME-BOX 
    ;BALANCE-BOX 
    INS-BOX                                  ; INS-BOX is the Instructions box
    ;BETS
    GW)                                      ; GW is the board where the current game is displayed
   (list
    (make-posn X-SMALL-ICONS Y-SMALL-ICONS)
    ;(make-posn X-NAME-BOX Y-NAME-BOX)
    ;(make-posn X-BALANCE-BOX Y-BALANCE-BOX)
    (make-posn X-INS-BOX Y-INS-BOX)
    ;(make-posn X-BETS Y-BETS)
    (make-posn X-GW Y-GW))
   BACKGROUND))                              ; BACKGROUND is the green background screen of the casinò 

;;;;;;;;;;;;;;;;;;;;;
;;Auxiliar Function;;
;;;;;;;;;;;;;;;;;;;;;

;;Data types
;;;;;;;;;;;;;;;

; ... function:
;
;Interpretation: ...

;; I/O
;   : ... --> ...

;;Header
; 

;;Template

;;Code
(define (CRender PIU_INPUT) (player-screen PIU_INPUT))

;NAME-BOX, BALANCE-BOX and BETS are all implementable features that we decided to keep on hold for now
;if we ever want to implement them we would have to add more parts in the code

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;PLAYER_HANDLING FUNCTIONS;;;;;;;;;;;

;; Data Types
;;;;;;;;;;;;;;

; CHECK function:
; game_state is a List of Player with their current balance 
; player_name_input is a Struct
; player_name is a String

; interpretation: is a checker that allows to check if the player_name_input is equal to a previous player_name

;; I/O
;;;;;;;;;;;;

; CHECK: List<Players> -> Boolean

; Header:
; (define (CHECK game_state player_name_input) #false)

;; Examples:
(check-expect (CHECK game_state "Ambra") #false)
(check-expect (CHECK game_state "") #false)

;; Template
; (define (CHECK game_state player_name_input)
;  (cond
;    [... game_state ... #false]
;    [... player_name_input ... (player-name ... (first game_state))  #true]
;    [... (rest game_state) #false]
;    [else ... (CHECK ... (rest game_state) ... player_name_input)]
;   )
; )

;; Code
(define (CHECK game_state player_name_input)
  (cond
    [(empty? game_state) #false]
    [(equal? player_name_input (player-name (first game_state)))  #true]
    [(empty? (rest game_state)) #false]
    [else (CHECK (rest game_state) player_name_input)]
    )
  )

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Data Types
;;;;;;;;;;;;;;

; GET_PLAYER:
; game_state is a List of Player with their current balance 
; player_name_input is a Struct
; player-name is a String
; player_in_use is Struct
;
; interpretation: This function allows to check if the player_name_input is equal to a previous player_name ...

;; I/O
; GET_PLAYER : Struct -> Boolean, void

; Header:
; (define (GET_PLAYER game_state player_name_input) (void) )

;; Examples:


;; Template

; (define (GET_PLAYER game_state player_name_input)
;  (cond 
;    [( ... player_name_input ... (player-name ... (first game_state))) ... (set! player_in_use ... (first game_state))]
;    [(... (rest game_state)) #false]
;    [else ... (... GET_PLAYER ... (... rest game_state) ... player_name_input ...)]
;   )
; )

;; Code
(define (GET_PLAYER game_state player_name_input)
  (cond 
    [(equal? player_name_input (player-name (first game_state))) (set! player_in_use (first game_state))]
    [(empty? (rest game_state)) #false]
    [else (GET_PLAYER (rest game_state) player_name_input)]
    )
  )

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
 
;; Data Types
;;;;;;;;;;;;;;

; INDEX_RETRIVER:
; player_in_use is a Structure
; player_name is a String
; game_state is a Structure
; index is a Number
;
; interpretation: This function allows to check if the player_name_input is equal to a previous player_name ...

;; I/O
; INDEX_RETRIVER : Number -> void

; Header:
; (define (INDEX_RETRIVER player_in_use index) (void) )

;; Examples:


;; Template
; (define (INDEX_RETRIVER player_in_use index)
;  (cond
;    [(... (CHECK ... game_state ... (... player-name ... player_in_use ...)) #true) ... index ...]
;    [(... (CHECK ... game_state ... (... player-name ... player_in_use ...)) #false) ... (INDEX_RETRIVER ... player_in_use ... (add1 index))]
;   )
; )

;; Code
(define (INDEX_RETRIVER player_in_use game_state index)
  (cond
    [(equal? (player-name player_in_use) (player-name (first game_state)))  index]
    [else (INDEX_RETRIVER player_in_use (rest game_state) (+ 1 index))]
    )
  )

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;GET_PLAYER is used inside GAME_STATE_CREATOR to assure the existance of the user that needs to be gotten
;;;;;;Will be called twice inside big-bang in order to get the current user that plays

;; Data Types
;;;;;;;;;;;;;;

; GAME_STATE_CREATOR:
; player_name is a String
; game_state is a Struct
; make-player is a Struct
; GET_PLAYER is a function
; 
; interpretation: a function that create a new player and check if
;                 there is already a player in the game_state (List<Players>)

;; I/O
; GAME_STATE_CREATOR: String -> void
; is a function to create a new player

; Header:
; (define (GAME_STATE_CREATOR player_name) 0)

;; Examples:


;; Template
;(define (GAME_STATE_CREATOR player_name)
;  (cond
;    [(... (CHECK ... game_state ... player_name) #false)
;    (cond
;    [(... (length ... game_state))
;     (set! ... game_state ... (append ... game_state ... (list (make-player ... player_name ...))))]
;     [else ... (set! ... game_state ... (cons (make-player ... player_name ... ) ... '()))]
;    )]
;    [else ... (GET_PLAYER ... game_state ... player_name)] 
;    ))

;; Code
(define (GAME_STATE_CREATOR player_name)
  (cond
    [(equal? (CHECK game_state player_name) #false)
     (cond
       [(< 0 (length game_state))
        (set! game_state (append game_state (list (make-player player_name 100 (render 0) 0))))]
       [else (set! game_state (cons (make-player player_name 100 (render 0) 0)'()))]
       )]
    [else (GET_PLAYER game_state player_name)] 
    ))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Data Types
;;;;;;;;;;;;;;

; STRUCT_LIST_UPDATER is a function
; INDEX_RETRIVER is a function
; game_state is a Structure
; player_in_use is a Structure
; player-balance is a Number
; player-name is a String
; make-player is a Structure
;
; interpretation: it allows to update the structure of a List

;; I/O
;;;;;;;;;;;;

; STRUCT_LIST_UPDATER : List<Struct> -> (void)
; The function take a List of Structures as input and gives void.

; Header:
; (define (STRUCT_LIST_UPDATER) (void) )

;; Template
; (define ... (... STRUCT_LIST_UPDATER ...)
;   (begin
;          ( ... (set! ... player_in_use ... (make-player ... (player-name ... player_in_use) ... (+ ... (player-balance ... player_in_use) ... balance2))) (void))
;          (... game_state ... (list-set ... game_state ... (INDEX_RETRIVER ... player_in_use ...) ... player_in_use))   
;          (set! ... ...)
;          (... (... string-append .... (number->string ... ( ... player-balance ... player_in_use ... )) ...))
;          (if (... #true #true) ... player_in_use ... (#false)) 
;    ))

;; Code
(define (STRUCT_LIST_UPDATER)
  (begin
    (equal? (set! player_in_use (make-player (player-name player_in_use) (+ (player-balance player_in_use ) balance2) (render 0) 0)) (void))
    (set! game_state (list-set game_state (INDEX_RETRIVER player_in_use game_state 0)  player_in_use))
    (set! balance2 0)
    (printf (string-append (number->string (player-balance player_in_use)) " \n"))
    (if(equal? #true #true) player_in_use (#false)) 
    ))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;FAILED ATTEMPT SKELETON;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
                                   
#|
(define (GET player_name) (string-append player_name name_string)) 

(define (add_player player_name)
  (cond
    [(equal? (CHECK player_name) #false) (begin (make-player player_name(player_name 150 "" 0))
                                                (append game_state (list player_name))
                                                (string-append name_string player_name))

    ]
    [else (GET player_name)]
    ))
(define (CHECK player_name_input)
  (member player_name_input game_state))
|#

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

#|
 ;;;;;;;;;;;;;;;;;;;;;;;;;
        DICE GAME
 ;;;;;;;;;;;;;;;;;;;;;;;;;
|#

;; Data Types
;;;;;;;;;;;;;;

; Dice_game is a function to play dices
; a, b, c and x, y, z are Numbers
;
; interpretation: Dice_game is a funtion that takes random Numbers inside a pre-defined list and gives (void)

;; I/O
;;;;;;;;;;;;

; dice_game : List<Numbers> -> (void)
;

; Header:
; (define (dice_game) (void))

;; Examples:
; The test has been done manually because the function is random and is
; based on randomly generated non-negative integers that just print out a result.


;;Template
; (define (dice_game)
;  (let ([... (... random ...)] [... (... random ...)] [... (... random ...)]
;        [... (... random ...)] [... (... random ...)] [... (... random ...)])
;    (cond
;      [(or
;        (and
;         (or ( ... (+ ... ...) ...) ( ... (+ ... ...) ...))
;         (or ( ... (+ ... ...) ...) ( ... (+ ... ...) ...))
;         )
;        (and
;         (or ( ... (+ ... ...) ...) ( ... (+ ... ...) ...) ( ... (+ ... ...) ...))
;         (or ( ... (+ ... ...) ...) (... (+ ... ...) ...) ( ... (+ ... ...) ...))
;         )
;        ) (...)]
;      [(or ( ... (+ ... ...) ...) ( ... (+ ... ...) ...))
;       (... ...)]
;      [(or (... (+ ... ...) ...) ( ... (+ ... ...) ...))
;       (... ...)]
;      [(or ( ... (+ ... ...) ...) ( ... (+ ... ...) ...) ( ... (+ ... ...) ...))
;       (... ...)]
;      [(or ( ... (+ ... ...) ...) ( ... (+ ... ...) ...) ( ... (+ ... ...) ...))
;       (... ...)]
;
;      [else ...
;       (cond
;         [(or
;           (and
;            (or (... (+ ... (+ ... ...)) ...) (... (+ ... (+ ... ...)) ...))
;            (or (... (+ ... (+ ... ...)) ...) (... (+ ... (+ ... ...)) ...))
;           )
;           (and
;            (or (... (+ ... (+ ... ...)) ...) (... (+ ... (+ ... ...)) ...) (... (+ ... (+ ... ...)) ...))
;            (or (... (+ ... (+ ... ...)) ...) (... (+ ... (+ ... ...)) ...) (... (+ ... (+ ... ...)) ...))
;           )
;           
;           )(... ...)]
;         [(or (... (+ ... (+ ... ...)) 7) (... (+ ... (+ ... ...)) ...)) 
;          (... ...)]
;         [(or (... (+ ... (+ ... ...)) 7) (... (+ ... (+ ... ...)) ...))
;          (... ...)]
;         [(or (... (+ ... (+ ... ...)) ...) (... (+ ... (+ ... ...)) ...) (... (+ ... (+ ... ...)) ...))
;          (... ...)]
;         [(or (... (+ ... (+ ... ...)) ...) (... (+ ... (+ ... ...)) ...) (... (+ ... (+ ... ...)) ...))
;          (... ...)]
;         [else ... (... ...)]
;         ) 
;        ]
;      )
;    )
;  )
 
;;Code
(define (dice_game)
  (let ([a (random 1 7)] [b (random 1 7)] [c (random 1 7)]
                         [x (random 1 7)] [y (random 1 7)] [z (random 1 7)])
    (cond
      [(or
        (and
         (or (equal? (+ a b) 7) (equal? (+ a b) 11))
         (or (equal? (+ x y) 7) (equal? (+ x y) 11))
         )
        (and
         (or (equal? (+ a b) 2) (equal? (+ a b) 3) (equal? (+ a b) 12))
         (or (equal? (+ x y) 2) (equal? (+ x y) 3) (equal? (+ x y) 12))
         )
        ) (begin (set! balance2 (+ balance2 0) )
                 (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (DICES a b c) 0))
                 (if (equal? #true #true) player_in_use #false))]
      [(or (equal? (+ a b) 7) (equal? (+ a b) 11))
       (begin (set! balance2 (+ balance2 50) )
              (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (DICES a b c) 0))
              (if (equal? #true #true) player_in_use #false))]
      [(or (equal? (+ x y) 7) (equal? (+ x y) 11))
       (begin (set! balance2 (- balance2 10) )
              (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (DICES a b c) 0))
              (if (equal? #true #true) player_in_use #false))]
      [(or (equal? (+ a b) 2) (equal? (+ a b) 3) (equal? (+ a b) 12))
       (begin (set! balance2 (- balance2 10) )
              (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (DICES a b c) 0))
              (if (equal? #true #true) player_in_use #false))]
      [(or (equal? (+ x y) 2) (equal? (+ x y) 3) (equal? (+ x y) 12))
       (begin (set! balance2 (+ balance2 50) )
              (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (DICES a b c) 0))
              (if (equal? #true #true) player_in_use #false))]
 
      [else
       (cond
         [(or
           (and
            (or (equal? (+ a (+ b c)) 7) (equal? (+ a (+ b c)) 11))
            (or (equal? (+ x (+ y z)) 7) (equal? (+ x (+ y z)) 11))
            )
           (and
            (or (equal? (+ a (+ b c)) 2) (equal? (+ a (+ b c)) 3) (equal? (+ a (+ b c)) 12))
            (or (equal? (+ x (+ y z)) 2) (equal? (+ x (+ y z)) 3) (equal? (+ x (+ y z)) 12))
            )
           
           )(begin (set! balance2 (+ balance2 0) )
                   (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (DICES a b c) 0))
                   (if (equal? #true #true) player_in_use #false))]
         [(or (equal? (+ a(+ c b)) 7) (equal? (+ a(+ c b)) 11)) 
          (begin (set! balance2 (+ balance2 25) )
                 (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (DICES a b c) 0))
                 (if (equal? #true #true) player_in_use #false))]
         [(or (equal? (+ x(+ z y)) 7) (equal? (+ x(+ z y)) 11))
          (begin (set! balance2 (- balance2 10) )
                 (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (DICES a b c) 0))
                 (if (equal? #true #true) player_in_use #false))]
         [(or (equal? (+ a(+ c b)) 2) (equal? (+ a(+ c b)) 3) (equal? (+ a (+ c b)) 12))
          (begin (set! balance2 (- balance2 10) )
                 (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (DICES a b c) 0))
                 (if (equal? #true #true) player_in_use #false))]
         [(or (equal? (+ x (+ z y)) 2) (equal? (+ x (+ z y)) 3) (equal? (+ x (+ z y)) 12))
          (begin (set! balance2 (+ balance2 25) )
                 (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (DICES a b c) 0))
                 (if (equal? #true #true) player_in_use #false))]
         [else (begin (set! balance2 (+ balance2 0) )
                      (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (DICES a b c) 0))
                      (if (equal? #true #true) player_in_use #false))]
         ) 
       ]
      )
    )
  )
 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

#|
 ;;;;;;;;;;;;;;;;;;;;;;;;;
        SLOTS GAME
 ;;;;;;;;;;;;;;;;;;;;;;;;;
|#

;; Data Types
;;;;;;;;;;;;;;

; slots is a function to play the slot machine game
; a, b, c, d, and e are Numbers
; random is a built-in function to pick a random Number
; interpretation: slots is a funtion that takes a random Number
;                 from 1 to 5 and outputs (void)

;; I/O
;;;;;;;;;;;;

; slots : List<Numbers> -> (void)

; Header:
; (define (slots) (void) )

;; Examples:
; The test has been done manually because the function is random and is
; based on randomly generated non-negative integers that just print out a result.

;; Template
;(define (slots)
;  (let ([... a ... (random ...)] [... b ...(random ...)] [... c ...(random ...)] [... d ...(random ...)] [... e ... (random ...)])
;    (cond
;      [
;      (and ( ... ...) ( ... ...) ( ... ...) ( ... ...))
;      (... ...)
;      ]
;      [(or
;        (and ( ... ...) ( ... ...) ( ... ...))     (and ( ... ...) ( ... ...) ( ... ...))    
;        (and ( ... ...) ( ... ...) ( ... ...))    
;        (and ( ... ...) ( ... ...) ( ... ...))
;        (and ( ... ...) ( ... ...) ( ... ...))
;      )
;        (... ...)]
;      [(or
;        (and ( ... ...) ( ... ...))      (and ( ... ...) ( ... ...))    (and ( ... ...) ( ... ...)) 
;        (and ( ... ...) ( ... ...))      (and ( ... ...) ( ... ...))
;        (and ( ... ...) ( ... ...))      
;
;        (and ( ... ...) ( ... ...))      (and ( ... ...) ( ... ...))
;        (and (... ...) ( ... ...))      
;
;        (and ( ... ...) (... ...))
;       )(... ....)]
;      [(or
;        ( ... ...)      ( ... ...)       ( ... ...)       ( ... ...) 
;        ( ... ...)      ( ... ...)       ( ... ...)
;        ( ... ...)      ( ... ...) 
;        ( ... ...)
;      )(... ...]
;      [else ... (... ...)]
;     )
;   )  
;; )

;; Code

(define (slots)
  (let ([a (random 1 7)] [b (random 1 7)] [c (random 1 7)] [d (random 1 7)] [e (random 1 7)])
    (cond
      [
       (and (equal? a b) (equal? b c) (equal? c d) (equal? d e))                                                ; The case for all 5 being the same number
       (begin (set! balance2 (+ balance2 5000) )
              (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (SLOT a b c d e) 0))
              (if (equal? #true #true) player_in_use #false)) ;x500
       ]
      [(or
        (and (equal? a b) (equal? b c) (equal? c d))     (and (equal? b c) (equal? c d) (equal? d e))           ;All cases for pair_of_4 win e.g:(2,2,3,2,2)     
        (and (equal? a b) (equal? b d) (equal? d e))    
        (and (equal? a c) (equal? c d) (equal? d e))
        (and (equal? a b) (equal? b c) (equal? c e))
        )(begin (set! balance2 (+ balance2 500) )
                (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (SLOT a b c d e) 0))
                (if (equal? #true #true) player_in_use #false))];x50
      [(or
        (and (equal? a b) (equal? b c))      (and (equal? a c) (equal? c d))    (and (equal? a d) (equal? d e)) ;All cases for pair_of_3 win e.g:(2,2,3,2,5)
        (and (equal? a b) (equal? b d))      (and (equal? a c) (equal? c e))
        (and (equal? a b) (equal? b e))      

        (and (equal? b c) (equal? c d))      (and (equal? b d) (equal? d e))
        (and (equal? b c) (equal? c e))      

        (and (equal? c d) (equal? d e))
        )(begin (set! balance2 (+ balance2 15) )
                (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (SLOT a b c d e) 0))
                (if (equal? #true #true) player_in_use #false))];x1.5
      [(or
        (equal? a b)      (equal? b c)       (equal? c d)       (equal? d e)                                     ;All cases for pair win e.g:(2,2,3,4,5)
        (equal? a c)      (equal? b d)       (equal? c e)
        (equal? a d)      (equal? b e) 
        (equal? a e)
        )(begin (set! balance2 (- balance2 5) )
                (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (SLOT a b c d e) 0))
                (if (equal? #true #true) player_in_use #false))];x0.5
      [else (begin (set! balance2 (- balance2 10) )
                   (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (SLOT a b c d e) 0))
                   (if (equal? #true #true) player_in_use #false))]
      )
    )  
  )
 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

#|
 ;;;;;;;;;;;;;;;;;;;;;;;;;
        ROULETTE COLOUR
 ;;;;;;;;;;;;;;;;;;;;;;;;;
|#

;; Data Types
;;;;;;;;;;;;;;

; roulette_color:
; color is a Number (0 or 1)
; a is Number
;
; interpretation: a function that take a random numeber and if the result
;                 is even=red and if it's odd=black.

;; I/O
;;;;;;;;;;;;

; roulette_color : Number -> Number

; Header:
;(define (roulette_color color) 0)

;; Examples


;; Template

;(define (roulette_color color)               
;  (let ... ([... a ... (random ... ...)])
;    (cond
;      [(... a ...) (begin ... (set! .... (- ... ...) ...)
;                           (set! ... player_in_use ... (make-player ... (player-name ... player_in_use) ... (player-balance ... player_in_use ...) (ROULETTE-COLORS ... a ...) ...))
;                           (if (...  #true #true) ... player_in_use ... #false))]
;      [(... color (modulo ... a ...)) (begin ... (set! ... (+ ... ...) ... )
;                                          (set! ... player_in_use ... (make-player ... (player-name ... player_in_use ...) ... (player-balance ... player_in_use ...) (ROULETTE-COLORS ... a ...) ...))
;                                          (if (... #true #true) ... player_in_use ... #false))] 
;      [else ... (begin ... (set! ... (- ... ...) ... )
;                   (set! ... player_in_use ... (make-player ... (player-name ... player_in_use ...) ... (player-balance ... player_in_use ...) (ROULETTE-COLORS ... a ...) ...))
;                   (if (... #true #true) ... player_in_use ... #false))]
;      )
;    )
;  )

;Code
(define (roulette_color color)                   ; color is 0 for red, 1 for black
  (let ([a (random 0 37)])
    (cond
      [(equal? a 0) (begin (set! balance2 (- balance2 10) )
                           (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (ROULETTE-COLORS a) 0))
                           (if (equal? #true #true) player_in_use #false))]
      [(equal? color (modulo a 2)) (begin (set! balance2 (+ balance2 15) )
                                          (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (ROULETTE-COLORS a) 0))
                                          (if (equal? #true #true) player_in_use #false))]  ; x 1.5
      [else (begin (set! balance2 (- balance2 10) )
                   (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (ROULETTE-COLORS a) 0))
                   (if (equal? #true #true) player_in_use #false))]
      )
    )
  )

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

#|
 ;;;;;;;;;;;;;;;;;;;;;;;;;
        ROULETTE NUMBER
 ;;;;;;;;;;;;;;;;;;;;;;;;;
|#
;; Data Types
;;;;;;;;;;;;;;

; roulette_number:
; add1 is a function
; rnd is a random picker function
; bets is a NonnegativeInteger
; check_roulette is a checker
; counter is a counter function
;
; interpretation: roulette_number is a function that simulate the roulette game allowing you to play and bet on number

;; I/O
;;;;;;;;;;;;

; check_roulette :  List<Numbers> Number Number -> Number 
;
;

; Header:
; (define (check_roulette bets rnd counter) counter)

;; Examples
; "The test has been done manually because the function is random and is
; based on randomly generated non-negative integers that just print out a result."

;; Template
;(define (check_roulette ... bets ... rnd ... counter)
;  (cond
;    [(... rnd (first ... bets ...)) (check_roulette ... (rest ... bets ...) ... rnd ... (add1 ... counter ...))] 
;    [(... (rest ... bets ...)) ... counter ...]
;    [else ... (check_roulette ... (rest ... bets ...) ... rnd ... counter ...)]
;   ))

;;Code
(define (check_roulette bets rnd counter)
  (cond
    [(equal? rnd (first bets)) (check_roulette (rest bets) rnd (add1 counter))] 
    [(empty? (rest bets)) counter]
    [else (check_roulette (rest bets) rnd counter)]))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Data Types
;;;;;;;;;;;;;;

; roulette_number:
; bet_number is a Number
; random is a build-in function to extract a randomly Number
; balance2 is a Struct
; a is a Number
;
; interpretation: is a function that check if the player won and updates the balance

;; I/O
;;;;;;;;;;;;

; Number Number  -> (void)

; Header:
; (define (roulette_number bet_number) 0)

;;Template
;(define (roulette_number bet_number)
;  (let ([... (random ... ...)])
;    (set! ... (- (* ... (check_roulette ... bet_number ... ...)) ... (* ... (- (length ... bet_number) ... (check_roulette ... bet_number ... ...))
;    (set! ... player_in_use ... (make-player (player-name ... player_in_use) (player-balance ... player_in_use) (ROULETTE ... a ...) ...))
;           (if (... #true #true) ... player_in_use ... #false))
;    ))

;;Code
(define (roulette_number bet_number)
  (let ([a (random 0 37)])
    (begin (set! balance2 (- (* 100 (check_roulette bet_number a 0)) (* 10 (- (length bet_number) (check_roulette bet_number a 0) 0))))
           (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (ROULETTE a) 0))
           (if (equal? #true #true) player_in_use #false))
    ))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;rrr;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Data Types
;;;;;;;;;;;;;;

;
;
; interpretation: is a function that connect all the function and games to make the program run

;; I/O

;   :    --> 

; Header:
; (define (handle-key current_player key) ... )

;;Template

;(define (handle-key current_player key)
;  (cond
;    [(... key "...") (slots)]               
;    [(... key "...") (dice_game)]          
;    [(... key "...") (roulette_color ...)] 
;    [(... key "...") (roulette_color ...)]    
;    [(... key "...") (STRUCT_LIST_UPDATER)] 
;    [(... key "...") (begin ... (... (set! ... player_in_use ... (make-player ... (player-name ... player_in_use ...) (player-balance ... player_in_use ...) (player-screen ... player_in_use ...) ... (read-line))) ... (void)) ... player_in_use ...)]
;    [(... key "...") (roulette_number ... (list ... (player-bet_number ... player_in_use ...)))]
;    [else ... player_in_use ...]))

;;Code
(define (handle-key current_player key)
  (cond
    ;[(equal? key "escape") (cancel-line appstate)]
    [(equal? key "s") (slots)]               ;to play slot machines once
    [(equal? key "d") (dice_game)]           ;to play dice game once
    [(equal? key "0") (roulette_color 0)]    ;to bet on red in roulette and play once with that bet
    [(equal? key "1") (roulette_color 1)]    ;to bet on black in roulette and play once with that bet
    [(equal? key "q") (STRUCT_LIST_UPDATER)] ;to save your earnings to your profile and print your balance in the console
    [(equal? key "b") (begin (equal? (set! player_in_use (make-player (player-name player_in_use) (player-balance player_in_use) (player-screen player_in_use) (read-line))) (void)) player_in_use)]
    [(equal? key "r") (roulette_number (list (player-bet_number player_in_use)))]

    [else player_in_use]))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;ssaaaaasrrr;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Data Types
;;;;;;;;;;;;;;

; 
;
; interpretation: 

;; I/O

;   :    --> 

; Header:
; (define (main current_player) ...)

;;Template
;(define (main current_player)
;  (big-bang  ... current_player ...
;    [to-draw ... CRender ...]
;    [on-key ... handle-key ...]
;    ))

;;Code
(define (main current_player)
  (big-bang current_player
    [to-draw CRender]
    [on-key handle-key]
    ))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; ;WORK IN PROGRESS, ADDITIONAL PARTS AND FEATURES THAT WERE PUT ON HOLD 
;  
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; 
; ; drawing a rhombus base for BLACKJACK
; (define BJ-BASE1 (rhombus 550 200 "solid" "Crimson"))
; (define BJ-BASE2 (rhombus 500 200 "solid" "Cornsilk"))
; 
; (define BJ-BASE (overlay
;                  BJ-BASE2
;                  BJ-BASE1))
; 
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;  
; ; drawing BLACKJACK text
; (define BJ-TEXT (text "BLACKJACK" 90 "Red"))
; 
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; 
; ; complete BLACKJACK image
; (define BJ (place-image
;             BJ-TEXT
;             540 107
;             BJ-BASE))
; 
; (define X-BJ 750)
; (define Y-BJ (* HEIGHT-OF-SCENE 0.45))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; drawing BALANCE BOX
;(define BALANCE (text "Balance:" 30 "Black"))
;
;(define BBOXW (rectangle 200 50 "solid" "White"))
;(define (BTEXT a)  (printf (text (number->string a) 30 "Black")))
;
;(define (BBOX b) (place-image
;              (BTEXT b) 
;              65 25
;              BBOXW))
;
;(define (BALANCE-BOX c) (underlay/xy
;                     (render 1)
;                     450 375
;                     (overlay/xy
;                     BALANCE
;                     125 -10
;                     (BBOX b))))

;(define X-BALANCE-BOX 1135)
;(define Y-BALANCE-BOX (* HEIGHT-OF-SCENE 0.05))
; 
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; 
; ;CARD DECK
; ; CARD BASE already defined in BLACKJACK section
; 
; ; drawing an empty card
; (define (CARD-TEXT number color) (text number 50 color))
; (define (CARD-TEXT1 number color) (text number 20 color))
; (define (CARD-TEXT2 number color) (rotate 180 (text number 20 color)))
; (define (CARD number color) (place-images
;                              (list (CARD-TEXT number color)
;                                    (CARD-TEXT1 number color)
;                                    (CARD-TEXT2 number color))
;                              (list (make-posn 50 85)
;                                    (make-posn 15 20)
;                                    (make-posn 85 150))
;                              CARD-BASE))
; 
; ; drawing black cards in a deck
; (define AB-CARD (CARD "A" "Black"))
; (define 1B-CARD (CARD "1" "Black"))
; (define 2B-CARD (CARD "2" "Black"))
; (define 3B-CARD (CARD "3" "Black"))
; (define 4B-CARD (CARD "4" "Black"))
; (define 5B-CARD (CARD "5" "Black"))
; (define 6B-CARD (CARD "6" "Black"))
; (define 7B-CARD (CARD "7" "Black"))
; (define 8B-CARD (CARD "8" "Black"))
; (define 9B-CARD (CARD "9" "Black"))
; (define 10B-CARD (CARD "10" "Black"))
; ; BLACK J card is already defined in BLACKJACK section
; (define QB-CARD (CARD "Q" "Black"))
; (define KB-CARD (CARD "K" "Black"))
; 
; ; drawing red cards in a deck
; ; red ACE card is already defined in BLACKJACK section
; (define 1R-CARD (CARD "1" "Red"))
; (define 2R-CARD (CARD "2" "Red"))
; (define 3R-CARD (CARD "3" "Red"))
; (define 4R-CARD (CARD "4" "Red"))
; (define 5R-CARD (CARD "5" "Red"))
; (define 6R-CARD (CARD "6" "Red"))
; (define 7R-CARD (CARD "7" "Red"))
; (define 8R-CARD (CARD "8" "Red"))
; (define 9R-CARD (CARD "9" "Red"))
; (define 10R-CARD (CARD "10" "Red"))
; (define JR-CARD (CARD "J" "Red"))
; (define QR-CARD (CARD "Q" "Red"))
; (define KR-CARD (CARD "K" "Red"))
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;; drawing NAME BOX
;(define NAME (text "Name:" 30 "Black"))
;
;(define NBOXW (rectangle 300 50 "solid" "White"))
;(define NTEXT (text (player-name player_in_use) 30 "Black"))
;
;(define NBOX  (place-image
;               NTEXT
;               120 25
;               NBOXW))
;
;(define NAME-BOX (overlay/xy
;                  NAME
;                  95 -10
;                  NBOX))          
;
;(define X-NAME-BOX 400)
;(define Y-NAME-BOX (* HEIGHT-OF-SCENE 0.05))
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;; drawing CURRENT BET
;(define CB-BOXw (rectangle 200 50 "solid" "White"))
;(define CB-TEXT (text "Current Bet" 30 "Black"))
;
;(define CB-BOX (place-image
;                CB-TEXT
;                100 25
;                CB-BOXw))
;
;(define BET1 (text "1 for 1$" 30 "White"))
;(define BET2 (text "2 for 5$" 30 "White"))
;(define BET3 (text "3 for 10$" 30 "White"))
;(define BET4 (text "4 for 50$" 30 "White"))
;(define BET5 (text "5 for 100$" 30 "White"))
;
;(define BETS (overlay/xy
;              (overlay/xy
;               (overlay/xy
;                (overlay/xy
;                 (overlay/xy
;                  BET5
;                  0 -50
;                  BET4)
;                 0 -50
;                 BET3)
;                0 -50
;                BET2)
;               0 -50
;               BET1)
;              -40 -60
;              CB-BOX))
;
;(define X-BETS 1350)
;(define Y-BETS 300)
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;; drawing a rectangle base for WIN
;(define WIN-BASE1 (rectangle 300 150 "solid" "Gold"))
;(define WIN-BASE2 (rectangle 275 125 "solid" "Crimson"))
;
;(define WIN-BASE (overlay
;                  WIN-BASE2
;                  WIN-BASE1))
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;; drawing WIN text
;(define WIN-TEXT (text "YOU WIN!" 50 "Gold"))
;(define WIN-HM (text "[won $$$]" 35 "Snow"))
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;; complete WIN image
;(define WIN (place-images
;             (list
;              WIN-TEXT
;              WIN-HM)
;             (list
;              (make-posn 150 65)
;              (make-posn 150 110))
;             WIN-BASE))
;
;(define X-WIN 750)
;(define Y-WIN (* HEIGHT-OF-SCENE 0.5))

;; defining CARDS to output visual cards
;(define (CARDS a b c)
;  (overlay/xy
;   (scale 0.75 BJ)
;   -345 -200
;   (underlay/xy
;    (render 1)
;    560 400
;    (overlay/xy
;     (overlay/xy
;      (cond
;        [(equal? a 1) (cond
;                        [(< (random) 0.5) AB-CARD]
;                        [else AR-CARD])]
;        [(equal? a 2) (cond
;                        [(< (random) 0.5) 2B-CARD]
;                        [else 2R-CARD])]
;        [(equal? a 3) (cond
;                        [(< (random) 0.5) 3B-CARD]
;                        [else 3R-CARD])]
;        [(equal? a 4) (cond
;                        [(< (random) 0.5) 4B-CARD]
;                        [else 4R-CARD])]
;        [(equal? a 5) (cond
;                        [(< (random) 0.5) 5B-CARD]
;                        [else 5R-CARD])]
;        [(equal? a 6) (cond
;                        [(< (random) 0.5) 6R-CARD]
;                        [else 6B-CARD])]
;        [(equal? a 7) (cond
;                        [(< (random) 0.5) 7R-CARD]
;                        [else 7B-CARD])]
;        [(equal? a 8) (cond
;                        [(< (random) 0.5) 8R-CARD]
;                        [else 8B-CARD])]
;        [(equal? a 9) (cond
;                        [(< (random) 0.5) 9R-CARD]
;                        [else 9B-CARD])]
;        [(equal? a 10) (cond
;                         [(< (random) 0.125) 10R-CARD]
;                         [(< (random) 0.25) 10B-CARD]
;                         [(< (random) 0.375) JR-CARD]
;                         [(< (random) 0.5) JB-CARD]
;                         [(< (random) 0.625) QR-CARD]
;                         [(< (random) 0.75) QB-CARD]
;                         [(< (random) 0.875) KR-CARD]
;                         [else KB-CARD])])
;      130 0
;      (cond
;        [(equal? b 1) (cond
;                        [(< (random) 0.5) AR-CARD]
;                        [else AB-CARD])]
;        [(equal? b 2) (cond
;                        [(< (random) 0.5) 2R-CARD]
;                        [else 2B-CARD])]
;        [(equal? b 3) (cond
;                        [(< (random) 0.5) 3R-CARD]
;                        [else 3B-CARD])]
;        [(equal? b 4) (cond
;                        [(< (random) 0.5) 4R-CARD]
;                        [else 4B-CARD])]
;        [(equal? b 5) (cond
;                        [(< (random) 0.5) 5R-CARD]
;                        [else 5B-CARD])]
;        [(equal? b 6) (cond
;                        [(< (random) 0.5) 6R-CARD]
;                        [else 6B-CARD])]
;        [(equal? b 7) (cond
;                        [(< (random) 0.5) 7R-CARD]
;                        [else 7B-CARD])]
;        [(equal? b 8) (cond
;                        [(< (random) 0.5) 8R-CARD]
;                        [else 8B-CARD])]
;        [(equal? b 9) (cond
;                        [(< (random) 0.5) 9R-CARD]
;                        [else 9B-CARD])]
;        [(equal? b 10) (cond
;                         [(< (random) 0.125) 10R-CARD]
;                         [(< (random) 0.25) 10B-CARD]
;                         [(< (random) 0.375) JR-CARD]
;                         [(< (random) 0.5) JB-CARD]
;                         [(< (random) 0.625) QR-CARD]
;                         [(< (random) 0.75) QB-CARD]
;                         [(< (random) 0.875) KR-CARD]
;                         [else KB-CARD])]))
;     260 0
;     (cond
;       [(equal? c 1) (cond
;                       [(< (random) 0.5) AR-CARD]
;                       [else AB-CARD])]
;       [(equal? c 2) (cond
;                       [(< (random) 0.5) 2R-CARD]
;                       [else 2B-CARD])]
;       [(equal? c 3) (cond
;                       [(< (random) 0.5) 3R-CARD]
;                       [else 3B-CARD])]
;       [(equal? c 4) (cond
;                       [(< (random) 0.5) 4R-CARD]
;                       [else 4B-CARD])]
;       [(equal? c 5) (cond
;                       [(< (random) 0.5) 5R-CARD]
;                       [else 5B-CARD])]
;       [(equal? c 6) (cond
;                       [(< (random) 0.5) 6R-CARD]
;                       [else 6B-CARD])]
;       [(equal? c 7) (cond
;                       [(< (random) 0.5) 7R-CARD]
;                       [else 7B-CARD])]
;       [(equal? c 8) (cond
;                       [(< (random) 0.5) 8R-CARD]
;                       [else 8B-CARD])]
;       [(equal? c 9) (cond
;                       [(< (random) 0.5) 9R-CARD]
;                       [else 9B-CARD])]
;       [(equal? c 10) (cond
;                        [(< (random) 0.125) 10R-CARD]
;                        [(< (random) 0.25) 10B-CARD]
;                        [(< (random) 0.375) JR-CARD]
;                        [(< (random) 0.5) JB-CARD]
;                        [(< (random) 0.625) QR-CARD]
;                        [(< (random) 0.75) QB-CARD]
;                        [(< (random) 0.875) KR-CARD]
;                        [else KB-CARD])])))))
