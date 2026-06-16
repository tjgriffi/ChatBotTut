//
//  TrainingRecommendations.swift
//  ChatbotProject
//
//  Created by Karin Prater on 7/4/25.
//

import Foundation

struct TrainingRecommendations: Codable {
    let frequency: String           // "Daily" or "2-3 times per week"
    let sessionLength: String       // "5-10 minutes" or "15-20 minutes"
    let bestMethods: [String]       // ["Positive reinforcement", "Clicker training"]
    let commonChallenges: [String]  // ["Can get bored easily", "May try to herd family"]
    let specialConsiderations: String // "Needs mental stimulation along with training"
    let breedSpecificTips: [String] // ["Use their herding instincts positively", "Provide job-like tasks"]
}
