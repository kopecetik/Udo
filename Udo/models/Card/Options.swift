//
//  Prompt.swift
//  Udo
//
//  Created by KB on 7/23/25.
//

import Foundation

struct Options {
    var rank: Rank
    var promptA: String
    var promptB: String
}
//func choosePrompt(opt: String, for card: Card) -> String {
//        // Logic that happens when a prompt is chosen
//        return "You chose \(opt) for \(card.simpleDescription()) in \(card.season.simpleDescription())"
//    }

    /* Reminder inout =
     * Modifying the local variable will also modify the passed-in parameters. Without it, the passed-in parameters will remain the same value.
     * A good use case will be swap function that it will modify the passed-in parameters.
     */
// func shufflePrompts(_ prompts: [Prompt]) -> [Prompts] {
//     prompts = prompts.shuffled()
//    }

//Are prompts that are more "visual based" focused on the player current map?
// Each play also has their deck of cards saved and "shown" to otherp players when pulled

var springPrompts: [Options] =
[
    Options( rank: .Ace, promptA: "What group has the highest status in the community? What must people do to gain inclusion in this group?", promptB: "Are there distinct family units in the community? If so, what family structures are common?"),
    Options(rank: .Two,promptA: "There's a large body of water on the map. Where is it? What does it look like?", promptB: "There's a giant man-made structure on the map. Where is it? Why is it abandon?" ),
    Options(rank: .Three,promptA: "Someone new arrives. Who?", promptB: "Two of the community's younger members get into a fight. What provoked them?"),
    Options(rank:.Four,promptA: "What important and basic tools does the community lack?", promptB: "Where are you storing your food? Why is this risky place to store things?"),
    Options(rank: .Five,promptA: "There is a disquieting legend about this place. What is it?", promptB: "Alarming weather patters destroy something. How and what?"),
    Options(rank: .Six,promptA: "Are there children in the community? If there are, what is their role in the community?", promptB: "How old are the eldest members of the community? What unique needs do they have?"),
    Options(rank: .Seven,promptA: "Where does everyone sleep? Who is unhappy with this arrangement, and why?", promptB: "What natural predators roam this area? Are you safe?"),
    Options(rank: .Eight,promptA: "An old piece of machinery is discovered, broken but perhaps repairable. What is it? What would it be useful for?", promptB: "An old piece of machinery is discovered, cursed and dangerous. How does the community destroy it?"),
    //This one only has the project option -> How to make this happen?
    Options(rank: .Nine,promptA: "A charismatic young girl convinces many to help her with an elaborate scheme. What is it? Who joins her endeavors? Start a project to reflect.", promptB: "A charismatic young girl tries to tempt many into sinful or dangerous activity. Why does she do this? How does the community respond?"),
    Options(rank: .Ten,promptA: "There's another community somehwere on the map. Where are they? What sets them apart from you?", promptB: "What belief or practice helps to unify your community?"),
    Options(rank: .Jack,promptA: "You see a good omen. What is it?", promptB: "You see a bad omen. What isit?"),
    Options(rank: .Queen,promptA: "What's the most beautiful thing in this area?", promptB:"What's the most hideous thing in this area?"),
    Options(rank: .King,promptA: "A young boy starts digging in the ground, and discovers something unexpected. What is it?", promptB: "An old man confesses to past crimes and atrocities. What has he done?")
]


