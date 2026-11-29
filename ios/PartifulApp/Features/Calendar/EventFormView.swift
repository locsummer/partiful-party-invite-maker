import SwiftUI

public struct EventFormView: View {
    @State private var event: PartyEvent
    @Environment(\.dismiss) private var dismiss
    
    @State private var isSaving: Bool = false
    @State private var showConfirmation: Bool = false
    @State private var confirmationMessage: String = ""
    @State private var errorMessage: String?
    @State private var showErrorAlert: Bool = false
    
    public init(event: PartyEvent) {
        _event = State(initialValue: event)
    }
    
    public var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Party Details").foregroundColor(AppTheme.brightViolet)) {
                    TextField("Event Name", text: $event.title)
                        .foregroundColor(.white)
                    TextField("Location", text: $event.location)
                        .foregroundColor(.white)
                    TextField("Event Description", text: $event.eventDescription, axis: .vertical)
                        .lineLimit(3)
                        .foregroundColor(.white)
                }
                .listRowBackground(AppTheme.surfaceElevated)
                
                Section(header: Text("Date & Time").foregroundColor(AppTheme.brightViolet)) {
                    DatePicker("Starts", selection: $event.startDate)
                        .tint(AppTheme.brightViolet)
                    DatePicker("Ends", selection: $event.endDate, in: event.startDate...)
                        .tint(AppTheme.brightViolet)
                }
                .listRowBackground(AppTheme.surfaceElevated)
                
                Section(header: Text("Reminders & Calendar").foregroundColor(AppTheme.brightViolet)) {
                    Toggle("Add reminder before event", isOn: $event.hasReminder)
                        .tint(AppTheme.brightViolet)
                    
                    if event.hasReminder {
                        Picker("Remind Before", selection: $event.reminderMinutesBefore) {
                            Text("15 minutes").tag(15)
                            Text("30 minutes").tag(30)
                            Text("1 hour").tag(60)
                            Text("2 hours").tag(120)
                            Text("1 day").tag(1440)
                        }
                    }
                    
                    TextField("Additional Notes (e.g., dress code, BYOB)", text: $event.notes, axis: .vertical)
                        .lineLimit(2)
                        .foregroundColor(.white)
                }
                .listRowBackground(AppTheme.surfaceElevated)
                
                Section {
                    Button(action: saveToCalendar) {
                        HStack {
                            Spacer()
                            if isSaving {
                                ProgressView()
                                    .tint(.white)
                            } else {
                                Image(systemName: "calendar.badge.plus")
                                Text("Save to Apple Calendar")
                                    .fontWeight(.bold)
                            }
                            Spacer()
                        }
                        .foregroundColor(.white)
                    }
                    .listRowBackground(AppTheme.partyGradient)
                }
            }
            .scrollContentBackground(.hidden)
            .background(AppTheme.backgroundDark)
            .navigationTitle("Save Event to Calendar")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
            .navigationDestination(isPresented: $showConfirmation) {
                CalendarConfirmationView(event: event, confirmationMessage: confirmationMessage) {
                    dismiss()
                }
            }
            .alert("Error", isPresented: $showErrorAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(errorMessage ?? "An error occurred while saving to Calendar.")
            }
        }
    }
    
    private func saveToCalendar() {
        isSaving = true
        Task {
            do {
                _ = try await CalendarService.shared.saveEvent(event)
                if event.hasReminder {
                    _ = try? await CalendarService.shared.saveReminder(event)
                }
                await MainActor.run {
                    isSaving = false
                    confirmationMessage = "The event \"\(event.title)\" has been successfully scheduled in Apple Calendar!"
                    showConfirmation = true
                }
            } catch {
                await MainActor.run {
                    isSaving = false
                    errorMessage = error.localizedDescription
                    showErrorAlert = true
                }
            }
        }
    }
}

public struct CalendarConfirmationView: View {
    public let event: PartyEvent
    public let confirmationMessage: String
    public let onDone: () -> Void
    
    public var body: some View {
        ZStack {
            AppTheme.backgroundDark
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                Spacer()
                
                ZStack {
                    Circle()
                        .fill(AppTheme.emeraldMint.opacity(0.2))
                        .frame(width: 120, height: 120)
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 72))
                        .foregroundColor(AppTheme.emeraldMint)
                }
                
                Text("Added to Calendar!")
                    .font(AppTypography.heroTitle)
                    .foregroundColor(.white)
                
                Text(confirmationMessage)
                    .font(AppTypography.body)
                    .foregroundColor(AppTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
                
                GlassCard {
                    VStack(alignment: .leading, spacing: 10) {
                        Label(event.title, systemImage: "sparkles")
                            .font(AppTypography.title3)
                            .foregroundColor(.white)
                        Label(event.location, systemImage: "mappin.and.ellipse")
                            .font(AppTypography.body)
                            .foregroundColor(AppTheme.textSecondary)
                        Label(event.startDate.formatted(date: .abbreviated, time: .shortened), systemImage: "clock.fill")
                            .font(AppTypography.body)
                            .foregroundColor(AppTheme.brightViolet)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.horizontal, 24)
                
                Spacer()
                
                NeonButton(
                    title: "Done",
                    icon: "checkmark",
                    gradient: AppTheme.partyGradient
                ) {
                    onDone()
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
            }
        }
        .navigationBarHidden(true)
    }
}
