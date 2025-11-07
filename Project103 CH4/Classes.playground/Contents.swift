import UIKit

class Pet {
    
    //Attributes-> data -> Variables or Constants
    var name: String
    var age: Int
    var owner: String
    
    
    //initializer
    init(name: String, age: Int, owner: String) {
        self.name = name
        self.age = age
        self.owner = owner
    }
    
    // Additional Methods
}


//Creatint Objects
let Pet1 = Pet(name: "Tyson", age: 2, owner: "Sol")
let Pet2 = Pet(name: "Creed", age: 4, owner: "Ramone")


// How to access to the properties of an object?
Pet1.name
Pet1.age
Pet1.owner

print("Pet Name: \(Pet1.name)")



