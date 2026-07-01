class RegistrationModel {
  // Step 1: Basics
  String fullName = '';
  String gender = 'Male';
  DateTime? dateOfBirth;
  String maritalStatus = 'Never Married';

  // Step 2: Contact
  String phone = '';
  String email = '';
  String country = 'India';
  String city = '';

  // Step 3: Religion
  String religion = 'Hindu';
  String motherTongue = 'Hindi';
  String caste = '';
  String gothra = '';

  // Step 4: Education & Career
  String education = 'Bachelors';
  String college = '';
  String occupation = 'Software Engineer';
  String income = '5 - 10 LPA';

  // Step 5: Physical & Lifestyle
  double heightCm = 170.0;
  String physicalStatus = 'Normal';
  String diet = 'Veg';
  String smokeHabit = 'No';
  String drinkHabit = 'No';

  // Step 6: Family
  String familyValues = 'Moderate';
  String familyType = 'Nuclear';
  String familyStatus = 'Middle Class';
  String fatherOccupation = '';
  String motherOccupation = '';

  // Step 7: Partner Expectations
  double partnerMinAge = 21;
  double partnerMaxAge = 35;
  String partnerReligion = 'Any';
  String partnerIncome = 'Any';

  // Step 8: Photo, Bio & Tags
  List<String> photos = []; // Base64 or local paths or placeholders
  String bio = '';
  List<String> selectedTags = [];

  // Helper method to check if step is complete
  bool isStepValid(int stepIndex) {
    switch (stepIndex) {
      case 0:
        return fullName.trim().isNotEmpty && dateOfBirth != null;
      case 1:
        return phone.trim().isNotEmpty && email.trim().isNotEmpty && city.trim().isNotEmpty;
      case 2:
        return religion.trim().isNotEmpty && motherTongue.trim().isNotEmpty;
      case 3:
        return education.trim().isNotEmpty && occupation.trim().isNotEmpty;
      case 4:
        return true; // Habits and physical status have defaults
      case 5:
        return true; // Family has defaults
      case 6:
        return true; // Partner expectations have defaults
      case 7:
        return bio.trim().isNotEmpty;
      default:
        return false;
    }
  }
}
