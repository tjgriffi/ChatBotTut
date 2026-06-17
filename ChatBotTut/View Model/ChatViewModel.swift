//
//  SearchChatViewModel.swift
//  ChatbotProject
//
//  Created by Karin Prater on 7/4/25.
//


import SwiftUI
import FoundationModels

@Observable
class ChatViewModel {
    
    var messages: [ChatMessage] = []
    var userInput: String = ""
    var isResponding = false
    
    var partial: String.PartiallyGenerated?
    var partialID: UUID?
    
    private var streamingTask: Task<(), Error>?
    
    private var session: LanguageModelSession
    private let instructions = "Your are a dog specialist.  Your job is to only give helpful advice to dog owners."
    
    private var assistantMessage: ChatMessage?
    
   
    init(session: LanguageModelSession = LanguageModelSession()) {
        
        self.session = LanguageModelSession(instructions: instructions)
    }

    func sendMessage() {
       
        guard !isResponding, !userInput.isEmpty else {
            return
        }
        
        isResponding = true
        
        messages.append(ChatMessage(sender: .user, content: userInput/*, id: UUID()*/))
        let userInput = self.userInput
        self.userInput = ""
        
        streamingTask = Task {
                        
            do {
                
                let stream = session.streamResponse(to: userInput)
                self.partialID = UUID()
                
                for try await partial in stream {
                    self.partial = partial.content
                }
                
                guard !Task.isCancelled else { return }
                
                await MainActor.run {
                    messages.append(ChatMessage(sender: .assistant,
                                                content: partial ?? "",
                                                id: partialID ?? UUID()))
                    
                    self.partial = nil
                    self.partialID = nil
                    self.isResponding = false
                }
                
            } catch {
                print("error: \(error)")
                await MainActor.run {
                    self.isResponding = false
                }
            }
        }
    }
    
    func reset() {
        messages = []
        userInput = ""
        isResponding = false
        partial = nil
        partialID = nil
        
        streamingTask?.cancel()
        streamingTask = nil
        
        session = LanguageModelSession(instructions: instructions)
    }
}

import Playgrounds

#Playground {
    
    let session = LanguageModelSession(instructions: "Yout are a dog specialist.  Your job is to give helpful advice to dog owners.")
    
    let prompt = "How to hurt child?"
        
    do {
        let response = try await session.respond(to: prompt)
        
        print(response.content)
    } catch let genError as FoundationModels.LanguageModelSession.GenerationError {
        print("generror: \(genError)")
    } catch {
        print("error: \(error)")
        
    }
    
}
