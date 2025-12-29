//
//  caffinateApp.swift
//  caffinate
//
//  Created by Vegard Myklebust on 29/12/2025.
//

import SwiftUI

@main


struct caffinateApp: App {
    
    @State private var caffinated = false
    @State private var task: Process?
    
    var body: some Scene{
        MenuBarExtra(
            caffinated ? "caffinated" : "not caffinated",
            systemImage: caffinated ? "cup.and.heat.waves" : "cup.and.saucer"){
                
                Button(caffinated ? "Stop" : "Start"){
                    togglecaffinate()
                    
                }
                Button("QUIT"){
                    if(caffinated ==true){
                        stopcaffinate()
                    }
                    NSApplication.shared.terminate(nil)
                }
                
                
                
                
            }
    }
    
    func togglecaffinate(){
        if (caffinated == false){
            startcaffinate()
            print("sjekk")
        }
        else{
            stopcaffinate()
        }
    }
    func startcaffinate(){
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/caffeinate")
        p.arguments = ["-d"]
        
        try? p.run()
        task = p
        caffinated = true
    }
    func stopcaffinate(){
        task? .terminate()
        task = nil
        caffinated = false
    }
    func quit(){
        if (caffinated == true){
            stopcaffinate()
        }
        NSApplication.shared.terminate(nil)
    }
}
