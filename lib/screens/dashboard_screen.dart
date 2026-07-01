import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';
import '../models/registration_model.dart';
import 'profile_detail_screen.dart';
import 'chat_detail_screen.dart';

class DashboardScreen extends StatefulWidget {
  final RegistrationModel userProfile;

  const DashboardScreen({super.key, required this.userProfile});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  bool _showNearby = false;
  bool _isNearbyLoading = false;
  final Map<int, bool> _animatingHearts = {};

  // Expanded mock list of 7 matches to display in the feed
  final List<Map<String, dynamic>> _mockMatches = [
    {
      'name': 'Sophia M',
      'age': 25,
      'image': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600',
      'images': [
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600',
        'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=600',
        'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=600',
      ],
      'bio': 'Hi! I am a passionate software engineer who loves travel, coffee, and discovering local food spots. When I am not coding, you will find me sketching in Central Park or reading at a cozy café. Looking for someone who enjoys meaningful conversations, shares a love for arts, and values growth.',
      'tags': ['Tech', 'Travel', 'Arts', 'Coffee'],
      'occupation': 'Software Engineer',
      'religion': 'Christian',
      'city': 'Brooklyn, NY',
      'education': 'Masters in Computer Science',
      'college': 'Columbia University',
      'income': '12 - 15 LPA',
      'heightCm': '168 cm',
      'motherTongue': 'English',
      'diet': 'Veg',
      'caste': 'Roman Catholic',
      'gothra': 'N/A',
      'maritalStatus': 'Never Married',
      'likesCount': 1250,
      'viewsCount': 5400,
    },
    {
      'name': 'Jemma Ray',
      'age': 27,
      'image': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=600',
      'images': [
        'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=600',
        'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=600',
        'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=600',
      ],
      'bio': 'Adventure seeker, hiking lover, and amateur chef! I believe life is a beautiful journey best shared with a positive companion. I work in digital marketing and spend my weekends exploring state parks or experimenting with new recipes. Let\'s connect if you enjoy nature hikes and deep talks.',
      'tags': ['Hiking', 'Fitness', 'Cooking', 'Marketing'],
      'occupation': 'Marketing Manager',
      'religion': 'Hindu',
      'city': 'Seattle, WA',
      'education': 'MBA in Marketing',
      'college': 'University of Washington',
      'income': '15 - 18 LPA',
      'heightCm': '162 cm',
      'motherTongue': 'Hindi',
      'diet': 'Veg',
      'caste': 'Brahmin',
      'gothra': 'Vashishta',
      'maritalStatus': 'Never Married',
      'likesCount': 940,
      'viewsCount': 4200,
    },
    {
      'name': 'Aria Patel',
      'age': 28,
      'image': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=600',
      'images': [
        'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=600',
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600',
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=600',
      ],
      'bio': 'Product Manager at a tech startup. Dog lover, weekend guitarist, and amateur photographer. I love attending music concerts and trying out street food. Looking for a partner who is passionate about their work, possesses a good sense of humor, and loves to explore new cities on weekends.',
      'tags': ['Tech', 'Music', 'Fitness', 'Guitar'],
      'occupation': 'Product Manager',
      'religion': 'Hindu',
      'city': 'Austin, TX',
      'education': 'B.Tech & MBA',
      'college': 'IIT Bombay',
      'income': '20 - 25 LPA',
      'heightCm': '165 cm',
      'motherTongue': 'Gujarati',
      'diet': 'Veg',
      'caste': 'Patel',
      'gothra': 'N/A',
      'maritalStatus': 'Never Married',
      'likesCount': 1530,
      'viewsCount': 6800,
    },
    {
      'name': 'Elena Rostova',
      'age': 26,
      'image': 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=600',
      'images': [
        'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=600',
        'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=600',
        'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=600',
      ],
      'bio': 'Fashion designer originally from Europe. Love classical art, sketch boarding, and visiting galleries. I value honesty, mutual respect, and a zest for life. Looking for a companion who appreciates design, loves traveling abroad, and is open to learning about different cultures.',
      'tags': ['Fashion', 'Art', 'Design', 'Travel'],
      'occupation': 'Fashion Designer',
      'religion': 'Orthodox',
      'city': 'New York, NY',
      'education': 'Bachelors in Fashion Design',
      'college': 'Parsons School of Design',
      'income': '18 - 22 LPA',
      'heightCm': '170 cm',
      'motherTongue': 'Russian',
      'diet': 'Non-Veg',
      'caste': 'N/A',
      'gothra': 'N/A',
      'maritalStatus': 'Never Married',
      'likesCount': 1100,
      'viewsCount': 5100,
    },
    {
      'name': 'Olivia Chen',
      'age': 29,
      'image': 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=600',
      'images': [
        'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=600',
        'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=600',
        'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=600',
      ],
      'bio': 'Data scientist with a love for numbers and stories. Love tennis, playing cello, and trying out cozy ramen shops in the city. Looking for an open-minded partner who enjoys board games, intelligence, cozy movie nights, and traveling to historical places.',
      'tags': ['Data', 'Music', 'Tennis', 'Gaming'],
      'occupation': 'Data Scientist',
      'religion': 'Buddhist',
      'city': 'San Francisco, CA',
      'education': 'Ph.D. in Statistics',
      'college': 'Stanford University',
      'income': '25 - 30 LPA',
      'heightCm': '160 cm',
      'motherTongue': 'Mandarin',
      'diet': 'Veg',
      'caste': 'N/A',
      'gothra': 'N/A',
      'maritalStatus': 'Never Married',
      'likesCount': 1820,
      'viewsCount': 7900,
    },
    {
      'name': 'Chloe Laurent',
      'age': 24,
      'image': 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=600',
      'images': [
        'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=600',
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=600',
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600',
      ],
      'bio': 'Architecture graduate. Lover of modern structures, sketch art, and exploring urban history. I like photography, visiting museums, and trying out specialty coffees. Looking for someone with a creative outlook, who values simplicity and enjoys spending time outdoors.',
      'tags': ['Architecture', 'Sketching', 'History', 'Coffee'],
      'occupation': 'Architect',
      'religion': 'Christian',
      'city': 'Boston, MA',
      'education': 'B.Arch',
      'college': 'Boston University',
      'income': '8 - 12 LPA',
      'heightCm': '167 cm',
      'motherTongue': 'French',
      'diet': 'Non-Veg',
      'caste': 'N/A',
      'gothra': 'N/A',
      'maritalStatus': 'Never Married',
      'likesCount': 780,
      'viewsCount': 3100,
    },
    {
      'name': 'Zoe Kapoor',
      'age': 28,
      'image': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=600',
      'images': [
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=600',
        'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=600',
        'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=600',
      ],
      'bio': 'Pediatric doctor. Passionate about child care, community service, baking, and weekend cycling. I enjoy playing board games and watching documentaries. Looking for a warm, family-oriented partner who values honesty, shares a love for animals, and enjoys simple pleasures.',
      'tags': ['Medicine', 'Baking', 'Cycling', 'Animals'],
      'occupation': 'Pediatrician',
      'religion': 'Sikh',
      'city': 'Chicago, IL',
      'education': 'MD in Pediatrics',
      'college': 'Northwestern University',
      'income': '30+ LPA',
      'heightCm': '163 cm',
      'motherTongue': 'Punjabi',
      'diet': 'Veg',
      'caste': 'Kapoor',
      'gothra': 'N/A',
      'maritalStatus': 'Never Married',
      'likesCount': 1650,
      'viewsCount': 7200,
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Premium Light Background
      body: SafeArea(
        child: Stack(
          children: [
            IndexedStack(
              index: _currentIndex,
              children: [
                _buildFeedTab(),
                _buildExploreTab(),
                _buildChatTab(),
                _buildProfileTab(),
              ],
            ),
            // Floating bottom navigation bar (Light themed)
            Positioned(
              bottom: 24,
              left: 24,
              right: 24,
              child: _buildBottomNavigationBar(),
            ),
          ],
        ),
      ),
    );
  }

