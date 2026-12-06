
import 'dart:ui';
import 'package:flutter/material.dart';

class OnboardingThirdScreen extends StatefulWidget {
  const OnboardingThirdScreen({super.key});

  @override
  State<OnboardingThirdScreen> createState() =>
      _OnboardingThirdScreenState();
}
class _OnboardingThirdScreenState extends State<OnboardingThirdScreen> {
  static const Color background = Color(0xFF111114);
  static const Color cardColor = Color(0xFF202024);
  static const Color primaryRed = Color(0xFFED0012);
  static const Color pink = Color(0xFFE8B5B3);

  int selectedCategory = 0;

  final List<String> categories = [
    'All (24)',
    'Sci-Fi (8)',
    'Thriller (6)',
    '+ Custom',
  ];

  final List<Map<String, String>> movies = [
    {
      'image': 'assets/imgs/sh.png',
      'title': 'Dune: Part Two',
      'status': 'Watched',
      'rating': '9.2',
    },
    {
      'image': 'assets/imgs/schlist.png',
      'title': 'Oppenheimer',
      'status': 'Want to Watch',
      'rating': '9.8',
    },
    {
      'image': 'assets/imgs/shutter.png',
      'title': 'Neon 2099',
      'status': 'Saved',
      'rating': '8.7',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        child: Column(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                const SizedBox(height: 5),

                                _buildCollectionCard(),

                                const SizedBox(height: 13),

                                _buildSyncLabel(),

                                const SizedBox(height: 9),

                                _buildTitle(),

                                const SizedBox(height: 5),

                                _buildDescription(),

                                const SizedBox(height: 14),

                                _buildFeatures(),
                              ],
                            ),

                            Column(
                              children: [
                                const SizedBox(height: 17),

                                _buildPageIndicator(),

                                const SizedBox(height: 15),

                                _buildGetStartedButton(),

                                const SizedBox(height: 11),

                                _buildSignIn(),

                                const SizedBox(height: 12),
                              ],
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
        ),
      ),
    );
  }

  // =========================================
  // HEADER
  // =========================================

  Widget _buildHeader() {
    return Container(
      height: 53,
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Row(
        children: [
          const Spacer(),

          const Text(
            'CineScope',
            style: TextStyle(
              color: Color(0xFFF0ECEF),
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),

          const Spacer(),

          GestureDetector(
            onTap: () {
              // Navigate to home screen
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF1C191C),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: const Color(0xFF352124),
                ),
                boxShadow: [
                  BoxShadow(
                    color: primaryRed.withOpacity(0.12),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: const Text(
                'Skip',
                style: TextStyle(
                  color: pink,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // COLLECTION CARD
  // =========================================

Widget _buildCollectionCard() {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(12, 12, 12, 13),
    decoration: BoxDecoration(
      border: Border.all(width: 1 , color: Colors.white),
      borderRadius: BorderRadius.all(Radius.circular(20))
    ),
    child: Column(
      children: [
        _buildCollectionHeader(),

        const SizedBox(height: 11),

        _buildNotification(),

        const SizedBox(height: 12),

        _buildCategories(),

        const SizedBox(height: 13),

        _buildMovieGallery(),
      ],
    ),
  );
}

  // =========================================
  // COLLECTION HEADER
  // =========================================

  Widget _buildCollectionHeader() {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: const Color(0xFF47252C),
            borderRadius: BorderRadius.circular(7),
          ),
          child: const Icon(
            Icons.bookmark_border,
            color: Color(0xFFFF9A91),
            size: 15,
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Weekend Binge & Masterpieces',
                style: TextStyle(
                  color: Color(0xFFEDE8EA),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 3),

              Row(
                children: [
                  Container(
                    width: 5,
                    height: 5,
                    decoration: const BoxDecoration(
                      color: Color(0xFF37D88C),
                      shape: BoxShape.circle,
                    ),
                  ),

                  const SizedBox(width: 4),

                  const Text(
                    'Auto-Synced Live',
                    style: TextStyle(
                      color: Color(0xFFC2A7A9),
                      fontSize: 8,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        Container(
          width: 27,
          height: 27,
          decoration: BoxDecoration(
            color: const Color(0xFF303035),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.more_vert,
            color: Colors.white70,
            size: 16,
          ),
        ),
      ],
    );
  }

  // =========================================
  // NOTIFICATION
  // =========================================

  Widget _buildNotification() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF303035).withOpacity(0.85),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.white.withOpacity(0.025),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              color: primaryRed,
              shape: BoxShape.circle,
            ),
          ),

          const SizedBox(width: 7),

          const Icon(
            Icons.movie_creation_outlined,
            color: Color(0xFFFFC56A),
            size: 13,
          ),

          const SizedBox(width: 7),

          const Expanded(
            child: Text(
              '3 new premieres matched your taste',
              maxLines: 2,
              style: TextStyle(
                color: Color(0xFFE6DFE2),
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 9,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: primaryRed,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Text(
              'NEW',
              style: TextStyle(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // CATEGORIES
  // =========================================

  Widget _buildCategories() {
    return SizedBox(
      height: 29,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) =>
            const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final isSelected = selectedCategory == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(
                horizontal: 11,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? primaryRed
                    : const Color(0xFF303035),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? primaryRed
                      : Colors.white.withOpacity(0.04),
                ),
              ),
              child: Text(
                categories[index],
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : const Color(0xFFD3C3C7),
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // =========================================
  // MOVIE GALLERY
  // =========================================

  Widget _buildMovieGallery() {
    return SizedBox(
      height: 185,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // Left poster
          Positioned(
            left: 8,
            top: 30,
            width: 94,
            height: 145,
            child: Transform.rotate(
              angle: -0.12,
              child: _buildMoviePoster(
                image: movies[0]['image']!,
                title: movies[0]['title']!,
                status: movies[0]['status']!,
                rating: movies[0]['rating']!,
                isCenter: false,
              ),
            ),
          ),

          // Right poster
          Positioned(
            right: 8,
            top: 27,
            width: 94,
            height: 145,
            child: Transform.rotate(
              angle: 0.12,
              child: _buildMoviePoster(
                image: movies[2]['image']!,
                title: movies[2]['title']!,
                status: movies[2]['status']!,
                rating: movies[2]['rating']!,
                isCenter: false,
              ),
            ),
          ),

          // Center poster
          Positioned(
            left: 68,
            right: 68,
            top: 13,
            height: 160,
            child: _buildMoviePoster(
              image: movies[1]['image']!,
              title: movies[1]['title']!,
              status: movies[1]['status']!,
              rating: movies[1]['rating']!,
              isCenter: true,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildMoviePoster({
    required String image,
    required String title,
    required String status,
    required String rating,
    required bool isCenter,
  }) {
    return Container(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(9),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              image,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFF252B35),
                  child: const Icon(
                    Icons.movie,
                    color: Colors.white54,
                  ),
                );
              },
            ),
            if (isCenter)
              Positioned(
                top: 7,
                left: 7,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: primaryRed,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check,
                        size: 9,
                        color: Colors.white,
                      ),
                      SizedBox(width: 3),
                      Text(
                        'SAVED',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 7,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            if (isCenter)
              Positioned(
                top: 7,
                right: 7,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xCC171719),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: Color(0xFFFFC72C),
                        size: 9,
                      ),
                      SizedBox(width: 3),
                      Text(
                        '9.8',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            if (!isCenter)
              Positioned(
                top: 8,
                right: 7,
                child: Icon(
                  Icons.check_circle_outline,
                  color: Colors.white70,
                  size: 15,
                ),
              ),

            Positioned(
              left: 5,
              right: 4,
              bottom: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: status == 'Want to Watch'
                          ? const Color(0xFFFFC400)
                          : const Color(0xAA25252A),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      status,
                      maxLines: 1,
                      style: TextStyle(
                        color: status == 'Want to Watch'
                            ? const Color(0xFF29200A)
                            : Colors.white,
                        fontSize: 7,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Color(0xFFFFC72C),
                        size: 10,
                      ),

                      const SizedBox(width: 3),

                      Text(
                        rating,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 8,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      if (isCenter) ...[
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xAA25252A),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            '4K UHD',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 7,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================
  // SYNC LABEL
  // =========================================

  Widget _buildSyncLabel() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF29252A),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.image_outlined,
            color: Color(0xFFFFA49A),
            size: 11,
          ),

          SizedBox(width: 6),

          Text(
            'Instant Cloud Sync & Premiere Alerts',
            style: TextStyle(
              color: Color(0xFFE6B9B6),
              fontSize: 9,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // TITLE
  // =========================================

  Widget _buildTitle() {
    return const Text(
      'Your Movies, Your Collection',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Color(0xFFF1EDF0),
        fontSize: 19,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
      ),
    );
  }

  // =========================================
  // DESCRIPTION
  // =========================================

  Widget _buildDescription() {
    return const Text(
      'Save your favorite cinema, organize tailored '
      'playlists, and track every screening across '
      'all your devices.',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Color(0xFFC5A9AC),
        fontSize: 12,
        height: 1.5,
      ),
    );
  }

  // =========================================
  // FEATURES
  // =========================================

  Widget _buildFeatures() {
    return Row(
      children: [
        Expanded(
          child: _buildFeatureItem(
            icon: Icons.notifications_active_outlined,
            title: 'Release Radar',
            subtitle: 'Theatrical & OTT alert',
          ),
        ),

        const SizedBox(width: 7),

        Expanded(
          child: _buildFeatureItem(
            icon: Icons.devices,
            title: 'Multi-Device',
            subtitle: 'TV, Tablet & Mobile',
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      height: 51,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF222226),
        border: Border.all(
          color: Colors.white.withOpacity(0.025),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: const Color(0xFF47282E),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(
              icon,
              color: const Color(0xFFFFA29A),
              size: 14,
            ),
          ),

          const SizedBox(width: 6),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFE5DDE0),
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFB9A4A7),
                    fontSize: 8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // PAGE INDICATOR
  // =========================================

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        final isActive = index == 2;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 21 : 7,
          height: 7,
          decoration: BoxDecoration(
            color: isActive
                ? primaryRed
                : const Color(0xFF39363D),
            borderRadius: BorderRadius.circular(10),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: primaryRed.withOpacity(0.5),
                      blurRadius: 9,
                    ),
                  ]
                : [],
          ),
        );
      }),
    );
  }

  // =========================================
  // GET STARTED BUTTON
  // =========================================

  Widget _buildGetStartedButton() {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        onPressed: () {
          // Navigate to login / home screen
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryRed,
          foregroundColor: Colors.white,
          elevation: 10,
          shadowColor: primaryRed.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Get Started',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),

            SizedBox(width: 7),

            Icon(
              Icons.auto_awesome,
              size: 17,
            ),
          ],
        ),
      ),
    );
  }

  // =========================================
  // SIGN IN
  // =========================================

  Widget _buildSignIn() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Already have an account? ',
          style: TextStyle(
            color: Color(0xFFB49FA2),
            fontSize: 10,
          ),
        ),

        GestureDetector(
          onTap: () {
            // Navigate to login screen
          },
          child: const Text(
            'Sign In',
            style: TextStyle(
              color: Color(0xFFE9D7D9),
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}