//
//  AvailabilityView.swift
//  ChatBotTut
//
//  Created by Terrance Griffith on 6/15/26.
//

import SwiftUI
import FoundationModels

struct AvailabilityView: View {
    
    private var model = SystemLanguageModel.default
    
    var body: some View {
        switch model.availability {
        case .available:
            ContentView()
        case .unavailable(.modelNotReady):
            Text("The model is currently loading.  Please come back later")
        case .unavailable(.appleIntelligenceNotEnabled):
            Text("Apple intelligence was not enabled")
        case .unavailable(.deviceNotEligible):
            Text("This device does not support Apple Intelligence")
        case .unavailable(let other):
            Text("Unknown reason for ineligibility: \(other)")
        }
    }
}

#Preview {
    AvailabilityView()
}
