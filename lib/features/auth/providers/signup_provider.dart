import 'package:flutter/foundation.dart';

enum Gender { male, female }

class SignupProvider extends ChangeNotifier {
  static const cities = [
    'Mumbai',
    'Pune',
    'Delhi',
    'Bengaluru',
    'Hyderabad',
    'Chennai',
    'Kolkata',
    'Ahmedabad',
  ];

  // Step 1
  String firstName = '';
  String lastName = '';
  String email = '';
  String password = '';
  String confirmPassword = '';
  Gender gender = Gender.male;
  bool obscurePassword = true;
  bool obscureConfirm = true;
  bool step1Submitted = false;

  // Step 2
  String? city;
  String phone = '';
  String otp = '';
  bool otpRequested = false;
  bool step2Submitted = false;

  // ---- Step 1 ----
  void setFirstName(String v) => _set(() => firstName = v);
  void setLastName(String v) => _set(() => lastName = v);
  void setEmail(String v) => _set(() => email = v);
  void setPassword(String v) => _set(() => password = v);
  void setConfirm(String v) => _set(() => confirmPassword = v);

  void setGender(Gender g) {
    gender = g;
    notifyListeners();
  }

  void toggleObscurePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  void toggleObscureConfirm() {
    obscureConfirm = !obscureConfirm;
    notifyListeners();
  }

  String? get firstNameError =>
      step1Submitted && firstName.trim().isEmpty ? 'Required' : null;
  String? get lastNameError =>
      step1Submitted && lastName.trim().isEmpty ? 'Required' : null;
  String? get emailError =>
      step1Submitted &&
          !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email.trim())
      ? 'Enter a valid email address'
      : null;
  String? get passwordError =>
      step1Submitted &&
          !RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[^A-Za-z0-9]).{8,}$')
              .hasMatch(password)
      ? 'Does not meet the password requirements'
      : null;
  String? get confirmError => step1Submitted && confirmPassword != password
      ? 'Passwords do not match'
      : null;

  bool submitStep1() {
    step1Submitted = true;
    notifyListeners();
    return firstNameError == null &&
        lastNameError == null &&
        emailError == null &&
        passwordError == null &&
        confirmError == null;
  }

  // ---- Step 2 ----
  void setCity(String? v) => _set(() => city = v);
  void setPhone(String v) => _set(() => phone = v);
  void setOtp(String v) => _set(() => otp = v);

  bool get phoneValid => RegExp(r'^\d{10}$').hasMatch(phone);

  void requestOtp() {
    if (!phoneValid) {
      step2Submitted = true;
      notifyListeners();
      return;
    }
    otpRequested = true;
    notifyListeners();
  }

  String? get cityError =>
      step2Submitted && city == null ? 'Select your city' : null;
  String? get phoneError =>
      step2Submitted && !phoneValid ? 'Enter a valid 10-digit number' : null;
  String? get otpError =>
      step2Submitted && otp.length != 6 ? 'Enter the 6-digit OTP' : null;

  bool submitStep2() {
    step2Submitted = true;
    notifyListeners();
    return cityError == null && phoneError == null && otpError == null;
  }

  void _set(VoidCallback fn) {
    fn();
    if (step1Submitted || step2Submitted) notifyListeners();
  }
}
