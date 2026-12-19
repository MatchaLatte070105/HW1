import Foundation
import Combine

final class number_tools_controller: ObservableObject {
    @Published var single_input: String = ""
    @Published var first_input: String = ""
    @Published var second_input: String = ""

    @Published var single_result = single_number_result()
    @Published var pair_result = pair_number_result()

    let sample_presets: [number_sample_preset] = [
        number_sample_preset(title: "n=5 · (12,18)", single_value: "5", first_value: "12", second_value: "18"),
        number_sample_preset(title: "n=17 · (7,5)", single_value: "17", first_value: "7", second_value: "5"),
        number_sample_preset(title: "n=-3 · (20,30)", single_value: "-3", first_value: "20", second_value: "30")
    ]

    // MARK: - Single Number Operations
    func calculate_square() {
        guard let n = parse_single_number() else { return }
        single_result.square_text = "\(n * n)"
    }

    func calculate_cube() {
        guard let n = parse_single_number() else { return }
        single_result.cube_text = "\(n * n * n)"
    }

    func calculate_factorial() {
        guard let n = parse_single_number() else { return }
        if n < 0 {
            single_result.factorial_text = "N/A"
            single_result.error_message = "Factorial is undefined for negative numbers (n < 0)."
            return
        }
        if n > 20 {
            single_result.factorial_text = "Overflow"
            single_result.error_message = "Please enter n ≤ 20 to avoid 64-bit integer overflow."
            return
        }

        var value = 1
        if n > 0 {
            for i in 1...n {
                value *= i
            }
        }
        single_result.factorial_text = "\(value)"
    }

    func check_prime() {
        guard let n = parse_single_number() else { return }
        if n < 2 {
            single_result.prime_text = "No"
            return
        }

        var is_prime = true
        var divisor = 2
        while divisor * divisor <= n {
            if n % divisor == 0 {
                is_prime = false
                break
            }
            divisor += 1
        }
        single_result.prime_text = is_prime ? "Yes" : "No"
    }

    func calculate_all_single() {
        calculate_square()
        calculate_cube()
        calculate_factorial()
        check_prime()
    }

    // MARK: - Two Number Operations
    func calculate_gcd() {
        guard let (a, b) = parse_two_numbers() else { return }
        if a == 0 && b == 0 {
            pair_result.gcd_text = "Undefined"
            pair_result.error_message = "GCD(0, 0) is undefined."
            return
        }
        pair_result.gcd_text = "\(compute_gcd(a, b))"
    }

    func calculate_lcm() {
        guard let (a, b) = parse_two_numbers() else { return }
        if a == 0 || b == 0 {
            pair_result.lcm_text = "0"
            return
        }
        let divisor = compute_gcd(a, b)
        let lcm = abs((a / divisor) * b)
        pair_result.lcm_text = "\(lcm)"
    }

    func calculate_all_pair() {
        calculate_gcd()
        calculate_lcm()
    }

    func apply_preset(_ preset: number_sample_preset) {
        single_input = preset.single_value
        first_input = preset.first_value
        second_input = preset.second_value
        single_result.error_message = ""
        pair_result.error_message = ""
        calculate_all_single()
        calculate_all_pair()
    }

    func clear_all() {
        single_input = ""
        first_input = ""
        second_input = ""
        single_result = single_number_result()
        pair_result = pair_number_result()
    }

    // MARK: - Private Helpers
    private func parse_single_number() -> Int? {
        let trimmed = single_input.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let n = Int(trimmed) else {
            single_result.error_message = "Invalid input. Please enter a valid integer."
            return nil
        }
        single_result.error_message = ""
        return n
    }

    private func parse_two_numbers() -> (Int, Int)? {
        let a_trimmed = first_input.trimmingCharacters(in: .whitespacesAndNewlines)
        let b_trimmed = second_input.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let a = Int(a_trimmed), let b = Int(b_trimmed) else {
            pair_result.error_message = "Invalid input. Please enter valid integers for a and b."
            return nil
        }
        pair_result.error_message = ""
        return (a, b)
    }

    private func compute_gcd(_ a: Int, _ b: Int) -> Int {
        var x = abs(a)
        var y = abs(b)
        while y != 0 {
            let remainder = x % y
            x = y
            y = remainder
        }
        return x
    }
}
