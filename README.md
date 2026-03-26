# Lebacards

**Student Name:** WISSAM FAWAZ  
**Student Number:** 240417959
**Course:** COM206
**Instructor:** Asst. Prof. Dr. Deniz Dahman  


## 1. Introduction

### Research Question / Problem Statement
*How can we design an efficient way to display and browse interactive cultural tourism content by leveraging a simple list-based data structure alongside a state-managed mobile user interface?*
    Traditional travel brochures and static websites are often overwhelming and unengaging for modern tourists who just want quick, digestible facts about a destination

### Objective of the Project
The goal is to build a two-screen mobile application in Flutter that decouples tourist data from the user interface. By storing location information in a simple List, the application can be extended with new cities without requiring modifications to the underlying navigation logic.

### Expected Outcome
A fully functional mobile application with two screens: a primary “Flashcard” view and a “Detail” view. The app demonstrates handling user interactions with *GestureDetector*, transferring data between screens via the *Navigator*, and managing state to cycle through different locations.


## 2. Methodology

**As an input for my application I used GestureDetector widget so the interface stays clean and the user keep moving on forward by just tapping on screen and used the Navigator widget to take care of my stack to push the screen the screen on top of the pile then pop it when we go to next destination to show the other pile ***

## PSUEDOCODE

    START PROGRAM
        Load array: lebanonLocations
        Set integer: currentIndex = 0
        Render MainScreen(lebanonLocations[currentIndex])
        LISTEN for UserTap on MainScreen:
            CALL function openDetailScreen()
        FUNCTION openDetailScreen():
            // Pause execution and push new route
            WAIT FOR Navigator to push DetailScreen(lebanonLocations[currentIndex])
        
        SET string: returnFlag = result from DetailScreen
        IF returnFlag == "next" THEN
            UPDATE STATE:
                currentIndex = (currentIndex + 1) % lebanonLocations.length
            END UPDATE
            
            Render MainScreen(lebanonLocations[currentIndex])
        END IF
    END FUNCTION
END PROGRAM


## 3. Technical Implementation
Programming Language: *DART*

NAVIGATION LOGIC:_

    void _flipCard() async {
        // Await pauses the function until the user leaves the detail screen
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LocationDetailScreen(
              title: lebanonLocations[currentIndex]['title']!,
              subtitle: lebanonLocations[currentIndex]['subtitle']!,
              description: lebanonLocations[currentIndex]['description']!,
            ),
          ),
        );

    // If the flag 'next' is returned, update the index and refresh the UI
        if (result == 'next') {
          setState(() {
            // Modulo ensures safe looping through all items in the array
            currentIndex = (currentIndex + 1) % lebanonLocations.length; 
          });
        }
      }

## 4. HOW TO RUN 
-- Ensure having flutter sdk and any mobile emulator running
-- clone repository 
-- after having everything in its spot dont forget to run this code in your terminal to get the fonts and animated text kit to get them fetched to dependencies
-- run the program using (F5) or in terminal write (flutter run) ***make sure vscode is connected to the emulator device or it will not work
