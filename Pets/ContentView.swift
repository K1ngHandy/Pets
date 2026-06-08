//
//  ContentView.swift
//  Pets
//
//  Created by Steve Handy on 2026.06.07.
//

import SwiftUI

struct ContentView: View {
    @State private var pets = Pet.samplePets
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Image(whiskers.profileImage)
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 120)
                .clipShape(.circle)
                .shadow(radius: 3)
                .overlay {
                    Circle().stroke(.green, lineWidth: 2)
                }

            Button("Add Pet") {
                pets.append(Pet(name: "Toby", kind: .dog, trick: "WWDC Presenter"))
            }

            List(pets) { pet in
                HStack(alignment: .center, spacing: 12) {
                    Image(pet.profileImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 44, height: 44)
                        .clipShape(.circle)
                        .overlay {
                            Circle().stroke(.green, lineWidth: 2)
                        }

                    VStack(alignment: .leading) {
                        Label(pet.name, systemImage: pet.kind.systemImage)
                        Text(pet.trick)
                            .foregroundStyle(.secondary)
                            .font(.subheadline)
                    }

                    Spacer(minLength: 0)
                }
            }
        }
        .padding()
    }
}
    
let whiskers = Pet("Whiskers", kind: .cat, trick: "Tightrope walking", profileImage: "Whiskers")

struct Pet: Identifiable {
    enum Kind {
        case cat
        case dog
        case fish
        case bird
        case lizard
        case turtle
        case rabbit
        case bug
        
        var systemImage: String {
            switch self {
            case .cat: return "pawprint.fill"
            case .dog: return "pawprint.fill"
            case .fish: return "fish.fill"
            case .bird: return "bird.fill"
            case .lizard: return "lizard.fill"
            case .turtle: return "tortoise.fill"
            case .rabbit: return "hare.fill"
            case .bug: return "ant.fill"
            }
        }
    }
    
    let id = UUID()
    var name: String
    var kind: Kind
    var trick: String
    var profileImage: String
    
    static let defaultImage = "Whiskers"

    init(name: String, kind: Kind, trick: String, profileImage: String = Pet.defaultImage) {
        self.name = name
        self.kind = kind
        self.trick = trick
        self.profileImage = profileImage
    }

    init(_ name: String, kind: Kind, trick: String, profileImage: String) {
        self.init(name: name, kind: kind, trick: trick, profileImage: profileImage)
    }
    
    static let samplePets = [
        Pet(name: "Whiskers", kind: .cat, trick: "Tightrope walking"),
        Pet(name: "Rufus", kind: .dog, trick: "Home runs"),
        Pet(name: "Bubbles", kind: .fish, trick: "Swimming in circles"),
        Pet(name: "Mango", kind: .bird, trick: "Singing"),
        Pet(name: "Ziggy", kind: .lizard, trick: "Climbing walls"),
        Pet(name: "Sheldon", kind: .turtle, trick: "Hiding in shell"),
        Pet(name: "Chirpy", kind: .bug, trick: "Canon in D"),
    ]
}

#Preview {
    ContentView()
}
