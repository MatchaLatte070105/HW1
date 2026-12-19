import Foundation

struct single_number_result {
    var square_text: String = "—"
    var cube_text: String = "—"
    var factorial_text: String = "—"
    var prime_text: String = "—"
    var error_message: String = ""
}

struct pair_number_result {
    var gcd_text: String = "—"
    var lcm_text: String = "—"
    var error_message: String = ""
}

struct number_sample_preset: Identifiable {
    let id = UUID()
    let title: String
    let single_value: String
    let first_value: String
    let second_value: String
}
