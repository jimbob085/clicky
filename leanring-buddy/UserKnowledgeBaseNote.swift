//
//  UserKnowledgeBaseNote.swift
//  leanring-buddy
//
//  A single note in the user's personal knowledge base — a fact or preference
//  the user has shared about themselves so Clicky always has that context.
//

import Foundation

/// A single user-authored note stored in the personal knowledge base.
/// These notes are injected into every Claude request so the AI always
/// knows relevant personal context without the user repeating themselves.
struct UserKnowledgeBaseNote: Codable, Identifiable {
    let id: UUID
    let content: String
    let dateAdded: Date

    init(content: String) {
        self.id = UUID()
        self.content = content
        self.dateAdded = Date()
    }
}
