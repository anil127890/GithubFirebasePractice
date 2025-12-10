//
//  ContentView.swift
//  CoreCRUD
//
//  Created by Anil hadayekar on 09/12/25.
//

import SwiftUI
import CoreData


struct ContentView: View {
    @StateObject var VM = NotesViewModel()
    var body: some View {
        NavigationStack{
            VStack {
                VStack{
                    Text("Notes")
                        .font(.system(size: 30))
                    
                    TextField(text: $VM.name) { 
                        Text("Enter Name")
                            .foregroundStyle(Color.white)
                    }
                    .foregroundStyle(Color.white)
                    .padding()
                    .background(Color.blue).clipShape(RoundedRectangle(cornerRadius: 10))
                    
                    Button{
                        VM.addData(name: VM.name)
                    }label: {
                        Text("Add Note")
                            .foregroundStyle(Color.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange.opacity(0.6)).clipShape(RoundedRectangle(cornerRadius: 10))
                            .font(.system(size: 20))

                    }
                    
                }
                .padding()

                List{ 
                    ForEach(VM.saveNotes){ note in
                        if let name = note.name{
                            Text(name)
                                .onTapGesture {
                                    VM.name = note.name ?? ""
                                }

                        }
                        
                    }
                    .onDelete(perform: VM.onDelete(indexSet:))
                }
                
                Spacer()
            }
        }
    }
}

#Preview {
    ContentView()
}
