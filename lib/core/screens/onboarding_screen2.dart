
import 'package:flutter/material.dart';

class OnboardingSecondScreen extends StatefulWidget {
  const OnboardingSecondScreen({super.key});

  @override
  State<OnboardingSecondScreen> createState() =>
      _OnboardingSecondScreenState();
}

class _OnboardingSecondScreenState
    extends State<OnboardingSecondScreen> {

  static const Color background = Color(0xFF111114);
  static const Color cardColor = Color(0xFF1C1C20);
  static const Color primaryRed = Color(0xFFED0012);
  static const Color pink = Color(0xFFE9B5B2);

  bool isExpanded = false;

  // Movie poster
static const String movieImage = 'assets/imgs/godfater1.png';

  // Cast images
  final List<Map<String, String>> cast = [
    {
      'image': 'assets/imgs/cast1.png',
      'name': 'Elena Vance',
      'role': 'Commander',
    },
    {
      'image': 'assets/imgs/cast2.png',
      'name': 'Marcus Cole',
      'role': 'Chief Pilot',
    },
    {
      'image': 'assets/imgs/cast3.png',
      'name': 'Aria Sterling',
      'role': 'Physicist',
    },
    {
      'image': 'assets/imgs/cast4.png',
      'name': 'C. Thorne',
      'role': 'Director',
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
                          horizontal: 19,
                        ),
                        child: Column(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                const SizedBox(height: 10),

                                _buildMovieCard(),

                                const SizedBox(height: 17),

                                _buildStepLabel(),

                                const SizedBox(height: 10),

                                _buildTitle(),

                                const SizedBox(height: 5),

                                _buildDescription(),
                              ],
                            ),

                            Column(
                              children: [
                                const SizedBox(height: 22),

                                _buildPageIndicator(),

                                const SizedBox(height: 19),

                                _buildContinueButton(),

                                const SizedBox(height: 20),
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
      height: 55,
      padding: const EdgeInsets.symmetric(horizontal: 22),
      decoration: const BoxDecoration(
        color: Color(0xFF121215),
      ),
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
  // MOVIE CARD
  // =========================================

  Widget _buildMovieCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white , width: 1),
      borderRadius: BorderRadius.all(Radius.circular(24))
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMovieImage(),

          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMovieMeta(),

                const SizedBox(height: 9),

                _buildMovieDescription(),

                const SizedBox(height: 9),

                _buildCastHeader(),

                const SizedBox(height: 8),

                _buildCastList(),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildMovieImage() {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(22),
      ),
      child: SizedBox(
        height: 145,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              movieImage,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFF202B38),
                  child: const Center(
                    child: Icon(
                      Icons.movie,
                      color: Colors.white54,
                      size: 40,
                    ),
                  ),
                );
              },
            ),
            Positioned(
              top: 10,
              left: 10,
              right: 10,
              child: Row(
                children: [
                  _ratingBadge(
                    icon: Icons.star,
                    text: '8.9',
                    color: const Color(0xFFFFC857),
                  ),

                  const SizedBox(width: 5),

                  _simpleBadge('IMDb'),

                  const Spacer(),

                  _ratingBadge(
                    icon: Icons.circle,
                    text: '94%',
                    color: primaryRed,
                  ),

                  const SizedBox(width: 8),

                  Container(
                    width: 21,
                    height: 21,
                    decoration: const BoxDecoration(
                      color: Color(0xFF6DD62C),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        '88',
                        style: TextStyle(
                          color: Color(0xFF15220D),
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Play button
            Center(
              child: GestureDetector(
                onTap: () {
                  // Play movie trailer
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: primaryRed,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x66ED0012),
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: Color(0xFF171014),
                    size: 29,
                  ),
                ),
              ),
            ),

            // Movie title
            const Positioned(
              left: 12,
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'NOW SCREENING',
                    style: TextStyle(
                      color: Color(0xFFFFA5A0),
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.8,
                    ),
                  ),

                  SizedBox(height: 4),

                  Text(
                    'Astraea: Beyond Horizons',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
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
  // RATING BADGES
  // =========================================

  Widget _ratingBadge({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: const Color(0xD817171B),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: color,
            size: 10,
          ),

          const SizedBox(width: 4),

          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 9,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _simpleBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: const Color(0xD817171B),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 9,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // =========================================
  // MOVIE META
  // =========================================

  Widget _buildMovieMeta() {
    final items = [
      '2h 45m',
      '4K Ultra HD',
      'Dolby Atmos',
      'Sci-Fi',
    ];

    return Wrap(
      spacing: 5,
      runSpacing: 6,
      children: items.map((item) {
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 9,
            vertical: 5,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF303035),
            borderRadius: BorderRadius.circular(7),
          ),
          child: Text(
            item,
            style: const TextStyle(
              color: Color(0xFFE4DADD),
              fontSize: 9,
              fontWeight: FontWeight.w700,
            ),
          ),
        );
      }).toList(),
    );
  }

  // =========================================
  // MOVIE DESCRIPTION
  // =========================================

  Widget _buildMovieDescription() {
    const String description =
        'When an elusive deep-space distress beacon '
        'pierces the Perseus arm, Commander Elena Vance '
        'must uncover the truth behind a mysterious signal '
        'that could change humanity forever.';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          description,
          maxLines: isExpanded ? null : 3,
          overflow: isExpanded ? null : TextOverflow.ellipsis,
          style: const TextStyle(
            color: Color(0xFFBCA6A9),
            fontSize: 11,
            height: 1.45,
          ),
        ),

        GestureDetector(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              isExpanded ? 'Read less' : 'Read more',
              style: const TextStyle(
                color: Color(0xFFFF7777),
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // =========================================
  // CAST HEADER
  // =========================================

  Widget _buildCastHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'TOP CAST & CREW',
          style: TextStyle(
            color: Color(0xFFE6C4C2),
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),

        GestureDetector(
          onTap: () {
            // Open all cast members
          },
          child: const Text(
            'All (18)',
            style: TextStyle(
              color: Color(0xFFD58C8B),
              fontSize: 9,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  // =========================================
  // CAST LIST
  // =========================================

  Widget _buildCastList() {
    return Row(
      children: cast.map((member) {
        return Expanded(
          child: Column(
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF414047),
                    width: 1,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    member['image']!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFF30343B),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white70,
                          size: 24,
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 6),

              Text(
                member['name']!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFFE5DDE0),
                  fontSize: 8,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 7),

              Text(
                member['role']!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFFB09DA1),
                  fontSize: 8,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // =========================================
  // STEP LABEL
  // =========================================

  Widget _buildStepLabel() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF292326),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.movie_creation_outlined,
            color: Color(0xFFFF9C8E),
            size: 10,
          ),

          SizedBox(width: 5),

          Text(
            'STEP 2 OF 3',
            style: TextStyle(
              color: Color(0xFFE6B9B6),
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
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
      'Every Movie Has a Story',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Color(0xFFF1EDF0),
        fontSize: 18,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.4,
      ),
    );
  }

  // =========================================
  // DESCRIPTION
  // =========================================

  Widget _buildDescription() {
    return const Text(
      'Discover curated synopses, verified ratings, '
      'genre tags, premiere dates, and complete '
      'cast insights.',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Color(0xFFC5A9AC),
        fontSize: 12,
        height: 1.55,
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
        final isActive = index == 1;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 22 : 7,
          height: 7,
          decoration: BoxDecoration(
            color: isActive
                ? primaryRed
                : const Color(0xFF39363D),
            borderRadius: BorderRadius.circular(10),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: primaryRed.withOpacity(0.45),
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
  // CONTINUE BUTTON
  // =========================================

  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        onPressed: () {
          // Navigate to onboarding screen 3
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryRed,
          foregroundColor: Colors.white,
          elevation: 10,
          shadowColor: primaryRed.withOpacity(0.35),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Continue',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),

            SizedBox(width: 6),

            Icon(
              Icons.arrow_forward,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}