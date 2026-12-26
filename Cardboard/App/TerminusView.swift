//
//  TerminusView.swift
//  Cardboard
//
//  Terminus kernel R/W (iOS 27.0-27.2.1). ANE-based kernel read/write primitive.
//

import SwiftUI

struct TerminusView: View {
    @EnvironmentObject var mgr: CardboardManager
    @State private var status = "Not initialized"
    @State private var ready = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Status") {
                    Text(status).font(.caption).monospaced()
                }
                Section {
                    Button("Initialize Terminus") {
                        status = "Terminus requires Xcode 26 / iOS 27 SDK to build. Not available in this build."
                    }
                    Button("Deinitialize") { status = "N/A" }.disabled(true)
                    Button("Run Probe") { status = "N/A" }.disabled(true)
                }
                Section("Log") {
                    ScrollView {
                        Text(mgr.logOutput).font(.system(.caption, design: .monospaced)).frame(maxWidth: .infinity, alignment: .leading)
                    }.frame(height: 200)
                }
            }
            .navigationTitle("Terminus")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
