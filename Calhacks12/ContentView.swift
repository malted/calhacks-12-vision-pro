//
//  ContentView.swift
//  Calhacks12
//
//  Created by Ben Dixon on 10/25/25.
//

let wsURL = "wss://calhacks-12-v9o4k19o.livekit.cloud"
let token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJleHAiOjE3NjE0NTAzMTMsImlkZW50aXR5IjoicXVpY2tzdGFydCB1c2VyIHdldjNtdyIsImlzcyI6IkFQSVBSVTZraXA4VjU4MyIsIm5iZiI6MTc2MTQ0MzExMywic3ViIjoicXVpY2tzdGFydCB1c2VyIHdldjNtdyIsInZpZGVvIjp7ImNhblB1Ymxpc2giOnRydWUsImNhblB1Ymxpc2hEYXRhIjp0cnVlLCJjYW5TdWJzY3JpYmUiOnRydWUsInJvb20iOiJxdWlja3N0YXJ0IHJvb20iLCJyb29tSm9pbiI6dHJ1ZX19.MtO_cKN7LdtjQUIxo_EPSusnPTgY-qfdmk7eEJom9Ug"

@preconcurrency import LiveKit
import SwiftUI
import RealityKit
import RealityKitContent
import LiveKitComponents

@preconcurrency import LiveKit
import LiveKitComponents
import SwiftUI

struct ContentView: View {
    @StateObject private var room: Room
    
    
    init() {
        let room = Room()
        _room = StateObject(wrappedValue: room)
    }
    
    var body: some View {
        Group {
            if room.connectionState == .disconnected {
                Button("Connect") {
                    Task {
                        do {
                            try await room.connect(
                                url: wsURL,
                                token: token,
                                connectOptions: ConnectOptions()
                            )
//                            try await room.localParticipant.setCamera(enabled: true)
                        } catch {
                            print("Failed to connect to LiveKit: \(error)")
                        }
                    }
                }
            } else {
                LazyVStack {
                    ForEachParticipant { _ in
                        VStack {
                            ForEachTrack(filter: .video) { trackReference in
                                VideoTrackView(trackReference: trackReference)
                                    .frame(width: 500, height: 500)
                            }
                        }
                    }
                }
            }
        }
        .padding()
        .environmentObject(room)
    }
}

#Preview(windowStyle: .automatic) {
    ContentView()
}
