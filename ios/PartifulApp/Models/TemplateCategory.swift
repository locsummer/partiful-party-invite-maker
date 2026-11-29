import Foundation

public enum TemplateCategory: String, Codable, CaseIterable, Identifiable {
    case all = "All"
    case birthday = "Birthday"
    case wedding = "Wedding"
    case graduation = "Graduation"
    case halloween = "Halloween"
    case christmas = "Christmas"
    case newYear = "New Year"
    case music = "Music"
    case outdoor = "Outdoor"
    case friends = "Friends Meetup"
    case grandOpening = "Grand Opening"
    case privateParty = "Private Party"
    
    public var id: String { self.rawValue }
    
    public var iconName: String {
        switch self {
        case .all: return "sparkles"
        case .birthday: return "birthday.cake.fill"
        case .wedding: return "heart.circle.fill"
        case .graduation: return "graduationcap.fill"
        case .halloween: return "moon.stars.fill"
        case .christmas: return "snowflake"
        case .newYear: return "fireworks"
        case .music: return "music.note.house.fill"
        case .outdoor: return "sun.max.fill"
        case .friends: return "person.3.fill"
        case .grandOpening: return "megaphone.fill"
        case .privateParty: return "lock.shield.fill"
        }
    }
}