var summerPrompts: [Options] =
[Options(rank: .Ace,promptA: "A contingent within the community demands to be heard. Who are they? What are they asking for?", promptB: "A contingent within the community have acted on their frustrations. What have they damaged, and why did they damage it? Is it permanent?"),
 Options(rank: .Two,promptA: "Someone new arrives. Who? Why are they in distress?", promptB: "Someone leaves the community. Who? What are they looking for?"),
 //Only Project
 Options(rank: .Three, promptA: "Summer is a time for production and tending to the earth. Start a projecy related to food production.", promptB: "Summer is a time for a conquest and the gathering of might. Start a project related to military readiness and conquest."),
 Options(rank: .Four, promptA: "The eldest among you dies. What caused the death?", promptB: "The eldest among you is very sick. Caring for them and searching for a cure requires the help of the entire community. Do not reduce project dice the week."),
 Options(rank: .Five, promptA: "A project finishes early. What led to its early completion?", promptB: "The weather is nice and people can feel the potential all around them. Start a new project."),
 Options(rank: .Six, promptA: "Ousiders arrive in the area. Why are they a threat? How are they vulnerable?", promptB:  "Outsiders arrive in the area. How many? How are they greeted?"),
 Options(rank: .Seven, promptA: "Introduce a mystery at the edge of the map.", promptB: "An unattended situation becomes problematic and scary. What is it? How does it go awry?"),
 Options(rank: .Eight, promptA: "Someone tries to take control of the community by force. Do they succeed? Why do they do this?", promptB: "A headstrong community member decides to put one of their ideas in motion. Start a foolish project."),
 Options(rank: .Nine, promptA: "A project fails. Which one? Why?", promptB: "Something foes foul and supplies are ruined. Add a new scarcity."),
 Options(rank: .Ten, promptA: "You discover a cache of supplies or resources. Add a new Abundance.", promptB: "A Scarcity has gone unaddressed for too long! Start a project that will alleviate that Scarcity."),
 // Choose or create NPC || Project Dice
 Options(rank: .Jack, promptA: "Predators and bad omens are afoot. You are careless, and someone goes missing under ominous circumstances. Who?", promptB: "Predators and bad omens are afoot. What measures do you take to keep everyone safe and under surveillance? Do not reduce project dice this week."),
 
 //Project || Story Telling **Needs logic to check for players projects
 Options(rank: .Queen, promptA: "A project finishes early. Which one? Why?", promptB: "If there are no project under way, boredom leads to a quarrel. A fight breaks out between two people. What is it about?"),

 //** Need logic around disabling button && allowing a player to have 2 action rounds from gameplay
 Options(rank: .King, promptA: "Summer is fleeting. Discard the next two cards and take two actions this week", promptB: ""),
]

var autumnPrompts: [Options] =
[
    
    //There needs to be a 3rd optionfor this prompt
    Options(rank: .Ace, promptA: "The community becomes obsessed with a single project. Which one? Why? Choose one:", promptB: ""),
    
    Options(rank: .Two, promptA: "Someone returns to the community. Who? Where were they?", promptB: "You find a body. Do people recognize who it is? What happend?" ),
    //Show case drop down for npcs or NewProject
    Options(rank: .Three, promptA: "Someone leaves the community after issuing a dire warning. Who? What is the warning?", promptB: "Someone issues a dire warning, and the community leaps into action to avoid disaster. What is the warnign? Start a contentious project that relates to it."),
    
    //NPCs drop down
    Options(rank: .Four, promptA: "The strongest among you dies. What caused the death?", promptB: "The weakest among you dies. Who's to the blame for their death?"),
    
    // Create NPC, storytelling, draw?
    Options(rank: .Five, promptA: "The Parish arrives. Who are they? Why have they chosen your community, and for what?", promptB: "A small gang of marauders is making its way through local terrain. How many are there? What weapons do they carry?"),
    
    //Storytelling, drop down of current projects
    Options(rank: .Six, promptA: "Introduce a dark mystery among the members of the community", promptB: "Conflict flares up among comunity members, and as a result, a project fails."),
    // A: Project die does not get modified. Pull up project description and change it. Figure out the second part of telling the community somehow. B. Add new Scarcities
    Options(rank: .Seven, promptA: "A project just isn't working out as expected. Radically change the nature of this project. When it resolves. you'll be responsible for telling the communtiy how it went. ", promptB: "Something goes foul and supplies are runied. Add a new Scarcity"),
    
    //Storytelling, NPC list, project list
    Options(rank: .Eight, promptA: "Someone sabotages a project, and the project fail as a result. Who did this? Why?", promptB: "Someone is caught trying to sabotage the efforts of the community. How does the community respond?"),
    // List of project and logic to confirm it. NewObject/Storytelling
    Options(rank: .Nine, promptA: "The community works constantly, and as a result a project finishes early.", promptB: " A group goes out to explore the map more throughly, and finds something that had been previously overlooked."),
    
    //New Abundance | NPCS list
    Options(rank: .Ten, promptA: "Harvest is here and plentiful. Add an Abundance.", promptB: "Cold autumn winds drive out your enemies. Remove a threatening force from the map and the area."),
    
    //Current Project list | B. NPc list and stroytelling
    Options(rank: .Jack, promptA: "A project finishes early. Which one? Why?", promptB: "If there are no projects underway, restlessness creates animosity, which leads to violence. Who gets hurt?"),
    //Figure out the mechanics of project dice | Have the options health and fertility show up in scaricity with affects like -1 people
    Options(rank: .Queen, promptA: "Disease spreads through the community. Choose one: You spend the week quarantining and treating the disease. Project dice are not reduced this week.", promptB: "Nobody knows what to do about it. Add 'Health and Fertility' as a Scarcity"),
    //Current project list & abundance list (need to be able to remove it) | NPC list with a needed amount
    Options(rank: .King, promptA: "A natural disaster strikes the area. Choose one: You focus on getting everyone to safety. Remove an Abundance and a project fails.", promptB: "You focus on protecting your supplies and hard work at any cost. Several people die as a result."),
]
/**
 Project dice are what increments a project's time up or down
 */
