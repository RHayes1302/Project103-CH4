//
//  ShoppingList View.swift
//  Project103 CH4
//
//  Created by Ramone Hayes on 11/4/25.
//

import SwiftUI

struct ShoppingListView: View {
    
    @State private var shoppingList: [String] = ["Banana", "Apples", "Oranges", "Potatoes", "Onions", "Carrots"]
    @State var newItem: String = ""
    
    var body: some View {
        
        
        NavigationView {
            
            ZStack {
                Color.gray.opacity(0.2)
                    .ignoresSafeArea()
                
                VStack {
                    
                    Text("Shopping List")
                        .font(.largeTitle)
                        .foregroundStyle(Color.blue)
                        .padding()
                    
                    //List of Items
                    List {
                        ForEach(shoppingList, id: \.self) { item in
                            Text(item)
                            
                        }
                        
                    }
                    
                    HStack {
                        TextField("Add new Item...", text: $newItem)
                            .padding()
                            .overlay( RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.gray, lineWidth: 1))
                            .opacity(0.2)
                            .padding(.horizontal)
                        
                        Button(action: {
                            if !newItem.isEmpty {
                                shoppingList.append(newItem)
                                newItem = ""
                            }
                        })
                        {
                            
                            Image(systemName: "arrowshape.up.fill")
                                .padding()
                                .background(Color.blue)
                                .foregroundStyle(Color.white)
                                .cornerRadius(30)
                            
                        }
                    }
                    .padding()
                    
                }
            }
            .navigationBarTitle("Listify", displayMode: .inline)
            
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu {
                        Button( "Sort A--> Z") {
                            shoppingList.sort()
                        }
                        
                        Button("Reversed Order") {
                            
                        }
                        
                    } label: {
                        Image(systemName: "arrow.up.arow.down.circle")
                            .imageScale(.large)
                    }
                }
            }
        }
    }
}

#Preview {
    ShoppingListView()
}

