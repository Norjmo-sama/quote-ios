//
//  ContentView.swift
//  QuoteGenerator
//
//  Created by Molly Norman on 1/27/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
//    @Environment(\.modelContext) private var modelContext
//    @Query private var items: [Item]

    @State var myObject: APIClient = APIClient.shared
    
    /*
     Author
     Quote
     Title: Optional
     */
    var body: some View {
        VStack {
            if let myItem = myObject.quoteGiven {
                QuoteComponent(myItem: myItem)
            } else {
                Text("Unable to load quote or it is still loading")
            }
        }
        
        
    }
    
    func QuoteComponent(myItem: Item) -> some View {
        return VStack {
            Text("Author: \(myItem.author)")
            if let title = myItem.title {
                Text("Title: \(title)")
            }
            
            Text("Message: \(myItem.message)")
        }
    }

//    private func addItem() {
//        withAnimation {
//            let newItem = Item(timestamp: Date())
//            modelContext.insert(newItem)
//        }
//    }
//
//    private func deleteItems(offsets: IndexSet) {
//        withAnimation {
//            for index in offsets {
//                modelContext.delete(items[index])
//            }
//        }
//    }
}

#Preview {
    ContentView()
//        .modelContainer(for: Item.self, inMemory: true)
}
