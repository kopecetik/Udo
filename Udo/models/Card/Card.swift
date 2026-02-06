//
//  Card.swift
//  Udo
//
//  Created by KB on 7/23/25.
//

import Foundation
import SwiftUI

//let spring: Season = Season(name: .spring, cards:[Card] )
//let summer: Season = Season(name: .summer, cards: <#T##[Card]#>)
//let autumn: Season = Season(name: .autumn, cards: <#T##[Card]#>)
//let winter: Season = Season(name: .winter, cards: <#T##[Card]#>)


//Would this be better as a class?
struct Card {
    var suit: Suit
    var rank: Rank
    var season: SeasonType
    var isFacedUp: Bool = false
    var prompt: Options
    func simpleDescription() -> String {
            return "The \(rank.simpleDescription()) of \(suit.simpleDescription())"
        }
    static let example = Card(suit: .Spades, rank: .Ace, season: .spring, isFacedUp: false, prompt: springPrompts[1])
}




func removeCard(_ card: Card, in deck: inout [Card]) {
    deck.removeAll { $0.suit == card.suit && $0.rank == card.rank && $0.season == card.season }
}



func createDeck(ranks: Rank.AllCases, prompts: [Options], suit: Suit, season: SeasonType) -> [Card]{
    
    var cards: [Card] = []
   
    
    return cards
}


func playCard(){
    
}

