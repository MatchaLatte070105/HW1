import SwiftUI

struct ContentView: View {
    @StateObject private var controller = number_tools_controller()

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    pastel_theme.canvas_bg,
                    Color(red: 0.99, green: 0.96, blue: 0.92),
                    Color(red: 0.95, green: 0.90, blue: 0.92)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {
                    header_card
                    preset_bar
                    single_number_card
                    two_numbers_card
                    clear_button
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 16)
            }
        }
    }

    private var header_card: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                HStack(spacing: 6) {
                    Circle().fill(pastel_theme.coral_accent).frame(width: 8, height: 8)
                    Circle().fill(pastel_theme.peach_accent).frame(width: 8, height: 8)
                    Circle().fill(pastel_theme.sage_accent).frame(width: 8, height: 8)
                }
                Spacer()
                Text("MVC · SWIFTUI")
                    .font(.caption2.weight(.semibold))
                    .tracking(1.2)
                    .foregroundColor(pastel_theme.ink_muted)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(pastel_theme.pill_bg)
                    .clipShape(Capsule())
            }

            Text("Number Tools")
                .font(.system(size: 30, weight: .bold, design: .rounded))
                .foregroundColor(pastel_theme.ink_primary)

            Text("Small numbers, calm pastel UI, clean MVC architecture.")
                .font(.subheadline)
                .foregroundColor(pastel_theme.ink_muted)
        }
        .padding(18)
        .background(pastel_theme.card_bg)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: pastel_theme.rose_accent.opacity(0.14), radius: 16, x: 0, y: 8)
    }

    private var preset_bar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(controller.sample_presets) { preset in
                    Button {
                        controller.apply_preset(preset)
                    } label: {
                        Text(preset.title)
                            .font(.caption.weight(.semibold))
                            .foregroundColor(pastel_theme.ink_primary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(pastel_theme.card_bg)
                            .clipShape(Capsule())
                            .overlay(
                                Capsule().stroke(pastel_theme.pill_bg, lineWidth: 1.2)
                            )
                    }
                }
            }
        }
    }

    private var single_number_card: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Label("Single Number (n)", systemImage: "sparkles")
                    .font(.headline.weight(.semibold))
                    .foregroundColor(pastel_theme.ink_primary)
                Spacer()
                Text("n², n³, n!, Prime")
                    .font(.caption)
                    .foregroundColor(pastel_theme.ink_muted)
            }

            TextField("Enter an integer n (e.g. 5)", text: $controller.single_input)
                .keyboardType(.numbersAndPunctuation)
                .padding(.horizontal, 14)
                .padding(.vertical, 12)
                .background(pastel_theme.canvas_bg)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(
                            controller.single_result.error_message.isEmpty
                            ? pastel_theme.pill_bg
                            : pastel_theme.coral_accent,
                            lineWidth: 1.2
                        )
                )

            if !controller.single_result.error_message.isEmpty {
                error_banner(controller.single_result.error_message)
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                action_button("Square (n²)", fill: pastel_theme.coral_accent, action: controller.calculate_square)
                action_button("Cube (n³)", fill: pastel_theme.peach_accent, action: controller.calculate_cube)
                action_button("Factorial (n!)", fill: pastel_theme.rose_accent, action: controller.calculate_factorial)
                action_button("Prime Check", fill: pastel_theme.sage_accent, action: controller.check_prime)
            }

            Button(action: controller.calculate_all_single) {
                HStack(spacing: 6) {
                    Image(systemName: "wand.and.stars")
                    Text("Compute All for n")
                }
                .font(.subheadline.weight(.semibold))
                .foregroundColor(pastel_theme.ink_primary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 11)
                .background(pastel_theme.pill_bg)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                result_tile("n²", value: controller.single_result.square_text, accent: pastel_theme.coral_accent)
                result_tile("n³", value: controller.single_result.cube_text, accent: pastel_theme.peach_accent)
                result_tile("n!", value: controller.single_result.factorial_text, accent: pastel_theme.rose_accent)
                result_tile("Prime?", value: controller.single_result.prime_text, accent: pastel_theme.sage_accent)
            }
        }
        .padding(18)
        .background(pastel_theme.card_bg)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: pastel_theme.rose_accent.opacity(0.12), radius: 14, x: 0, y: 6)
    }

    private var two_numbers_card: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Label("Two Numbers (a, b)", systemImage: "circle.grid.2x2")
                    .font(.headline.weight(.semibold))
                    .foregroundColor(pastel_theme.ink_primary)
                Spacer()
                Text("GCD & LCM")
                    .font(.caption)
                    .foregroundColor(pastel_theme.ink_muted)
            }

            HStack(spacing: 10) {
                TextField("Value a", text: $controller.first_input)
                    .keyboardType(.numbersAndPunctuation)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 12)
                    .background(pastel_theme.canvas_bg)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(
                                controller.pair_result.error_message.isEmpty
                                ? pastel_theme.pill_bg
                                : pastel_theme.coral_accent,
                                lineWidth: 1.2
                            )
                    )

                TextField("Value b", text: $controller.second_input)
                    .keyboardType(.numbersAndPunctuation)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 12)
                    .background(pastel_theme.canvas_bg)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(
                                controller.pair_result.error_message.isEmpty
                                ? pastel_theme.pill_bg
                                : pastel_theme.coral_accent,
                                lineWidth: 1.2
                            )
                    )
            }

            if !controller.pair_result.error_message.isEmpty {
                error_banner(controller.pair_result.error_message)
            }

            HStack(spacing: 10) {
                action_button("GCD (UCLN)", fill: pastel_theme.sage_accent, action: controller.calculate_gcd)
                action_button("LCM (BCNN)", fill: pastel_theme.coral_accent, action: controller.calculate_lcm)
            }

            HStack(spacing: 10) {
                result_tile("GCD (UCLN)", value: controller.pair_result.gcd_text, accent: pastel_theme.sage_accent)
                result_tile("LCM (BCNN)", value: controller.pair_result.lcm_text, accent: pastel_theme.coral_accent)
            }
        }
        .padding(18)
        .background(pastel_theme.card_bg)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: pastel_theme.rose_accent.opacity(0.12), radius: 14, x: 0, y: 6)
    }

    private var clear_button: some View {
        Button(action: controller.clear_all) {
            HStack(spacing: 8) {
                Image(systemName: "arrow.counterclockwise")
                Text("Clear All")
            }
            .font(.subheadline.weight(.semibold))
            .foregroundColor(pastel_theme.ink_primary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(pastel_theme.card_bg)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(pastel_theme.pill_bg, lineWidth: 1.5)
            )
        }
    }

    private func action_button(_ title: String, fill: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 11)
                .background(fill)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
    }

    private func result_tile(_ title: String, value: String, accent: Color) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 6) {
                Circle().fill(accent.opacity(0.85)).frame(width: 7, height: 7)
                Text(title)
                    .font(.caption.weight(.medium))
                    .foregroundColor(pastel_theme.ink_muted)
            }
            Text(value)
                .font(.system(.title3, design: .rounded).weight(.bold))
                .foregroundColor(pastel_theme.ink_primary)
                .lineLimit(1)
                .minimumScaleFactor(0.65)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(pastel_theme.canvas_bg)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    private func error_banner(_ message: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: "exclamationmark.circle.fill")
                .foregroundColor(pastel_theme.coral_accent)
            Text(message)
                .font(.caption)
                .foregroundColor(pastel_theme.ink_primary)
            Spacer()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 9)
        .background(pastel_theme.coral_accent.opacity(0.16))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

#Preview {
    ContentView()
}
