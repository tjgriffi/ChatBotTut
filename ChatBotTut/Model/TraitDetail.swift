//
//  TraitDetail.swift
//  ChatbotProject
//
//  Created by Karin Prater on 7/4/25.
//

import Foundation

struct TraitDetail: Codable {
    let trait: BreedTrait
    let explanation: String
}

enum BreedTrait: String, CaseIterable, Codable {
    // Child compatibility
    case goodWithChildren
    case fairWithChildren
    case poorWithChildren
    
    // Pet compatibility
    case goodWithOtherPets
    case fairWithOtherPets
    case poorWithOtherPets
    
    // Stranger compatibility
    case goodWithStrangers
    case cautiousWithStrangers
    case reservedWithStrangers
    
    // Energy level
    case lowEnergy
    case moderateEnergy
    case highEnergy
    
    // Trainability
    case easyToTrain
    case moderateToTrain
    case challengingToTrain
    
    // Exercise needs
    case lowExercise
    case moderateExercise
    case highExercise
    
    // Grooming needs
    case lowGrooming
    case moderateGrooming
    case highGrooming
    
    // Barking tendency
    case quietLowBarker  // model has trouble interfering this low barking -> quiet dog //Don't Forget: change in json
    case moderateBarker
    case frequentBarker
    
    // Shedding
    case lowShedding
    case moderateShedding
    case heavyShedding
    
    // Apartment living
    case goodForApartments
    case fairForApartments
    case poorForApartments
    
    // Guardian/protection
    case goodGuardDog
    case fairGuardDog
    case poorGuardDog
    
    // Cold tolerance
    case goodColdTolerance
    case fairColdTolerance
    case poorColdTolerance
    
    // Heat tolerance
    case goodHeatTolerance
    case fairHeatTolerance
    case poorHeatTolerance
    
    // Allergy tolerance (hypoallergenic)
    case hypoallergenic
    case moderateAllergenic
    case highAllergenic
}

extension BreedTrait {
    static var childCompatibilities: [BreedTrait] {
        [.goodWithChildren, .fairWithChildren, .poorWithChildren]
    }
    static var petCompatibilities: [BreedTrait] {
        [.goodWithOtherPets, .fairWithOtherPets, .poorWithOtherPets]
    }
    static var strangerCompatibilities: [BreedTrait] {
        [.goodWithStrangers, .cautiousWithStrangers, .reservedWithStrangers]
    }
    static var energyLevels: [BreedTrait] {
        [.lowEnergy, .moderateEnergy, .highEnergy]
    }
    static var groomingNeeds: [BreedTrait] {
        [.lowGrooming, .moderateGrooming, .highGrooming]
    }
    static var barkingTendencies: [BreedTrait] {
        [.quietLowBarker, .moderateBarker, .frequentBarker]
    }
    static var sheddingTypes: [BreedTrait] {
        [.lowShedding, .moderateShedding, .heavyShedding]
    }
    
    func related() -> [BreedTrait] {
        switch self {
            case .goodWithChildren, .fairWithChildren, .poorWithChildren:
                [.goodWithChildren, .fairWithChildren, .poorWithChildren]
            case .goodWithOtherPets, .fairWithOtherPets, .poorWithOtherPets:
                [.goodWithOtherPets, .fairWithOtherPets, .poorWithOtherPets]
            case .goodWithStrangers, .cautiousWithStrangers, .reservedWithStrangers:
                [.goodWithStrangers, .cautiousWithStrangers, .reservedWithStrangers]
            case .lowEnergy, .moderateEnergy, .highEnergy:
                [.lowEnergy, .moderateEnergy, .highEnergy]
            case .easyToTrain, .moderateToTrain, .challengingToTrain:
                [.easyToTrain, .moderateToTrain, .challengingToTrain]
            case .lowExercise, .moderateExercise, .highExercise:
                [.lowExercise, .moderateExercise, .highExercise]
            case .lowGrooming, .moderateGrooming, .highGrooming:
                [.lowGrooming, .moderateGrooming, .highGrooming]
            case .quietLowBarker, .moderateBarker, .frequentBarker:
                [.quietLowBarker, .moderateBarker, .frequentBarker]
            case .lowShedding, .moderateShedding, .heavyShedding:
                [.lowShedding, .moderateShedding, .heavyShedding]
            case .goodForApartments, .fairForApartments, .poorForApartments:
                [.goodForApartments, .fairForApartments, .poorForApartments]
            case .goodGuardDog, .fairGuardDog,  .poorGuardDog:
                [.goodGuardDog, .fairGuardDog,  .poorGuardDog]
            case .goodColdTolerance, .fairColdTolerance, .poorColdTolerance:
                [.goodColdTolerance, .fairColdTolerance, .poorColdTolerance]
            case .goodHeatTolerance, .fairHeatTolerance, .poorHeatTolerance:
                [.goodHeatTolerance, .fairHeatTolerance, .poorHeatTolerance]
            case .hypoallergenic, .moderateAllergenic, .highAllergenic:
                [.hypoallergenic, .moderateAllergenic, .highAllergenic]
        }
    }
}

