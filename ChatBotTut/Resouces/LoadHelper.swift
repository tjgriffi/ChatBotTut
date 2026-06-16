//
//  LoadHelper.swift
//  ChatbotProject
//
//  Created by Karin Prater on 7/4/25.
//


import Playgrounds
import Foundation

func loadDogBreeds(from filename: String = "BreedsInfo") -> [BreedInfo] {
    guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
        print("❌ Could not find \(filename).json in bundle.")
        return []
    }

    do {
        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        let breeds = try decoder.decode([BreedInfo].self, from: data)
        return breeds
    } catch {
        print("❌ Failed to decode dog breeds: \(error)")
        return []
    }
}

#Playground {
   let breads = loadDogBreeds()
    print(breads)
}
