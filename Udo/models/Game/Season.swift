//
//  Season.swift
//  Udo
//
//  Created by KB on 7/30/25.
//

import Foundation

struct Season {
    var name: SeasonType
    var cards: [Card]
}



enum SeasonType: String, CaseIterable {
    case spring, summer, autumn, winter
    
}
