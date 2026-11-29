import SwiftUI

public struct OnboardingSlide: Identifiable {
    public let id = UUID()
    public let title: String
    public let description: String
    public let iconName: String
    public let gradient: LinearGradient
}

public struct OnboardingView: View {
    public let onComplete: () -> Void
    @State private var currentStep: Int = 0
    
    let slides: [OnboardingSlide] = [
        OnboardingSlide(
            title: "Design Party Invites\nBold & Unique",
            description: "Over 11 curated categories for birthdays, weddings, holidays, music, and outdoor parties styled with modern Partiful aesthetics.",
            iconName: "wand.and.stars",
            gradient: AppTheme.partyGradient
        ),
        OnboardingSlide(
            title: "Professional\nMulti-Layer Editor",
            description: "Add personal photos, style typography with neon glow effects, vibrant stickers, and artistic color filters right on your phone.",
            iconName: "square.3.layers.3d.down.right",
            gradient: LinearGradient(colors: [AppTheme.brightViolet, AppTheme.cyanVibe], startPoint: .topLeading, endPoint: .bottomTrailing)
        ),
        OnboardingSlide(
            title: "Crisp Exports &\n1-Tap Calendar Sync",
            description: "Export high-resolution PNG, JPG, or print-ready PDF files. Share instantly via social apps and save events directly to Apple Calendar.",
            iconName: "calendar.badge.clock",
            gradient: LinearGradient(colors: [AppTheme.emeraldMint, AppTheme.amberGlow], startPoint: .topLeading, endPoint: .bottomTrailing)
        )
    ]
    
    public var body: some View {
        ZStack {
            AppTheme.backgroundDark
                .ignoresSafeArea()
            
            VStack {
                HStack {
                    Spacer()
                    Button("Skip") {
                        onComplete()
                    }
                    .font(AppTypography.caption)
                    .foregroundColor(AppTheme.textSecondary)
                    .padding()
                }
                
                TabView(selection: $currentStep) {
                    ForEach(0..<slides.count, id: \.self) { index in
                        let slide = slides[index]
                        VStack(spacing: 28) {
                            Spacer()
                            
                            ZStack {
                                Circle()
                                    .fill(slide.gradient)
                                    .frame(width: 160, height: 160)
                                    .blur(radius: 25)
                                    .opacity(0.6)
                                
                                Image(systemName: slide.iconName)
                                    .font(.system(size: 80))
                                    .foregroundColor(.white)
                            }
                            
                            VStack(spacing: 12) {
                                Text(slide.title)
                                    .font(AppTypography.heroTitle)
                                    .multilineTextAlignment(.center)
                                    .foregroundColor(.white)
                                
                                Text(slide.description)
                                    .font(AppTypography.body)
                                    .foregroundColor(AppTheme.textSecondary)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 32)
                            }
                            
                            Spacer()
                        }
                        .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                
                NeonButton(
                    title: currentStep == slides.count - 1 ? "Start Creating" : "Next",
                    icon: currentStep == slides.count - 1 ? "sparkles" : "arrow.right",
                    gradient: slides[currentStep].gradient
                ) {
                    if currentStep < slides.count - 1 {
                        withAnimation { currentStep += 1 }
                    } else {
                        onComplete()
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
            }
        }
    }
}
