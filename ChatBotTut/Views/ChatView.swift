//
//  ChatView.swift
//  StoicCatProject
//
//  Created by Karin Prater on 7/3/25.
//
import SwiftUI
import FoundationModels

struct ChatView: View {
    
    let messages: [ChatMessage]
    let isLoading: Bool
    let partial: String?
    
    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 12) {
                ForEach(messages) { message in
                    MarkdownText(markdown: message.content)
                        .modifier(StreamingViewModifier(sender: message.sender))
                }
                
                if isLoading {
                    ProgressView()
                }
                
                if let partial {
                    StreamingResponseView(partial: partial)
                        .modifier(StreamingViewModifier(sender: .assistant))
                }
                
            }
            .padding()
            .padding(.bottom, 100)
        }
    }
}

struct StreamingResponseView: View {
    
    let partial: String.PartiallyGenerated
    var body: some View {
        MarkdownText(markdown: partial)
            .contentTransition(.opacity)
            .animation(.easeInOut(duration: 2), value: partial)
    }
}

struct StreamingViewModifier: ViewModifier {
    
    let sender: ChatMessage.Sender
    
    func body(content: Content) -> some View {
        content
            .padding()
            .background(sender == .user ? Color.blue.opacity(0.3) : Color.gray.opacity(0.3))
            .cornerRadius(12)
            .padding(sender == .user ? .leading : .trailing, 20)
            .frame(maxWidth: .infinity,
                   alignment: sender == .user ? .trailing : .leading)
    }
}

#Preview {
    ChatView(messages: ChatMessage.examples,
             isLoading: false,
             partial: "")
}
