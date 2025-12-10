//
//  Note.swift
//  CoreCRUD
//
//  Created by Anil hadayekar on 09/12/25.
//

import Foundation

struct Note:Identifiable,Encodable,Decodable{
    var id :String
    var title:String
    var description:String
    
}
extension Encodable{
    var toDictionary:[String:Any]?{
        guard let data = try? JSONEncoder().encode(self) else{
            return nil
        }
        
        return try? JSONSerialization.jsonObject(with: data, options: .fragmentsAllowed) as? [String:Any]
    }
}
