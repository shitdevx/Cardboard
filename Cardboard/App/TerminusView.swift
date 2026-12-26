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
                        let r = krw_init { line in
                            let t = line ?? ""
                            DispatchQueue.main.async { mgr.logOutput += t + "\n" }
                        }
                        ready = (r == 0)
                        status = ready ? "Ready (slide: \(krw_info().kernelSlide))" : "Failed: \(krw_last_error() ?? "unknown")"
                    }
                    Button("Deinitialize") {
                        let r = krw_deinit()
                        ready = false
                        status = r == 0 ? "Deinitialized" : "Deinit failed"
                    }
                    .disabled(!ready)
                    Button("Run Probe") {
                        let r = krw_run_probe()
                        status = r == 0 ? "Probe OK" : "Probe failed: \(r)"
                    }
                    .disabled(!ready)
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
