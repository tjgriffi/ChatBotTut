//
//  SuggestionsView.swift
//  StoicCatProject
//
//  Created by Karin Prater on 7/3/25.
//


import SwiftUI

struct SuggestionsView: View {
    
    var viewModel: ChatViewModel
    
    let suggestions = [
        "Tell me about the dog breed Border Collie.",
        "What breed is the Karakachan",
        "Tell me about Golden Retriever and Labrador. Compare them.",
        
        "How much grooming does a Poodle need?",
        "Is a Bulldog easy to train. Also for a first time pet owner.",
        "How child friendly are Chihuahuas",
        
        "Which breeds don`t need  a lot of exercise?",
        "I want a high energy dog that i can take for runs.",
        "I want a dog that does not bark.",
        "What breed of dog is known for being quiet and not barking much?",
        "I have allergies. What breeds are safest?",
        "What dogs are allergy-friendly?",
        "What’s a good breed for families with kids?",
        "What dogs don't shed a lot?",
        // "What dogs have low grooming requirements.",
        "I want a dog thats friendly with strangers",
        "I want a dog that I can take to work where there is lots of new people."
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Text("🐶")
                    .font(.system(size: 120))
                    .padding(.bottom, 12)
                
                ForEach(suggestions, id: \.self) { suggestion in
                    Button {
                        viewModel.userInput = suggestion
                        viewModel.sendMessage()
                    } label: {
                        Text(suggestion)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(10)
                    }
                }
            }
            .padding()
        }
    }
}

#Preview {
    SuggestionsView(viewModel: ChatViewModel())
}
