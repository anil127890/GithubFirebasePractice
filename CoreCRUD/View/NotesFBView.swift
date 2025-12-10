//
//  NotesFB.swift
//  CoreCRUD
//
//  Created by Anil hadayekar on 09/12/25.
//

import SwiftUI

struct NotesFBView: View {
    @StateObject var VM = FirebaseViewModel()
    var body: some View {
        NavigationStack{
            VStack {
                VStack{
                    Text("Notes")
                        .font(.system(size: 30))
                    
                    TextField(text: $VM.title) { 
                        Text("Enter Name")
                            .foregroundStyle(Color.white)
                    }
                    .foregroundStyle(Color.white)
                    .padding()
                    .background(Color.blue).clipShape(RoundedRectangle(cornerRadius: 10))
                    
                    TextField(text: $VM.description) { 
                        Text("Enter Descripton")
                            .foregroundStyle(Color.white)
                    }
                    .foregroundStyle(Color.white)
                    .padding()
                    .background(Color.blue).clipShape(RoundedRectangle(cornerRadius: 10))
                    
                    HStack{
                        Button{
                            
                            VM.pushObject(note: Note(id: UUID().uuidString, title: VM.title, description: VM.description))
                            VM.title = ""
                            VM.description = ""
                        }label: {
                            Text("Add Note")
                                .foregroundStyle(Color.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.orange.opacity(0.6)).clipShape(RoundedRectangle(cornerRadius: 10))
                                .font(.system(size: 20))
                            
                        }
                        Button{
                            
                            VM.updateObject(note: Note(id:VM.id,title: VM.title, description: VM.description), id: VM.id)
                            VM.title = ""
                            VM.description = ""
                            VM.id = ""
                        }label: {
                            Text("Update Note")
                                .foregroundStyle(Color.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.orange.opacity(0.6)).clipShape(RoundedRectangle(cornerRadius: 10))
                                .font(.system(size: 20))
                            
                        }

                    }
                    Button{
                        
                        VM.pushConfig()
                    }label: {
                        Text("Remote Config")
                            .foregroundStyle(Color.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange.opacity(0.6)).clipShape(RoundedRectangle(cornerRadius: 10))
                            .font(.system(size: 20))
                        
                    }
                    
                }
                .padding()
                
                List{ 
                    ForEach($VM.notes,id: \.id){ $note in
                        VStack(alignment:.leading){
                            Text(note.title)
                                .foregroundStyle(Color.white)
                                .frame(maxWidth: .infinity,alignment: .leading)
                            Text(note.description)
                                .foregroundStyle(Color.white)
                                .frame(maxWidth: .infinity,alignment: .leading)


                          
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                        .onTapGesture {
                            VM.id = note.id
                            VM.title = note.title
                            VM.description = note.description
                            print("Tap it is note \(note.id)")
                        }    

                    }
                    .onDelete(perform: VM.deleteData(indexSet:))
//                    .onDelete/*(perform: VM.onDelete(indexSet:))*/
                }
                .listStyle(.plain)
                
                
                
                Spacer()
            }
            .onAppear() {
                VM.fetchListObject()
            }
        }    
    }
}

#Preview {
    NotesFBView()
}
