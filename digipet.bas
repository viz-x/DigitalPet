' ============================================
' DIGITAL PET - A Tamagotchi-style QBasic Game
' Compatible with FreeBASIC in QB mode
' Run with: fbc -lang qb digipet.bas
' ============================================

#lang "qb"

' --- Variable Declarations ---
DIM hunger AS INTEGER      ' Pet hunger (0-100)
DIM energy AS INTEGER      ' Pet energy (0-100)
DIM happiness AS INTEGER   ' Pet happiness (0-100)
DIM age AS INTEGER         ' Pet age in turns
DIM gameOver AS INTEGER    ' Flag for game over
DIM choice AS STRING       ' User menu choice
DIM tickCounter AS INTEGER ' Time tick counter
DIM petName AS STRING      ' Pet's name

' --- Initialize Game ---
CLS
PRINT "================================"
PRINT "    DIGITAL PET SIMULATOR"
PRINT "================================"
PRINT
PRINT "Welcome to your new digital pet!"
PRINT
INPUT "What will you name your pet"; petName
IF petName = "" THEN petName = "Buddy"

' Starting stats
hunger = 30
energy = 80
happiness = 70
age = 0
gameOver = 0
tickCounter = 0

' --- Main Game Loop ---
DO WHILE gameOver = 0
    ' Increment age counter
    age = age + 1
    tickCounter = tickCounter + 1
    
    ' Time passes - stats change gradually
    IF tickCounter >= 3 THEN
        hunger = hunger + 5
        energy = energy - 3
        happiness = happiness - 2
        tickCounter = 0
    END IF
    
    ' Boundary checks
    IF hunger > 100 THEN hunger = 100
    IF energy < 0 THEN energy = 0
    IF happiness < 0 THEN happiness = 0
    
    ' Display screen
    CLS
    PRINT "================================"
    PRINT "      "; petName; " (Age: "; age; ")"
    PRINT "================================"
    PRINT
    
    ' ASCII Pet Display
    CALL DrawPet(happiness, energy)
    
    PRINT
    PRINT "--- STATUS ---"
    CALL DrawBar("Hunger  ", hunger)
    CALL DrawBar("Energy  ", energy)
    CALL DrawBar("Happiness", happiness)
    PRINT
    
    ' Mood description
    CALL ShowMood(hunger, energy, happiness)
    PRINT
    
    ' Check for game over conditions
    IF hunger >= 95 THEN
        PRINT "Oh no! "; petName; " is starving!"
        PRINT "Your pet has run away to find food..."
        gameOver = 1
        GOTO GameOverScreen
    END IF
    
    IF energy <= 5 AND hunger >= 80 THEN
        PRINT ""; petName; " collapsed from exhaustion!"
        gameOver = 1
        GOTO GameOverScreen
    END IF
    
    IF happiness <= 5 THEN
        PRINT ""; petName; " is too sad and ran away..."
        gameOver = 1
        GOTO GameOverScreen
    END IF
    
    ' Display menu
    PRINT "--- ACTIONS ---"
    PRINT "1. Feed "; petName
    PRINT "2. Let "; petName; " sleep"
    PRINT "3. Play with "; petName
    PRINT "4. Check status"
    PRINT "5. Quit game"
    PRINT
    PRINT "Choose (1-5): ";
    
    ' Get user input
    choice = INPUT$(1)
    
    ' Process choice
    SELECT CASE choice
        CASE "1"
            ' Feed pet
            PRINT "You feed "; petName; " some delicious food!"
            hunger = hunger - 20
            energy = energy - 5
            happiness = happiness + 5
            IF hunger < 0 THEN hunger = 0
            CALL Pause
            
        CASE "2"
            ' Sleep
            PRINT petName; " takes a nice nap... Zzz..."
            energy = energy + 30
            hunger = hunger + 10
            happiness = happiness + 10
            IF energy > 100 THEN energy = 100
            CALL Pause
            
        CASE "3"
            ' Play
            IF energy < 15 THEN
                PRINT petName; " is too tired to play!"
            ELSE
                PRINT "You play with "; petName; "! So much fun!"
                happiness = happiness + 25
                energy = energy - 20
                hunger = hunger + 15
                IF happiness > 100 THEN happiness = 100
            END IF
            CALL Pause
            
        CASE "4"
            ' Just reshow status
            PRINT "Checking on "; petName; "..."
            CALL Pause
            
        CASE "5"
            ' Quit
            PRINT "Are you sure you want to quit? (Y/N)"
            DIM confirm AS STRING
            confirm = INPUT$(1)
            IF confirm = "Y" OR confirm = "y" THEN
                gameOver = 1
            END IF
    END SELECT
    
LOOP

GameOverScreen:
CLS
PRINT "================================"
PRINT "        GAME OVER"
PRINT "================================"
PRINT
PRINT "You took care of "; petName; " for "; age; " turns!"
PRINT
IF happiness > 70 THEN
    PRINT petName; " had a wonderful time with you!"
ELSEIF happiness > 40 THEN
    PRINT petName; " enjoyed your company."
ELSE
    PRINT "Maybe next time take better care!"
END IF
PRINT
PRINT "Thanks for playing!"
PRINT
PRINT "Press any key to exit..."
DIM dummy AS STRING
dummy = INPUT$(1)
END

' ====================================
' SUBROUTINES
' ====================================

' Draw ASCII pet based on mood
SUB DrawPet (h AS INTEGER, e AS INTEGER)
    IF e < 20 THEN
        ' Tired pet
        PRINT "      (- _ -)"
        PRINT "      /|   |\"
        PRINT "       |   |"
        PRINT "      /     \"
    ELSEIF h > 80 THEN
        ' Very happy pet
        PRINT "      (^o^)!"
        PRINT "      /| |\"
        PRINT "       | |"
        PRINT "      /   \"
    ELSEIF h < 30 THEN
        ' Sad pet
        PRINT "      (T_T)"
        PRINT "      /|   |\"
        PRINT "       |   |"
        PRINT "      /     \"
    ELSE
        ' Normal pet
        PRINT "      (^_^)"
        PRINT "      /| |\"
        PRINT "       | |"
        PRINT "      /   \"
    END IF
END SUB

' Draw a status bar
SUB DrawBar (label AS STRING, value AS INTEGER)
    DIM i AS INTEGER
    DIM filled AS INTEGER
    
    PRINT label; ": [";
    
    ' Draw filled portion (using # for filled, . for empty)
    filled = value \ 10
    FOR i = 1 TO 10
        IF i <= filled THEN
            PRINT "#";
        ELSE
            PRINT ".";
        END IF
    NEXT i
    
    PRINT "] "; value; "/100"
END SUB

' Show mood text
SUB ShowMood (h AS INTEGER, e AS INTEGER, hap AS INTEGER)
    IF h > 80 THEN
        PRINT "** Very hungry! **"
    ELSEIF h > 60 THEN
        PRINT "* Getting hungry *"
    END IF
    
    IF e < 20 THEN
        PRINT "** Very tired! **"
    ELSEIF e < 40 THEN
        PRINT "* Feeling sleepy *"
    END IF
    
    IF hap > 80 THEN
        PRINT "** Super happy! **"
    ELSEIF hap < 30 THEN
        PRINT "** Feeling sad **"
    END IF
END SUB

' Simple pause
SUB Pause
    DIM dummy AS STRING
    PRINT
    PRINT "Press any key to continue..."
    dummy = INPUT$(1)
END SUB
