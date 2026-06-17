//
//  ContentView.swift
//  StoicCatProject
//
//  Created by Karin Prater on 7/1/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var viewModel = ChatViewModel()
    @State private var showHistory: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack {
                if viewModel.messages.isEmpty {
                    SuggestionsView(viewModel: viewModel)
                        .frame(maxHeight: .infinity)
                } else {
                    ChatView(messages: viewModel.messages,
                             isLoading: viewModel.isResponding,
                             partial: viewModel.partial, partialID: viewModel.partialID)
                }
                Divider()
                HStack {
                    TextField("Write a question here...", text: $viewModel.userInput)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .onSubmit {
                            viewModel.sendMessage()
                        }
                    Button("Send") {
                        viewModel.sendMessage()
                    }
                    .disabled(viewModel.isResponding)
                }
                .padding()
                
            }
            .toolbar {
                Button("Restart") {
                    viewModel.reset()
                }
                
                #if DEBUG
                Toggle(isOn: $showHistory) {
                    Label("", systemImage: "exclamationmark.shield.fill")
                }
                #endif
            }
        }
    }
}

#Preview {
    ContentView()
}