  // 1. Feed Tab (Light theme with 7 scrollable matchmaking cards)
  Widget _buildFeedTab() {
    final size = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top Header Bar
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: const Color(0xFFFF2B6D).withOpacity(0.1),
                child: CircleAvatar(
                  radius: 23,
                  backgroundColor: Colors.grey.shade200,
                  child: _buildProfileImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150', radius: 23),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hello, ${widget.userProfile.fullName.isNotEmpty ? widget.userProfile.fullName.split(' ')[0] : 'Henry'}",
                    style: GoogleFonts.outfit(
                      color: Colors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, color: Colors.grey.shade600, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        widget.userProfile.city.isNotEmpty ? widget.userProfile.city : "Bangalore, IN",
                        style: GoogleFonts.outfit(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              // Search Icon Button
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.04),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.search, color: Colors.black87, size: 20),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Horizontal Stories Section (Light Theme)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SizedBox(
            height: 72,
            child: ListView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              children: [
                // Add button story
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: 60,
                    height: 60,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.04),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, color: Colors.black87, size: 24),
                  ),
                ),
                // Mock story avatars
                _buildStoryAvatar('https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150'),
                _buildStoryAvatar('https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=150'),
                _buildStoryAvatar('https://images.unsplash.com/photo-1517841905240-472988babdf9?w=150'),
                _buildStoryAvatar('https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),

        // Pill Toggle Selector ("Nearby" vs "For You")
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            height: 52,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.04),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _showNearby = true;
                        _isNearbyLoading = true;
                      });
                      Future.delayed(const Duration(milliseconds: 1200), () {
                        if (mounted) {
                          setState(() {
                            _isNearbyLoading = false;
                          });
                        }
                      });
                    },
                    child: Container(
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: _showNearby ? const Color(0xFFFF2B6D) : Colors.transparent,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.location_on_outlined, color: _showNearby ? Colors.white : Colors.grey.shade700, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            "Nearby",
                            style: GoogleFonts.outfit(
                              color: _showNearby ? Colors.white : Colors.grey.shade700,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _showNearby = false;
                        _isNearbyLoading = false;
                      });
                    },
                    child: Container(
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: !_showNearby ? const Color(0xFFFF2B6D) : Colors.transparent,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.favorite, color: !_showNearby ? Colors.white : Colors.grey.shade700, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            "For You",
                            style: GoogleFonts.outfit(
                              color: !_showNearby ? Colors.white : Colors.grey.shade700,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        // swipeable Card Viewport (PageView card deck)
        Expanded(
          child: _isNearbyLoading
              ? _buildSkeletonLoader(size)
              : PageView.builder(
                  controller: PageController(viewportFraction: 1.0),
                  itemCount: _mockMatches.length,
                  itemBuilder: (context, index) {
                    final match = _mockMatches[index];
                    final distance = "${(index * 1.2 + 0.8).toStringAsFixed(1)} km away";

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: AspectRatio(
                        aspectRatio: 0.80,
                        child: Stack(
                          children: [
                            // Background Card Photo
                            Positioned.fill(
                              child: GestureDetector(
                                onDoubleTap: () {
                                  setState(() {
                                    match['likesCount'] = (match['likesCount'] ?? 0) + 1;
                                    _animatingHearts[index] = true;
                                  });
                                  Future.delayed(const Duration(milliseconds: 800), () {
                                    if (mounted) {
                                      setState(() {
                                        _animatingHearts[index] = false;
                                      });
                                    }
                                  });
                                },
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(30),
                                  child: Image.network(
                                    match['image'],
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => Container(
                                      color: Colors.grey.shade200,
                                      child: const Center(
                                        child: Icon(Icons.broken_image_rounded, color: Colors.black26, size: 64),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Centered Heart Animation Overlay
                            if (_animatingHearts[index] == true)
                              Positioned.fill(
                                child: TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0.0, end: 1.0),
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.elasticOut,
                                  builder: (context, val, child) {
                                    return Transform.scale(
                                      scale: val,
                                      child: const Icon(
                                        Icons.favorite,
                                        color: Color(0xFFFF2B6D),
                                        size: 110,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            // Card Top-Right Location Label (Displays distance when Nearby is active)
                            Positioned(
                              top: 16,
                              right: 16,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.4),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.location_on_outlined, color: Colors.white, size: 14),
                                    const SizedBox(width: 4),
                                    Text(
                                      _showNearby ? "${match['city']} • $distance" : match['city'],
                                      style: GoogleFonts.outfit(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // Card Bottom Info Panel (Blur/Glassmorphism)
                            Positioned(
                              bottom: 16,
                              left: 16,
                              right: 16,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(24),
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                                  child: Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.85), // Light-theme glassmorphism
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(
                                        color: Colors.black.withOpacity(0.08),
                                        width: 1.5,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.05),
                                          blurRadius: 10,
                                          spreadRadius: 1,
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  width: 8,
                                                  height: 8,
                                                  decoration: const BoxDecoration(
                                                    color: Color(0xFF10B981),
                                                    shape: BoxShape.circle,
                                                  ),
                                                ),
                                                const SizedBox(width: 6),
                                                Text(
                                                  "Active",
                                                  style: GoogleFonts.outfit(
                                                    color: Colors.black87,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                const SizedBox(width: 6),
                                                const Icon(
                                                  Icons.verified_rounded,
                                                  color: Color(0xFFFF2B6D),
                                                  size: 16,
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              match['name'],
                                              style: GoogleFonts.outfit(
                                                color: Colors.black,
                                                fontSize: 26,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Row(
                                              children: [
                                                const Icon(Icons.favorite_rounded, color: Color(0xFFFF2B6D), size: 14),
                                                const SizedBox(width: 4),
                                                Text(
                                                  _formatCount(match['likesCount'] ?? 0),
                                                  style: GoogleFonts.outfit(color: Colors.grey.shade700, fontSize: 13, fontWeight: FontWeight.bold),
                                                ),
                                                const SizedBox(width: 12),
                                                Icon(Icons.remove_red_eye_rounded, color: Colors.grey.shade500, size: 14),
                                                const SizedBox(width: 4),
                                                Text(
                                                  _formatCount(match['viewsCount'] ?? 0),
                                                  style: GoogleFonts.outfit(color: Colors.grey.shade700, fontSize: 13, fontWeight: FontWeight.bold),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        // Action Button (Diagonal arrow)
                                        GestureDetector(
                                          onTap: () {
                                            Navigator.of(context).push(
                                              MaterialPageRoute(
                                                builder: (context) => ProfileDetailScreen(match: match),
                                              ),
                                            );
                                          },
                                          child: Container(
                                            width: 52,
                                            height: 52,
                                            decoration: const BoxDecoration(
                                              color: Color(0xFFFF2B6D),
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                              Icons.north_east_rounded,
                                              color: Colors.white,
                                              size: 24,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
        const SizedBox(height: 110), // Safe spacing for floating bottom navigation bar
      ],
    );
  }

  Widget _buildStoryAvatar(String imageUrl) {
    return Container(
      width: 60,
      height: 60,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFFF2B6D), width: 2),
      ),
      padding: const EdgeInsets.all(2),
      child: _buildProfileImage(imageUrl, radius: 26),
    );
  }

  // 2. Explore Tab (Light Theme Grid View of Matches)
  Widget _buildExploreTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 16),
          child: Text(
            "Discover",
            style: GoogleFonts.outfit(
              color: Colors.black,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Search Input Bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.04),
              borderRadius: BorderRadius.circular(24),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              style: GoogleFonts.outfit(fontSize: 15),
              decoration: InputDecoration(
                hintText: "Search by name, location, occupation...",
                hintStyle: GoogleFonts.outfit(color: Colors.grey.shade600),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        // Grid View of Matches
        Expanded(
          child: GridView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 120),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.72,
            ),
            itemCount: _mockMatches.length,
            itemBuilder: (context, index) {
              final match = _mockMatches[index];
              return GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => ProfileDetailScreen(match: match),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Image.network(
                            match['image'],
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              color: Colors.grey.shade100,
                              child: const Icon(Icons.person, color: Colors.grey, size: 40),
                            ),
                          ),
                        ),
                        // Dark overlay gradient at the bottom of grid item
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.7),
                                ],
                              ),
                            ),
                          ),
                        ),
                        // Profile Info Overlay
                        Positioned(
                          bottom: 12,
                          left: 12,
                          right: 12,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "${match['name']}, ${match['age']}",
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                match['occupation'],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.outfit(
                                  color: Colors.grey.shade300,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // 3. Chat Tab (Light Theme Conversation List)
  Widget _buildChatTab() {
    // Show top 3 matches as active conversations
    final List<Map<String, dynamic>> activeChats = [
      {
        'match': _mockMatches[0], // Sophia M
        'lastMsg': 'Pretty good! I am actually exploring some cozy coffee spots... ☕',
        'time': '10:35 AM',
        'unread': 1,
      },
      {
        'match': _mockMatches[1], // Jemma Ray
        'lastMsg': 'Hey there! How is your day going?',
        'time': 'Yesterday',
        'unread': 0,
      },
      {
        'match': _mockMatches[2], // Aria Patel
        'lastMsg': 'Sure, let\'s catch up this weekend!',
        'time': '2 days ago',
        'unread': 0,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 16),
          child: Text(
            "Messages",
            style: GoogleFonts.outfit(
              color: Colors.black,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.separated(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 120),
            itemCount: activeChats.length,
            separatorBuilder: (context, index) => Divider(color: Colors.black.withOpacity(0.04), height: 1),
            itemBuilder: (context, index) {
              final chat = activeChats[index];
              final match = chat['match'] as Map<String, dynamic>;

              return ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => ChatDetailScreen(match: match),
                    ),
                  );
                },
                leading: Stack(
                  children: [
                    _buildProfileImage(match['image'], radius: 26),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      match['name'],
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      chat['time'],
                      style: GoogleFonts.outfit(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          chat['lastMsg'],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            color: chat['unread'] > 0 ? Colors.black87 : Colors.grey.shade600,
                            fontSize: 14,
                            fontWeight: chat['unread'] > 0 ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ),
                      if (chat['unread'] > 0) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF2B6D),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            chat['unread'].toString(),
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // 4. Profile Tab (Light Theme)
  Widget _buildProfileTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 120),
      child: Column(
        children: [
          CircleAvatar(
            radius: 53,
            backgroundColor: const Color(0xFFFF2B6D).withOpacity(0.1),
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey.shade100,
              child: _buildProfileImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150', radius: 50),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            widget.userProfile.fullName.isNotEmpty ? widget.userProfile.fullName : "Henry Jones",
            style: GoogleFonts.outfit(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            widget.userProfile.occupation.isNotEmpty ? widget.userProfile.occupation : "Software Professional",
            style: GoogleFonts.outfit(color: Colors.grey.shade700, fontSize: 16),
          ),
          const SizedBox(height: 24),
          _buildInfoTile("Bio", widget.userProfile.bio.isNotEmpty ? widget.userProfile.bio : "No Bio specified"),
          _buildInfoTile("Religion", widget.userProfile.religion.isNotEmpty ? widget.userProfile.religion : "Hindu"),
          _buildInfoTile("Income", widget.userProfile.income.isNotEmpty ? widget.userProfile.income : "Not Specified"),
        ],
      ),
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.04)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.outfit(color: Colors.grey.shade600, fontSize: 13)),
          const SizedBox(height: 4),
          Text(value, style: GoogleFonts.outfit(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  // Translucent bottom navigation bar with 4 items (Light Theme)
  Widget _buildBottomNavigationBar() {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(36),
        border: Border.all(color: Colors.black.withOpacity(0.06), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, Icons.home_rounded),
          _buildNavItem(1, Icons.explore_rounded),
          _buildNavItem(2, Icons.chat_bubble_rounded),
          _buildNavItem(3, Icons.person_rounded),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon) {
    final isSelected = _currentIndex == index;

    if (isSelected) {
      return Container(
        width: 50,
        height: 50,
        decoration: const BoxDecoration(
          color: Color(0xFFFF2B6D),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      );
    }

    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Icon(
        icon,
        color: Colors.black.withOpacity(0.4),
        size: 24,
      ),
    );
  }

  Widget _buildProfileImage(String imageUrl, {required double radius}) {
    return ClipOval(
      child: SizedBox(
        width: radius * 2,
        height: radius * 2,
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: const Color(0xFFFF2B6D).withOpacity(0.1),
            alignment: Alignment.center,
            child: Icon(Icons.person, color: const Color(0xFFFF2B6D), size: radius),
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonLoader(Size size) {
    return PageView.builder(
      controller: PageController(viewportFraction: 0.88),
      itemCount: 2,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: AspectRatio(
            aspectRatio: 0.85,
            child: _SkeletonPulse(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.04),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.black.withOpacity(0.03)),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 120,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: 200,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String _formatCount(int count) {
    if (count >= 1000) {
      return "${(count / 1000).toStringAsFixed(1)}k";
    }
    return count.toString();
  }
}

class _SkeletonPulse extends StatefulWidget {
  final Widget child;
  const _SkeletonPulse({required this.child});

  @override
  State<_SkeletonPulse> createState() => _SkeletonPulseState();
}

class _SkeletonPulseState extends State<_SkeletonPulse> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.4, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: widget.child,
    );
  }
}
