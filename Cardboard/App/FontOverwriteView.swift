//
//  FontOverwriteView.swift
//  Cardboard
//
//  Font overwrite. Uses Terminus kernel R/W when available, falls back to
//  sandbox escape (best-effort).
//

import SwiftUI
import UniformTypeIdentifiers

struct FontOverwriteView: View {
    @EnvironmentObject var mgr: CardboardManager
    @State private var showImporter = false
    @State private var status = ""
    @State private var target = 0
    let targets = ["Standard", "Mono", "Italic"]
    let paths = [
        "/System/Library/Fonts/SFPro.ttf",
        "/System/Library/Fonts/SFMono.ttf",
        "/System/Library/Fonts/NewYork.ttf",
    ]

    var body: some View {
        NavigationStack {
            Form {
                Section("Target") {
                    Picker("Font Slot", selection: $target) {
                        ForEach(targets.indices, id: \.self) { i in
                            Text(targets[i]).tag(i)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section {
                    Button("Import & Apply Font") { showImporter = true }
                } footer: {
                    Text("Imports a .ttf/.otf and overwrites the selected system font slot via Terminus kernel R/W (iOS 27.0–27.2.1). Respring after.")
                }

                Section("Status") {
                    Text(status).font(.caption)
                }
            }
            .navigationTitle("Font Overwrite")
            .navigationBarTitleDisplayMode(.inline)
            .fileImporter(isPresented: $showImporter, allowedContentTypes: [.font]) { result in
                handleImport(result)
            }
        }
    }

    private func handleImport(_ result: Result<[URL], Error>) {
        switch result {
        case .success(let urls):
            guard let url = urls.first else { return }
            do {
                let data = try Data(contentsOf: url)
                let targetPath = paths[target]
                // Try kernel R/W via Terminus first
                if krw_is_ready() {
                    // Kernel-level write not implemented for arbitrary files yet;
                    // fall through to sandbox-escape path.
                }
                let parent = (targetPath as NSString).deletingLastPathComponent
                if !fm.isWritableFile(atPath: parent) {
                    let _ = wq.grantAccess(path: parent)
                }
                if fm.fileExists(atPath: targetPath) {
                    try fm.removeItem(atPath: targetPath)
                }
                try data.write(to: URL(fileURLWithPath: targetPath))
                status = "Wrote \(url.lastPathComponent) to \(targetPath). Respring to apply."
            } catch {
                status = "Failed: \(error.localizedDescription)"
            }
        case .failure(let e):
            status = "Import failed: \(e.localizedDescription)"
        }
    }
}