var winterPrompts: [Options] =
[
    //Remove a project, add an abundance | Project finishes, add a scarcity
    Options(rank: .Ace, promptA: "Now is the time to conserve energy and resources. A project fails, but gain an Abundance.", promptB: "Now is the time for hurried labour and final efforts. A project finishes early, but gain a Scarcity."),
    //REmove a project, project finishes (random or your choice) | Storyline, pause porject increment
    Options(rank: .Two, promptA: "A headstrong community member takes charge of the community's work efforts. A project fails, and then a different project finishes early.", promptB: "A headstrong community member tries to take control of the community. How are they prevented from doing this? Due to conflict, project dice are not reduced this week."),
    // Current project list && Storytelling | New project
    Options(rank: .Three, promptA: "Someone comes up with an ingenious solution to a big problem, and as a result a project finishes early. What was their idea?", promptB: "Someone comes up with a plan to ensure safety and comfort during the coldest months. Start a project related to this."),
    //How could I create an inner chat for players to talk with each other || Story telling -> How would the new stories show up as a notification to other players?
    Options(rank: .Four, promptA: "All the animals and young children are crying and won't stop. Hold a discussion about this, in addition to your regular action for this week.", promptB: "A great atrocity is revealed. What is it? Who uncovers it?"),
    
    //Randomize destroy a foodtype resource -> If there is only one, scarcity | Projects are not incremented**
    Options(rank: .Five, promptA: "Winter elements destroy a food source. If this was your only food source, add a Scarcity. ", promptB: "Winter elements leave everyone cold, tired, and miserable. Project dice are not reduced this week."),
    //All User Projects are decremented by 2 weeks or at the first week (Projects inside starting map vs outside of starting map? | New proejct with option of story and draw actions
    Options(rank: .Six, promptA: "The time has come to consolidate your efforts and your borders. Projects located outside the settlement fail, and all remaining projects are reduced by 2 this week.", promptB: "Someone finds a curious opportunity on the edge of the map. Start a project related to this discovery."),
    // Story-building | make prompt b nil/deactivate the button
    Options(rank: .Seven, promptA: "What is Winter like in this area? How do community members react to the Winter?", promptB: ""),
    //Build in some mechanics that force players to go day by day or something that allows for the week time skip/increment | Show list of current players/maps?
    Options(rank: .Eight, promptA: "Winter is harsh, and desperation gives rise to fear mongering. Choose one: \nSpend the week calming the masses and dispelling their violent sentiments. The week ends immediately.", promptB: "Declare war on someone or something. This starts a new project."),
    //Don't
    Options(rank: .Nine, promptA: "Someone goes missing. They're alone in the Winter elements the person is found. Project Dice are not reduced this week.", promptB: "")
    
    
]

