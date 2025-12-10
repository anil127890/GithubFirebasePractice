//
//  FIrebaseViewModel.swift
//  CoreCRUD
//
//  Created by Anil hadayekar on 09/12/25.
//

import Foundation
import Combine
import FirebaseDatabase
import FirebaseRemoteConfig
import CoreData
class FirebaseViewModel:ObservableObject{
    @Published var title:String = ""
    @Published var description:String = ""
    @Published var id:String = ""
    @Published var note:Note = Note(id:"",title: "", description: "")
    @Published var notes:[Note] = []
    @Published var notesCD:[NotesEntity] = []
    let remoteConfig = RemoteConfig.remoteConfig()
    let setting = RemoteConfigSettings()
    var ref = Database.database().reference()
    let presistance = NSPersistentContainer()
    var container = NSPersistentContainer()
    init() {
        container = NSPersistentContainer(name: "NotesContainer")
        presistance.loadPersistentStores { success, error in
            if let error = error {
                print("\(error)")
            }else{
                print("Successfully Connected")
            }
        }
        setting.minimumFetchInterval = 0
        remoteConfig.configSettings = setting
        
        remoteConfig.fetch { status, error in
            if status == .success{
                print("Config Connected ")
                self.remoteConfig.activate { _, _ in
                    self.fetchConfig()
                }
            }else{
                print("Failed To Fetch Config \(String(describing: error))")
            }
        }
        fetchListObject()
    }
    func pushConfig(){
        let request = NSFetchRequest<NotesEntity>(entityName: "")
        do{
            notesCD = try container.viewContext.fetch(request)
        }catch{
            print("error")
        }
//        var newValue = NotesEntity(context: container.viewContext)
        remoteConfig.setDefaults(["note_title" : title as NSObject])
        print("PUSH")
        let data:Int? = nil
        print(data!)
    }
    func fetchConfig(){
        DispatchQueue.main.async {
            self.title = self.remoteConfig["note_title"].stringValue 
            self.title = self.title.replacingOccurrences(of: "\"", with: "")

        }
    }
    func pushObject(note:Note){
        ref.child(note.id).setValue(note.toDictionary)
    }
    func updateObject(note:Note,id:String){
//        print("\(note.id)")
//        guard let uuid = UUID(uuidString: id) else { return  } 
//        notes[Int(id) ?? 0].id = uuid
//        print("Notes \(notes[Int(id) ?? 0].id) Parameter \(note.id)")
        ref.child(note.id).setValue(note.toDictionary)
    }
    func fetchData(){
        ref.child("name").observeSingleEvent(of: .value) { datasnapshot in
            self.title = datasnapshot.value as? String ?? ""
        }
        print(title)
    }
    func deleteData(indexSet:IndexSet){
        guard let index = indexSet.first else{
            return
        }
        print("Second \(notes[index].id)")
        ref.child(notes[index].id).removeValue()
    }
    func fetchObject(){
        ref.child("UDSCEDRSD").observe(.value) { datasnapshort in
            do{
                self.note = try datasnapshort.data(as: Note.self)
                
            }catch{
                print("Error Fetch Object \(error)")
            }
        }
    }
    func fetchListObject(){
        ref.observe(.value) { parentSnapShort in
            guard let children = parentSnapShort.children.allObjects as? [DataSnapshot] else{
                return 
            }
            self.notes = children.compactMap({ dataSnapshort in
                return try? dataSnapshort.data(as: Note.self)
            })
        }
    }
    
    
    
}
