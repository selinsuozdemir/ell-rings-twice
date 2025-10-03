//
//  StoryStructer.swift
//  Bell Rings Twice
//
//  Created by Selin Su Özdemir on 29.07.2025.
//

struct StoryStructer {
    var StoryText: String
    var firstChoice: String
    var secondChoice: String
    var choiceOneDestination: Int
    var choiceTwoDestination: Int
    
    init(st: String, c1: String, c2: String, choiceOneDestination: Int, choiceTwoDestination: Int) {
        StoryText = st
        firstChoice = c1
        secondChoice = c2
        self.choiceOneDestination = choiceOneDestination
        self.choiceTwoDestination = choiceTwoDestination
    }
}
