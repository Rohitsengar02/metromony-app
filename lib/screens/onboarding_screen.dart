import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';
import '../theme.dart';
import 'registration_screen.dart';
import 'dashboard_screen.dart';
import '../models/registration_model.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  late VideoPlayerController _videoController1;
  late VideoPlayerController _videoController2;
  late VideoPlayerController _videoController3;
  late VideoPlayerController _videoController4;
  bool _isVideo1Initialized = false;
  bool _isVideo2Initialized = false;
  bool _isVideo3Initialized = false;
  bool _isVideo4Initialized = false;

  @override
  void initState() {
    super.initState();
    _videoController1 = VideoPlayerController.asset(
      'assets/onbord/downloaded_file_1.mp4',
    )..initialize().then((_) {
        setState(() {
          _isVideo1Initialized = true;
        });
        _videoController1.setLooping(true);
        _videoController1.setVolume(0.0);
        _videoController1.play();
      }).catchError((error) {
        debugPrint("Error loading video 1: $error");
      });

    _videoController2 = VideoPlayerController.asset(
      'assets/onbord/downloaded_file_2.mp4',
    )..initialize().then((_) {
        setState(() {
          _isVideo2Initialized = true;
        });
        _videoController2.setLooping(true);
        _videoController2.setVolume(0.0);
        _videoController2.play();
      }).catchError((error) {
        debugPrint("Error loading video 2: $error");
      });

    _videoController3 = VideoPlayerController.asset(
      'assets/onbord/downloaded_file_3.mp4',
    )..initialize().then((_) {
        setState(() {
          _isVideo3Initialized = true;
        });
        _videoController3.setLooping(true);
        _videoController3.setVolume(0.0);
        _videoController3.play();
      }).catchError((error) {
        debugPrint("Error loading video 3: $error");
      });

    _videoController4 = VideoPlayerController.asset(
      'assets/onbord/downloaded_file_7.mp4',
    )..initialize().then((_) {
        setState(() {
          _isVideo4Initialized = true;
        });
        _videoController4.setLooping(true);
        _videoController4.setVolume(0.0);
        _videoController4.play();
      }).catchError((error) {
        debugPrint("Error loading video 7: $error");
      });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _videoController1.dispose();
    _videoController2.dispose();
    _videoController3.dispose();
    _videoController4.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView(
        controller: _pageController,
        children: [
          _buildOnboardingPage(
            size: size,
            videoController: _videoController1,
            isInitialized: _isVideo1Initialized,
            title: "Welcome",
            subtitle: "Let's sign you up before we start",
            onBtnTap: () {
              _pageController.nextPage(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
              );
            },
          ),
          _buildOnboardingPage(
            size: size,
            videoController: _videoController2,
            isInitialized: _isVideo2Initialized,
            title: "Discover",
            subtitle: "Find your ideal match aligned with your heritage & values",
            onBtnTap: () {
              _pageController.nextPage(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
              );
            },
          ),
          _buildOnboardingPage(
            size: size,
            videoController: _videoController3,
            isInitialized: _isVideo3Initialized,
            title: "Connect",
            subtitle: "Start meaningful conversations and build bonds that last",
            onBtnTap: () {
              _pageController.nextPage(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
              );
            },
          ),
          _buildGetStartedPage(
            size: size,
            videoController: _videoController4,
            isInitialized: _isVideo4Initialized,
          ),
        ],
      ),
    );
  }

  Widget _buildOnboardingPage({
    required Size size,
    required VideoPlayerController videoController,
    required bool isInitialized,
    required String title,
    required String subtitle,
    required VoidCallback onBtnTap,
  }) {
    return Stack(
      children: [
        // 1. Background Video (Auto-play, looping, muted)
        Positioned(
          top: -size.height * 0.20,
          left: 0,
          right: 0,
          height: size.height * 1.16,
          child: Stack(
            children: [
              isInitialized
                  ? SizedBox.expand(
                      child: FittedBox(
                        fit: BoxFit.cover,
                        child: SizedBox(
                          width: videoController.value.size.width,
                          height: videoController.value.size.height,
                          child: VideoPlayer(videoController),
                        ),
                      ),
                    )
                  : Container(
                      color: Colors.black,
                      child: const Center(
                        child: CircularProgressIndicator(color: AppColors.accent),
                      ),
                    ),
              // Gradient shadow overlay at the bottom of the video section
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.0),
                        Colors.black.withOpacity(0.75),
                      ],
                      stops: const [0.5, 0.75, 1.0],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // 2. Layered Waves (For that depth effect in the screenshot)
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          height: size.height * 0.33,
          child: Stack(
            children: [
              // Wave Layer 1 (Darkest gray strip, highest up, most slope & altitude)
              PhysicalShape(
                clipper: BottomWaveClipper(yOffset: -25, curveHeight: 175),
                color: const Color(0xFF0F0F11),
                elevation: 6,
                shadowColor: Colors.black.withOpacity(0.5),
                child: const SizedBox.expand(),
              ),
              // Wave Layer 2 (Medium dark gray strip, shifted down, medium slope)
              PhysicalShape(
                clipper: BottomWaveClipper(yOffset: 0, curveHeight: 155),
                color: const Color(0xFF222227),
                elevation: 8,
                shadowColor: Colors.black.withOpacity(0.5),
                child: const SizedBox.expand(),
              ),
              // Wave Layer 3 (Light gray strip, shifted down, lower slope)
              PhysicalShape(
                clipper: BottomWaveClipper(yOffset: 25, curveHeight: 135),
                color: const Color(0xFF3D3D47),
                elevation: 10,
                shadowColor: Colors.black.withOpacity(0.5),
                child: const SizedBox.expand(),
              ),
              // Wave Layer 4 (Bottom White Section, front-most, lowest slope)
              PhysicalShape(
                clipper: BottomWaveClipper(yOffset: 50, curveHeight: 125),
                color: Colors.white,
                elevation: 12,
                shadowColor: Colors.black.withOpacity(0.4),
                child: Container(
                  padding: const EdgeInsets.only(top: 75, left: 32, right: 32, bottom: 28),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              title,
                              style: GoogleFonts.bebasNeue(
                                fontSize: 64,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                letterSpacing: 1.5,
                                height: 1.0,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              subtitle,
                              style: GoogleFonts.outfit(
                                fontSize: 15,
                                color: Colors.black.withOpacity(0.8),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Circular Arrow Play Button
                      GestureDetector(
                        onTap: onBtnTap,
                        child: Container(
                          width: 56,
                          height: 56,
                          decoration: const BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.play_arrow_rounded,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGetStartedPage({
    required Size size,
    required VideoPlayerController videoController,
    required bool isInitialized,
  }) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Top Video (Height: 55% of screen, flat bottom cut)
          SizedBox(
            height: size.height * 0.55,
            width: double.infinity,
            child: isInitialized
                ? FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: videoController.value.size.width,
                      height: videoController.value.size.height,
                      child: VideoPlayer(videoController),
                    ),
                  )
                : Container(
                    color: Colors.black,
                    child: const Center(
                      child: CircularProgressIndicator(color: AppColors.accent),
                    ),
                  ),
          ),
          // Bottom Content Section
          Expanded(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Let's\nget started",
                        style: GoogleFonts.outfit(
                          fontSize: 44,
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Everything start from here",
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          color: Colors.black54,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      // Log in button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF7C43C),
                            foregroundColor: Colors.black,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(26),
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => DashboardScreen(userProfile: RegistrationModel()),
                              ),
                            );
                          },
                          child: Text(
                            "Log in",
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Sign up button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF333333),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(26),
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const RegistrationScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Sign up",
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Clipper to generate the premium wave shape
class BottomWaveClipper extends CustomClipper<Path> {
  final double yOffset;
  final double curveHeight;

  BottomWaveClipper({required this.yOffset, required this.curveHeight});

  @override
  Path getClip(Size size) {
    var path = Path();
    // Start on the left, slightly down from top depending on offset
    double startY = yOffset + 40;
    path.moveTo(0, startY);

    // First curve down towards middle-right
    var firstControlPoint = Offset(size.width * 0.45, startY - curveHeight - 10);
    var firstEndPoint = Offset(size.width * 0.72, startY + 60);

    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );

    // Second curve dipping down on the right
    var secondControlPoint = Offset(size.width * 0.85, startY + 95);
    var secondEndPoint = Offset(size.width, startY + 50);

    path.quadraticBezierTo(
      secondControlPoint.dx,
      secondControlPoint.dy,
      secondEndPoint.dx,
      secondEndPoint.dy,
    );

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}
