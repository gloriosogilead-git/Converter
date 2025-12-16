//
//  ContentView.swift
//  Converter
//
//  Created by macM3 on 12/16/25.
//

import SwiftUI

struct ContentView: View {
    @ State var measurement = "Centimeter"
    @ State var measurement2 = "Inch"
    @ State var numToConvert = 0.0
    
    let measurements = ["Millimeter","Centimeter", "Meter", "Kilometer", "Inch", "Foot"]
    
    var convertedNum: Double {
        let from = measurement
        let to = measurement2
        let numToConvert = numToConvert
        var millimeter: Double = 0
        var convertedNum: Double = 0
        
        //Conversion to millimeter
        switch from {
        case "Centimeter":
            millimeter = numToConvert * 10
            break
        case "Meter":
            millimeter = numToConvert * 1000
            break
        case "Kilometer":
            millimeter = numToConvert * 1000000
            break
        case "Inch":
            millimeter = numToConvert * 25.4
            break
        case "Foot":
            millimeter = numToConvert * 304.8
            break
        default:
            millimeter = numToConvert
            break
        }
        
        //Conversion to final output
        switch to {
        case "Centimeter":
            convertedNum = millimeter / 10
            break
        case "Meter":
            convertedNum = millimeter / 1000
            break
        case "Kilometer":
            convertedNum = millimeter / 1000000
            break
        case "Inch":
            convertedNum = millimeter / 25.4
            break
        case "Foot":
            convertedNum = millimeter / 304.8
            break
        default:
            convertedNum = millimeter
            break
        }
        
        return convertedNum
    }
    
    var body: some View {
        NavigationStack{
            Form {
                Section ("") {
                    TextField("Amount",value: $numToConvert, format: .number)
                }
                
                Section {
                    Picker("From:", selection: $measurement) {
                        ForEach(measurements, id: \.self) {
                            Text($0)
                        }
                    }
                    Picker("To:", selection: $measurement2) {
                        ForEach(measurements, id: \.self) {
                            Text($0)
                        }
                    }
                }
                
                Section {
                    Text("\(convertedNum.formatted()) \(measurement2)")
                    //Text(convertedNum, format: .number)
                }
            }
            .navigationTitle("Unit Cconvertt")
        }
    }
    
    struct ContentView_Previews: PreviewProvider {
        static var previews: some View {
            ContentView()
        }
    }
}
