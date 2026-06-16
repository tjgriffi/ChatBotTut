//
//  BreedInfo.swift
//  ChatbotProject
//
//  Created by Karin Prater on 7/4/25.
//

import Foundation

struct BreedInfo: Codable {
    let breedName: String
    let group: BreedGroup
    let size: SizeCategory
    let traits: [TraitDetail]
    let trainingRecommendations: TrainingRecommendations?
    let matchTerms: [String]        // ["siberian husky", "husky", "huskies"]
}

extension BreedInfo {
    func matches(query: String) -> Bool {
        let normalizedQuery = query.lowercased().trimmingCharacters(in: .whitespaces)
        return matchTerms.contains { $0.lowercased() == normalizedQuery }
    }
}

extension BreedInfo {
   static let borderCollieExample = BreedInfo(
       // id: UUID(),
        breedName: "Border Collie",
        group: .herding,
        size: .medium,
        traits: [
            TraitDetail(
                trait: .goodWithChildren,
                explanation: "Border Collies are generally excellent with children, especially when properly socialized. They're protective and gentle, though their herding instincts may cause them to 'herd' young children by nipping at heels."
            ),
            TraitDetail(
                trait: .goodWithOtherPets,
                explanation: "They typically get along well with other dogs and pets, though their strong herding drive may cause them to chase cats or smaller animals. Early socialization is key."
            ),
            TraitDetail(
                trait: .cautiousWithStrangers,
                explanation: "Border Collies are naturally reserved with strangers but not aggressive. They're observant and will assess new people before warming up to them."
            ),
            TraitDetail(
                trait: .highEnergy,
                explanation: "Border Collies are extremely high-energy dogs that need 2-3 hours of vigorous exercise daily. They excel at activities like agility, frisbee, and herding work."
            ),
            TraitDetail(
                trait: .easyToTrain,
                explanation: "Considered one of the most intelligent and trainable breeds, Border Collies learn commands quickly and excel at complex tasks. They respond best to positive reinforcement and mental challenges."
            ),
            TraitDetail(
                trait: .highExercise,
                explanation: "These dogs require intensive daily exercise including running, fetch, and mental stimulation. A tired Border Collie is a well-behaved Border Collie."
            ),
            TraitDetail(
                trait: .moderateGrooming,
                explanation: "Their double coat requires regular brushing 2-3 times per week, with daily brushing during shedding seasons. They're relatively clean dogs that don't need frequent baths."
            ),
            TraitDetail(
                trait: .moderateBarker,
                explanation: "Border Collies will bark to alert or when excited, but they're not excessive barkers. They can be trained to control their barking with consistent training."
            ),
            TraitDetail(
                trait: .moderateShedding,
                explanation: "They shed year-round with heavier shedding during seasonal changes. Regular brushing helps manage the shedding significantly."
            ),
            TraitDetail(
                trait: .fairForApartments,
                explanation: "While possible in apartments, Border Collies are better suited for homes with yards. They need extensive daily exercise and mental stimulation to prevent destructive behavior in small spaces."
            ),
            TraitDetail(
                trait: .goodGuardDog,
                explanation: "They make excellent watchdogs due to their alertness and loyalty, though they're more likely to alert than attack. Their intelligence makes them good at distinguishing real threats."
            ),
            TraitDetail(
                trait: .goodColdTolerance,
                explanation: "Their thick double coat provides good protection against cold weather. They enjoy cooler temperatures and can work comfortably in cold conditions."
            ),
            TraitDetail(
                trait: .fairHeatTolerance,
                explanation: "Border Collies can struggle in very hot weather due to their thick coat and high energy levels. They need shade, water, and exercise during cooler parts of the day in hot climates."
            ),
            TraitDetail(
                trait: .highAllergenic,
                explanation: "Border Collies are not hypoallergenic and shed considerably, producing dander that can trigger allergies. They're not recommended for people with moderate to severe dog allergies."
            )
        ],
        trainingRecommendations: TrainingRecommendations(
            frequency: "Daily",
            sessionLength: "15-20 minutes",
            bestMethods: ["Positive reinforcement", "Clicker training", "Mental challenges"],
            commonChallenges: ["Can get bored easily", "May try to herd family members", "Needs constant mental stimulation"],
            specialConsiderations: "Border Collies require mental stimulation along with training. They excel when given a 'job' to do and can become destructive without proper mental engagement.",
            breedSpecificTips: ["Use their herding instincts positively in training", "Provide job-like tasks and puzzles", "Incorporate agility or herding exercises", "Channel their intelligence into complex commands"],
          //  relatedTrainingIds: [], // Would reference specific training technique IDs
          //  relatedExerciseIds: []  // Would reference specific exercise IDs
        ),
        matchTerms: ["border collie", "bc", "border collies"]
    )
}

