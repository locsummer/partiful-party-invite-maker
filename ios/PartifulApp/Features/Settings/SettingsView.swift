import SwiftUI

public struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    
    @AppStorage("defaultExportFormat") private var defaultExportFormat: String = "PNG"
    @AppStorage("defaultResolution") private var defaultResolution: Double = 2.0
    @AppStorage("defaultReminderMinutes") private var defaultReminderMinutes: Int = 60
    
    @State private var showClearedAlert: Bool = false
    
    public init() {}
    
    public var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Export Preferences").foregroundColor(AppTheme.brightViolet)) {
                    Picker("Default Format", selection: $defaultExportFormat) {
                        Text("PNG").tag("PNG")
                        Text("JPG").tag("JPG")
                        Text("PDF").tag("PDF")
                    }
                    
                    Picker("Default Resolution", selection: $defaultResolution) {
                        Text("1x (1080p)").tag(1.0)
                        Text("2x (HD 4K)").tag(2.0)
                        Text("3x (Print 300 DPI)").tag(3.0)
                    }
                }
                .listRowBackground(AppTheme.surfaceElevated)
                
                Section(header: Text("Calendar & Reminders").foregroundColor(AppTheme.brightViolet)) {
                    Picker("Default Reminder Time", selection: $defaultReminderMinutes) {
                        Text("15 minutes").tag(15)
                        Text("30 minutes").tag(30)
                        Text("1 hour").tag(60)
                        Text("2 hours").tag(120)
                    }
                }
                .listRowBackground(AppTheme.surfaceElevated)
                
                Section(header: Text("Storage & Data").foregroundColor(AppTheme.brightViolet)) {
                    Button(action: {
                        DraftStorageService.shared.clearDraft()
                        showClearedAlert = true
                    }) {
                        Text("Clear Active Draft")
                            .foregroundColor(.red)
                    }
                }
                .listRowBackground(AppTheme.surfaceElevated)
                
                Section(header: Text("App Info").foregroundColor(AppTheme.brightViolet)) {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0 (Native Swift)")
                            .foregroundColor(AppTheme.textSecondary)
                    }
                    HStack {
                        Text("Platform")
                        Spacer()
                        Text("iOS 17+ (SwiftUI & MVVM)")
                            .foregroundColor(AppTheme.textSecondary)
                    }
                    HStack {
                        Text("Data Privacy")
                        Spacer()
                        Text("Offline-first 100%")
                            .foregroundColor(AppTheme.emeraldMint)
                    }
                }
                .listRowBackground(AppTheme.surfaceElevated)
            }
            .scrollContentBackground(.hidden)
            .background(AppTheme.backgroundDark)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
            }
            .alert("Draft Cleared!", isPresented: $showClearedAlert) {
                Button("OK", role: .cancel) {}
            }
        }
    }
}
