import UIKit

// CLASS: Collections in Swift - Actions we can perform with an Array, Set, and Dictionary

import Foundation

// 1. CREATION
var fruitsArray: [String] = ["Banana", "Apple", "Orange"]
var fruitsSet: Set<String> = ["Banana", "Apple", "Orange"]
var fruitsDictionary: [String: String] = ["Yellow": "Banana", "Red": "Apple", "Orange": "Orange"]

print("\n--- Creation ---")
print("Array:", fruitsArray)
print("Set:", fruitsSet)
print("Dictionary:", fruitsDictionary)


// 2. ADD ELEMENTS
print("\n--- Append Elements ---")
fruitsArray.append("Mango")
fruitsSet.insert("Mango")
fruitsDictionary["Green"] = "Mango"

print("Array:", fruitsArray)
print("Set:", fruitsSet)
print("Dictionary:", fruitsDictionary)


// 3. REMOVING ELEMENTS
print("\n--- Removing Elements ---")
fruitsArray.remove(at: 0)
print("Array after removal:", fruitsArray)

fruitsSet.remove("Banana")
print("Set after removal:", fruitsSet)

fruitsDictionary.removeValue(forKey: "Yellow")
print("Dictionary after removal:", fruitsDictionary)


// 4. SEARCH / CHECK ELEMENTS
print("\n--- Search / Check Elements ---")
print("Array contains 'Apple'? ->", fruitsArray.contains("Apple"))
print("Set contains 'Apple'? ->", fruitsSet.contains("Apple"))
print("Dictionary has key 'Red'? ->", fruitsDictionary.keys.contains("Red"))


// 5. ITERATE / TRAVERSE
print("\n--- Iterate / Traverse ---")

print("\nArray:")
for fruit in fruitsArray {
    print(fruit)
}

print("\nSet:")
for fruit in fruitsSet {
    print(fruit)
}

print("\nDictionary:")
for (color, fruit) in fruitsDictionary {
    print("\(color): \(fruit)")
}


// 6. SORTING
print("\n--- Sorting ---")
print("Array sorted ascending:", fruitsArray.sorted())
print("Set sorted ascending:", fruitsSet.sorted())

let sortedFruitsDictionary = fruitsDictionary.sorted { $0.key < $1.key }
print("Dictionary sorted by key:", sortedFruitsDictionary)
