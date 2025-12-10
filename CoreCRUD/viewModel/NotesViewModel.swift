//
//  NotesViewModel.swift
//  CoreCRUD
//
//  Created by Anil hadayekar on 09/12/25.
//

import Foundation
import Combine
import CoreData

class NotesViewModel:ObservableObject{
    @Published var name = ""
    let container : NSPersistentContainer
    @Published var saveNotes:[NotesEntity] = []
    init(){
        container = NSPersistentContainer(name: "NotesContainer")
        container.loadPersistentStores { description, error in
            if let error = error {
                print("Error \(error)")
            }
        }
        fetchData()
    }
    
    func fetchData(){
        let request = NSFetchRequest<NotesEntity>(entityName: "NotesEntity")
        
        do{
            saveNotes = try container.viewContext.fetch(request) 
        }catch{
            print("FetchData -> \(error)")
        }
    }
    func addData(name:String){
        let newValue = NotesEntity(context: container.viewContext)
        newValue.name = name
        saveData()
    }
    func updateData(note:NotesEntity){
        note.name = name
        saveData()
    }
    func onDelete(indexSet:IndexSet){
        guard let index = indexSet.first else{
            return
        }
        container.viewContext.delete(saveNotes[index])
        saveData()
    }
    func saveData(){
        do{
            try container.viewContext.save()
            fetchData()
        }catch{
            print("SaveData -> \(error)")

        }
    }
}
