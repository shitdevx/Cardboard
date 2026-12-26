//
//  TweaksView.swift
//  Cardboard
//
//  Created by lunginspector on 8/26/26.
//

import SwiftUI


struct TweaksView: View {
    @AppStorage("pbContainerHash") private var pbContainerHash = ""
    @AppStorage("mpContainerHash") private var mpContainerHash = ""
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            List {
                Section {
                    NavigationLink("Custom Wallpapers", destination: PosterBoardView()).disabled(pbContainerHash.isEmpty)
                    NavigationLink("Dialer Themer", destination: KeypadView()).disabled(mpContainerHash.isEmpty)
                    if librarySupported() { NavigationLink("Liquid Glass", destination: LiquidGlassView()) }
                } header: {
                    HeaderLabel("Theming & Appearance", symbol: "paintbrush")
                } footer: {
                    if pbContainerHash.isEmpty || mpContainerHash.isEmpty {
                        Text("It seems like one or more tweaks is not avaliable. It is likely that you installed Cardboard incorrectly.")
                    }
                }

                Section {
                    if librarySupported() {
                        NavigationLink("Preferences", destination: PrefsView())
                        if !isPad() && !isDuo() { NavigationLink("Resolution", destination: ResolutionView()) }
                    }
                    if wqSupported() {
                        NavigationLink("MobileGestalt", destination: GestaltView())
                        NavigationLink("Config Tweaks", destination: ConfigView())
                    }
                    NavigationLink("File Operations", destination: OperationsView())
                } header: {
                    HeaderLabel("System", symbol: "gear")
                }

                Section {
                    NavigationLink("Tweak Profiles", destination: ProfilesView())
                    NavigationLink("Tweak Diff", destination: TweakDiffView())
                    NavigationLink("Snapshots", destination: SnapshotsView())
                    NavigationLink("Export / Import", destination: ConfigExportView())
                    NavigationLink("Diagnostics", destination: DiagnosticsView())
                    NavigationLink("Help & FAQ", destination: HelpView())
                    NavigationLink("hotd0g", destination: Hotd0gView())
                    NavigationLink("Splork", destination: SplorkView())
                    NavigationLink("Terminus", destination: TerminusView())
                    NavigationLink("Cache Cleaner", destination: CacheCleanerView())
                    NavigationLink("Extra Editor", destination: ExtraEditorView())
                    NavigationLink("Font Overwrite", destination: FontOverwriteView())
                    NavigationLink("Tweak Repos", destination: RepoBrowserView())
                    NavigationLink("Crash Reports", destination: CrashReportsView())
                    NavigationLink("Largest Files", destination: LargestFilesView())
                    NavigationLink("Quick Settings", destination: QuickSettingsView())
                    NavigationLink("Device Info", destination: DeviceInfoView())
                    NavigationLink("Disk Usage", destination: DiskUsageView())
                    NavigationLink("Battery & Thermal", destination: BatteryInfoView())
                    NavigationLink("Empty Folders", destination: EmptyFoldersView())
                    NavigationLink("System Info", destination: SystemInfoView())
                    NavigationLink("File Hash", destination: FileHashView())
                    NavigationLink("Symlink Creator", destination: SymlinkView())
                    NavigationLink("Touch File", destination: TouchFileView())
                    NavigationLink("chmod", destination: ChmodView())
                    NavigationLink("Directory Tree", destination: DirTreeView())
                    NavigationLink("Folder Size", destination: FolderSizeView())
                    NavigationLink("Find Duplicates", destination: FindDuplicatesView())
                    NavigationLink("Installed Apps", destination: AppListerView())
                    NavigationLink("Area", destination: AreaConvView())
                    NavigationLink("Hex Dump", destination: HexDumpView())
                    NavigationLink("Age Calculator", destination: AgeCalcView())
                    NavigationLink("BMR Calculator", destination: BMRView())
                    NavigationLink("Inflation", destination: InflationView())
                } header: {
                    HeaderLabel("Tools", symbol: "wrench.and.screwdriver")
                }
            }
            .navigationTitle("Tweaks")
            .searchable(text: $searchText, prompt: "Search tweaks")
        }
    }
}
