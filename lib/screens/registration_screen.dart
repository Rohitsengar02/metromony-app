import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';
import '../models/registration_model.dart';
import 'dashboard_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final PageController _pageController = PageController();
  final RegistrationModel _model = RegistrationModel();
  int _currentStep = 0;

  final _formKeys = List.generate(7, (_) => GlobalKey<FormState>());

  // Controller lists for step animations
  late List<VideoPlayerController> _videoControllers;
  final List<String> _videoAssets = [
    'assets/onbord/downloaded_file_1.mp4',
    'assets/onbord/downloaded_file_2.mp4',
    'assets/onbord/downloaded_file_3.mp4',
    'assets/onbord/downloaded_file_7.mp4', // login / start video
    'assets/onbord/downloaded_file_6.mp4', // registration screen top video
    'assets/onbord/downloaded_file_2.mp4',
    'assets/onbord/downloaded_file_1.mp4',
  ];
  final List<bool> _isControllersInitialized = List.generate(7, (_) => false);

  // Form Field Controllers & values
  final _nameController = TextEditingController();
  final _dobController = TextEditingController();
  String? _selectedGender;

  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  final _countryController = TextEditingController(text: "India");
  final _cityController = TextEditingController();

  final _occupationController = TextEditingController();
  final _educationController = TextEditingController();
  String? _selectedIncome;

  String? _selectedReligion;
  final _motherTongueController = TextEditingController();
  final _casteController = TextEditingController();

  String _selectedDiet = 'Veg';
  String _selectedDrink = 'No';
  String _selectedSmoke = 'No';

  final _bioController = TextEditingController();
  final List<String> _availableInterests = ["Music", "Cooking", "Travel", "Sports", "Tech", "Art", "Fitness", "Reading"];
  final List<String> _selectedInterests = [];

  @override
  void initState() {
    super.initState();
    _videoControllers = List.generate(_videoAssets.length, (index) {
      return VideoPlayerController.asset(_videoAssets[index])
        ..initialize().then((_) {
          if (mounted) {
            setState(() {
              _isControllersInitialized[index] = true;
            });
            _videoControllers[index].setLooping(true);
            _videoControllers[index].setVolume(0.0);
            if (index == 0) {
              _videoControllers[index].play();
            }
          }
        }).catchError((error) {
          debugPrint("Error initializing video $index: $error");
        });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    _dobController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _countryController.dispose();
    _cityController.dispose();
    _occupationController.dispose();
    _educationController.dispose();
    _motherTongueController.dispose();
    _casteController.dispose();
    _bioController.dispose();
    for (var controller in _videoControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onPageChanged(int index) {
    // Pause previous video controller, play new one
    _videoControllers[_currentStep].pause();
    setState(() {
      _currentStep = index;
    });
    if (_isControllersInitialized[_currentStep]) {
      _videoControllers[_currentStep].play();
    }
  }

  void _nextStep() {
    if (_currentStep < 6) {
      if (_formKeys[_currentStep].currentState?.validate() ?? true) {
        _formKeys[_currentStep].currentState?.save();
        _pageController.nextPage(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
        );
      }
    } else {
      // Step 7 Submission
      if (_formKeys[6].currentState?.validate() ?? true) {
        if (_selectedInterests.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please select at least one interest')),
          );
          return;
        }
        _formKeys[6].currentState?.save();

        // Populate the RegistrationModel with verified user entries
        _model.fullName = _nameController.text;
        _model.bio = _bioController.text;
        _model.city = _cityController.text;
        _model.occupation = _occupationController.text;
        _model.religion = _selectedReligion ?? "Hindu";
        _model.income = _selectedIncome ?? "5 - 10 LPA";
        _model.selectedTags = _selectedInterests;

        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => DashboardScreen(userProfile: _model),
          ),
        );
      }
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. Top Video Animation Box (Rectangular shape, flat bottom)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.36,
            child: Stack(
              children: [
                _isControllersInitialized[_currentStep]
                    ? SizedBox.expand(
                        child: FittedBox(
                          fit: BoxFit.cover,
                          child: SizedBox(
                            width: _videoControllers[_currentStep].value.size.width,
                            height: _videoControllers[_currentStep].value.size.height,
                            child: VideoPlayer(_videoControllers[_currentStep]),
                          ),
                        ),
                      )
                    : Container(
                        color: Colors.black,
                        child: const Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        ),
                      ),
                // Gradient overlay for visual aesthetics
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.4),
                          Colors.transparent,
                          Colors.black.withOpacity(0.6),
                        ],
                      ),
                    ),
                  ),
                ),
                // Back button if not step 1
                if (_currentStep > 0)
                  Positioned(
                    top: 48,
                    left: 16,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                      onPressed: _previousStep,
                    ),
                  ),
              ],
            ),
          ),

          // 2. White Card Container (Overlapping the video, containing stepper, form, and buttons)
          Positioned(
            top: size.height * 0.30,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 12,
                    spreadRadius: 3,
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Custom Progress Stepper showing completed steps as Checkmarks (Ticks)
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF9F9FB),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(32),
                        topRight: Radius.circular(32),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(7, (index) {
                        final isCompleted = index < _currentStep;
                        final isActive = index == _currentStep;
                        return Row(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isCompleted
                                    ? const Color(0xFF10B981) // Green for ticks
                                    : isActive
                                        ? const Color(0xFFF7C43C) // Active Gold
                                        : Colors.grey.shade300,
                                border: isActive
                                    ? Border.all(color: const Color(0xFFE5A81A), width: 1.5)
                                    : null,
                              ),
                              child: Center(
                                child: isCompleted
                                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                                    : Text(
                                        "${index + 1}",
                                        style: GoogleFonts.outfit(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          color: isActive ? Colors.black : Colors.grey.shade600,
                                        ),
                                      ),
                              ),
                            ),
                            if (index < 6)
                              Container(
                                width: (size.width - 240) / 6,
                                height: 2,
                                color: isCompleted
                                    ? const Color(0xFF10B981)
                                    : Colors.grey.shade300,
                              ),
                          ],
                        );
                      }),
                    ),
                  ),

                  // Multi-Step Form Layout
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      onPageChanged: _onPageChanged,
                      children: [
                        _buildStep(0, "Basic Details", _buildStep1()),
                        _buildStep(1, "Contact Information", _buildStep2()),
                        _buildStep(2, "Location & Residency", _buildStep3()),
                        _buildStep(3, "Career & Education", _buildStep4()),
                        _buildStep(4, "Heritage & Background", _buildStep5()),
                        _buildStep(5, "Lifestyle Choices", _buildStep6()),
                        _buildStep(6, "Personal Profile", _buildStep7()),
                      ],
                    ),
                  ),

                  // Bottom Action Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF333333),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(27),
                          ),
                          elevation: 0,
                        ),
                        onPressed: _nextStep,
                        child: Text(
                          _currentStep == 6 ? "Create Profile" : "Continue",
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep(int stepIndex, String heading, Widget content) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Form(
        key: _formKeys[stepIndex],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              heading,
              style: GoogleFonts.outfit(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Please complete all fields to proceed",
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: Colors.grey.shade500,
              ),
            ),
            const SizedBox(height: 24),
            content,
          ],
        ),
      ),
    );
  }

  // Step 1: Basic Details
  Widget _buildStep1() {
    return Column(
      children: [
        TextFormField(
          controller: _nameController,
          decoration: _inputDecoration("Full Name *", Icons.person_outline_rounded),
          validator: (val) => val == null || val.trim().isEmpty ? "Full name is required" : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _dobController,
          decoration: _inputDecoration("Date of Birth (YYYY-MM-DD) *", Icons.calendar_today_rounded),
          readOnly: true,
          onTap: () async {
            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime(2000),
              firstDate: DateTime(1960),
              lastDate: DateTime.now().subtract(const Duration(days: 6570)), // 18+ years
            );
            if (pickedDate != null) {
              setState(() {
                _dobController.text = "${pickedDate.toLocal()}".split(' ')[0];
              });
            }
          },
          validator: (val) => val == null || val.trim().isEmpty ? "Date of birth is required" : null,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          value: _selectedGender,
          decoration: _inputDecoration("Gender *", Icons.wc_rounded),
          items: ["Male", "Female", "Other"]
              .map((gender) => DropdownMenuItem(value: gender, child: Text(gender)))
              .toList(),
          onChanged: (val) => setState(() => _selectedGender = val),
          validator: (val) => val == null ? "Gender is required" : null,
        ),
      ],
    );
  }

  // Step 2: Contact Information
  Widget _buildStep2() {
    return Column(
      children: [
        TextFormField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: _inputDecoration("Email Address *", Icons.email_outlined),
          validator: (val) {
            if (val == null || val.trim().isEmpty) return "Email is required";
            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(val)) return "Enter a valid email address";
            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: _inputDecoration("Phone Number *", Icons.phone_android_rounded),
          validator: (val) => val == null || val.trim().isEmpty ? "Phone number is required" : null,
        ),
      ],
    );
  }

  // Step 3: Location & Residency
  Widget _buildStep3() {
    return Column(
      children: [
        TextFormField(
          controller: _countryController,
          decoration: _inputDecoration("Country *", Icons.map_outlined),
          validator: (val) => val == null || val.trim().isEmpty ? "Country is required" : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _cityController,
          decoration: _inputDecoration("City *", Icons.location_city_rounded),
          validator: (val) => val == null || val.trim().isEmpty ? "City is required" : null,
        ),
      ],
    );
  }

  // Step 4: Career & Education
  Widget _buildStep4() {
    return Column(
      children: [
        TextFormField(
          controller: _occupationController,
          decoration: _inputDecoration("Occupation *", Icons.work_outline_rounded),
          validator: (val) => val == null || val.trim().isEmpty ? "Occupation is required" : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _educationController,
          decoration: _inputDecoration("Highest Education *", Icons.school_outlined),
          validator: (val) => val == null || val.trim().isEmpty ? "Education is required" : null,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          value: _selectedIncome,
          decoration: _inputDecoration("Annual Income *", Icons.monetization_on_outlined),
          items: ["Under 5 LPA", "5 - 10 LPA", "10 - 20 LPA", "20 - 45 LPA", "45+ LPA"]
              .map((income) => DropdownMenuItem(value: income, child: Text(income)))
              .toList(),
          onChanged: (val) => setState(() => _selectedIncome = val),
          validator: (val) => val == null ? "Income is required" : null,
        ),
      ],
    );
  }

  // Step 5: Heritage & Background
  Widget _buildStep5() {
    return Column(
      children: [
        DropdownButtonFormField<String>(
          value: _selectedReligion,
          decoration: _inputDecoration("Religion *", Icons.church_outlined),
          items: ["Hindu", "Muslim", "Christian", "Sikh", "Jain", "Buddhist", "Other"]
              .map((rel) => DropdownMenuItem(value: rel, child: Text(rel)))
              .toList(),
          onChanged: (val) => setState(() => _selectedReligion = val),
          validator: (val) => val == null ? "Religion is required" : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _motherTongueController,
          decoration: _inputDecoration("Mother Tongue *", Icons.translate_rounded),
          validator: (val) => val == null || val.trim().isEmpty ? "Mother tongue is required" : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _casteController,
          decoration: _inputDecoration("Community / Caste *", Icons.people_outline_rounded),
          validator: (val) => val == null || val.trim().isEmpty ? "Community/caste is required" : null,
        ),
      ],
    );
  }

  // Step 6: Lifestyle Choices
  Widget _buildStep6() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildChoiceSection("Diet *", ["Veg", "Non-Veg", "Vegan"], _selectedDiet, (val) => setState(() => _selectedDiet = val)),
        const SizedBox(height: 20),
        _buildChoiceSection("Drink *", ["Yes", "No", "Occasionally"], _selectedDrink, (val) => setState(() => _selectedDrink = val)),
        const SizedBox(height: 20),
        _buildChoiceSection("Smoke *", ["Yes", "No", "Occasionally"], _selectedSmoke, (val) => setState(() => _selectedSmoke = val)),
      ],
    );
  }

  Widget _buildChoiceSection(String title, List<String> options, String currentVal, Function(String) onSelected) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        Row(
          children: options.map((opt) {
            final isSelected = opt == currentVal;
            return Container(
              margin: const EdgeInsets.only(right: 12),
              child: ChoiceChip(
                label: Text(opt),
                selected: isSelected,
                selectedColor: const Color(0xFFF7C43C),
                labelStyle: GoogleFonts.outfit(
                  color: isSelected ? Colors.black : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                backgroundColor: const Color(0xFFF4F4F5),
                onSelected: (_) => onSelected(opt),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // Step 7: Personal Profile & Interests
  Widget _buildStep7() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _bioController,
          maxLines: 3,
          decoration: _inputDecoration("Describe Yourself (Bio) *", Icons.edit_note_rounded),
          validator: (val) => val == null || val.trim().isEmpty ? "About me bio is required" : null,
        ),
        const SizedBox(height: 20),
        Text("Select Interests (Select at least 1) *", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _availableInterests.map((interest) {
            final isSelected = _selectedInterests.contains(interest);
            return FilterChip(
              label: Text(interest),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedInterests.add(interest);
                  } else {
                    _selectedInterests.remove(interest);
                  }
                });
              },
              selectedColor: const Color(0xFFF7C43C),
              labelStyle: GoogleFonts.outfit(
                color: isSelected ? Colors.black : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              backgroundColor: const Color(0xFFF4F4F5),
            );
          }).toList(),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.grey.shade500),
      labelStyle: GoogleFonts.outfit(color: Colors.grey.shade600),
      filled: true,
      fillColor: const Color(0xFFF9F9FB),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    );
  }
}
