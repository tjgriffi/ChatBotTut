//
//  BreedGroup.swift
//  ChatbotProject
//
//  Created by Karin Prater on 7/4/25.
//

import Foundation

enum BreedGroup: String, CaseIterable, Codable {
    case sporting = "Sporting"
    case hound = "Hound"
    case working = "Working"
    case terrier = "Terrier"
    case toy = "Toy"
    case nonSporting = "Non-Sporting"
    case herding = "Herding"
    case mixed = "Mixed Breed"
}
