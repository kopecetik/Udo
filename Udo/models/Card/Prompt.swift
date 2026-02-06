//
//  Prompt.swift
//  Udo
//
//  Created by KB on 12/10/25.
//

import Foundation


struct Prompt {
    let info: String
    let userActions: [PromptActions]
    
}

//Need to link cases to actual actions like pulling up a drawing thing or another pop-up menu for create npc or object with their own stucts
//At somepoint need to figure out how to take images an pixalate them but later date
enum PromptActions{
    case Draw, NewProject, CurrentProjects, CreateNPC, CurrentNPCs, CreateObject, Story, NewScarcity, CurrentScarcities, NewAbundance, CurrentAbundances, Discuss
    
}
// UserActions should be separate from the total amount of game options to keep track ofwhat is be created with the prompts
enum GameActions{
    case IncrementDice, PauseDice
}
