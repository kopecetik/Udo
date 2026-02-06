//
//  CardSR.swift
//  Udo
//
//  Created by KB on 9/11/25.
//
import Foundation


enum Suit: CaseIterable {
    case Spades, Hearts, Diamonds, Clubs
    func simpleDescription() -> String {
        switch self {
        case .Spades:
            return "spade"
        case .Hearts:
            return "heart"
        case .Diamonds:
            return "diamond"
        case .Clubs:
            return "club"
        }
    }
    func simpleImage() -> String{
        switch self{
        case .Spades:
            return "suit.spade.fill"
        case .Hearts:
            return "heart.fill"
        case .Diamonds:
            return "suit.diamond.fill"
        case .Clubs:
            return "suit.club.fill"
        }
    }
}

    enum Rank: Int, CaseIterable {
        case Ace = 1
        case Two, Three, Four, Five, Six, Seven, Eight, Nine, Ten
        case Jack, Queen, King
        func simpleDescription() -> String {
            switch self {
            case .Ace:
                return "A"
            case .Jack:
                return "J"
            case .Queen:
                return "Q"
            case .King:
                return "K"
            default:
                return String(self.rawValue)
            }
        }
    }
