//
//  StoryBrain.swift
//  Bell Rings Twice
//
//  Created by Selin Su Özdemir on 29.07.2025.
//

struct StoryBrain {
    
    let stories = [
        StoryStructer(
            st: "It's 7:15 AM. You receive a text message: 'Don’t come to school. If the bell rings twice, do NOT enter the classroom.' What do you do?",
            c1: "Ignore the warning and go to school.",
            c2: "Stay home and investigate the number.",
            choiceOneDestination: 1,
            choiceTwoDestination: 2
        ),
        
        StoryStructer(
            st: "You arrive at school. It's unusually quiet. Suddenly... the bell rings once... and then a second time.",
            c1: "Enter the classroom anyway.",
            c2: "Go to the principal's office.",
            choiceOneDestination: 3,
            choiceTwoDestination: 4
        ),
        
        StoryStructer(
            st: "You search the number online. It’s tied to a missing student case from 2017. Your screen flickers.",
            c1: "Call the number.",
            c2: "Block the number and forget it.",
            choiceOneDestination: 4,
            choiceTwoDestination: 5
        ),
        
        StoryStructer(
            st: "The classroom is empty. But your name is scratched onto the board in red chalk. A desk creaks open.",
            c1: "Check the desk.",
            c2: "Run out immediately.",
            choiceOneDestination: 5,
            choiceTwoDestination: 6
        ),
        
        StoryStructer(
            st: "The principal’s office is locked. On the door, a photo of your class—but you’re missing from it.",
            c1: "Break into the office.",
            c2: "Check the school basement.",
            choiceOneDestination: 5,
            choiceTwoDestination: 6
        ),
        
        StoryStructer(
            st: "The lights go out. A whisper in the dark says, 'You were warned.'",
            c1: "Restart story.",
            c2: "Exit app.",
            choiceOneDestination: 0,
            choiceTwoDestination: 0
        ),
        
        StoryStructer(
            st: "You run, but every hallway leads back to the classroom. You’re stuck in a loop.",
            c1: "Restart story.",
            c2: "Exit app.",
            choiceOneDestination: 0,
            choiceTwoDestination: 0
        )
    ]
    
    var currentStoryIndex = 0
    
    mutating func updateStory(_ userChoice: String) {
        if userChoice == stories[currentStoryIndex].firstChoice {
            currentStoryIndex = stories[currentStoryIndex].choiceOneDestination
        } else if userChoice == stories[currentStoryIndex].secondChoice {
            currentStoryIndex = stories[currentStoryIndex].choiceTwoDestination
        } else {
            currentStoryIndex = 0
        }
    }

    func getStoryText() -> String {
        return stories[currentStoryIndex].StoryText
    }
    
    func getFirstChoice() -> String {
        return stories[currentStoryIndex].firstChoice
    }

    func getSecondChoice() -> String {
        return stories[currentStoryIndex].secondChoice
    }
}
