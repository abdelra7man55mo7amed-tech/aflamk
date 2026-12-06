
import 'package:flutter/material.dart';

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  static const Color backgroundColor = Color(0xFF111114);
  static const Color redColor = Color(0xFFED0012);
  static const Color pinkColor = Color(0xFFF0B6B2);

  // Your movie images
  static const String horizonImage = 'assets/imgs/avatar.png';
  static const String neonImage = 'assets/imgs/goodfalles.png';
  static const String valkyrieImage = 'assets/imgs/inception.png';
  static const String duneImage = 'assets/imgs/darknight.png';
  static const String echoesImage = 'assets/imgs/godfater.png';
  static const String quietImage = 'assets/imgs/inter.png';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 52,
          child: _buildMovieGallery(),
        ),
        Expanded(
          flex: 48,
          child: _buildContent(),
        ),
      ],
    );
  }

  // =========================================
  // MOVIE GALLERY
  // =========================================

  Widget _buildMovieGallery() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        return Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              left: -width * 0.13,
              top: height * 0.02,
              width: width * 0.43,
              height: height * 0.55,
              child: Transform.rotate(
                angle: -0.13,
                child: _moviePoster(
                  image: neonImage,
                  radius: 20,
                  title: 'NEON EVOLUTION',
                  subtitle: 'SCI-FI • HDR',
                ),
              ),
            ),

            Positioned(
              right: -width * 0.12,
              top: height * 0.02,
              width: width * 0.43,
              height: height * 0.46,
              child: Transform.rotate(
                angle: 0.12,
                child: _moviePoster(
                  image: valkyrieImage,
                  radius: 20,
                  title: 'Valkyrie 2099',
                  subtitle: 'ACTION • CYBERPUNK',
                ),
              ),
            ),

            Positioned(
              left: -width * 0.13,
              top: height * 0.60,
              width: width * 0.42,
              height: height * 0.50,
              child: Transform.rotate(
                angle: -0.12,
                child: _moviePoster(
                  image: duneImage,
                  radius: 20,
                  title: 'Dune: Odyssey',
                  subtitle: 'EPIC • ADVENTURE',
                ),
              ),
            ),

            Positioned(
              right: -width * 0.15,
              top: height * 0.51,
              width: width * 0.43,
              height: height * 0.53,
              child: Transform.rotate(
                angle: 0.12,
                child: _moviePoster(
                  image: quietImage,
                  radius: 25,
                  title: 'The Quiet Storm',
                  subtitle: 'DRAMA • FESTIVAL',
                ),
              ),
            ),

            Positioned(
              left: width * 0.30,
              top: height * 0.64,
              width: width * 0.51,
              height: height * 0.53,
              child: Transform.rotate(
                angle: -0.045,
                child: _moviePoster(
                  image: echoesImage,
                  radius: 25,
                  title: 'Echoes',
                  subtitle: 'MYSTERY • THRILLER',
                ),
              ),
            ),

            Positioned(
              left: width * 0.245,
              top: height * 0.035,
              width: width * 0.51,
              height: height * 0.58,
              child: Transform.rotate(
                angle: -0.09,
                child: _buildMainPoster(),
              ),
            ),

            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.40, 0.72, 1.0],
                      colors: [
                        Colors.transparent,
                        backgroundColor.withOpacity(0.75),
                        backgroundColor,
                      ],
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: 5,
              left: 0,
              right: 0,
              child: Center(
                child: _buildCollectionLabel(),
              ),
            ),
          ],
        );
      },
    );
  }

  // =========================================
  // MAIN POSTER
  // =========================================

  Widget _buildMainPoster() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: redColor.withOpacity(0.20),
            blurRadius: 25,
            spreadRadius: 3,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(horizonImage, fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.transparent,
                    Colors.black.withOpacity(0.85),
                  ],
                  stops: const [0.25, 0.50, 1.0],
                ),
              ),
            ),

            Positioned(
              top: 10,
              left: 10,
              right: 10,
              child: Row(
                children: [
                  _posterBadge('NEW', background: redColor),
                  const SizedBox(width: 5),
                  _posterBadge(
                    '4K HDR',
                    background: const Color(0xFF29282C),
                  ),
                  const Spacer(),
                  _posterBadge(
                    '★ 9.4',
                    background: const Color(0xFFFFC400),
                    textColor: const Color(0xFF27200A),
                  ),
                ],
              ),
            ),

            Positioned(
              left: 9,
              right: 9,
              bottom: 10,
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: const Color(0xCC10151B),
                  border: Border.all(
                    color: const Color(0xFF00A9FF),
                    width: 2,
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'TRENDING NOW',
                      style: TextStyle(
                        color: Color(0xFFFF7777),
                        fontSize: 8,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Horizon Fracture',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Sci-Fi • Thriller • 2h 28m',
                      style: TextStyle(
                        color: Color(0xFFE0D7D7),
                        fontSize: 8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================
  // OTHER MOVIE POSTERS
  // =========================================

  Widget _moviePoster({
    required String image,
    required double radius,
    required String title,
    required String subtitle,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(image, fit: BoxFit.cover),

          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.85),
                ],
              ),
            ),
          ),

          Positioned(
            left: 8,
            right: 5,
            bottom: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white70,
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

  Widget _posterBadge(
    String text, {
    required Color background,
    Color textColor = Colors.white,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 8,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  Widget _buildCollectionLabel() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF282326),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: redColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 7),
          const Text(
            'UNLIMITED CINEMATIC CURATION',
            style: TextStyle(
              color: Color(0xFFE8B8B6),
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const SizedBox(height: 5),
          RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w800,
                height: 1.30,
              ),
              children: [
                TextSpan(
                  text: 'Discover Movies ',
                  style: TextStyle(color: Color(0xFFF0EDF0)),
                ),
                TextSpan(
                  text: "You'll",
                  style: TextStyle(color: Color(0xFFFF3346)),
                ),
                TextSpan(
                  text: ' Love',
                  style: TextStyle(color: pinkColor),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Explore thousands of movies from different '
            'genres and countries, tailored to your tastes.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFC5A8A9),
              fontSize: 12,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 12),

          Wrap(
            alignment: WrapAlignment.center,
            spacing: 7,
            runSpacing: 7,
            children: [
              _categoryChip(
                icon: Icons.local_fire_department,
                text: 'Action',
                iconColor: const Color(0xFFFF9A80),
              ),
              _categoryChip(
                icon: Icons.rocket_launch,
                text: 'Sci-Fi',
                iconColor: const Color(0xFF86B7FF),
              ),
              _categoryChip(
                icon: Icons.emoji_events,
                text: 'Award Winners',
                iconColor: const Color(0xFFFFD36B),
              ),
              _categoryChip(
                icon: Icons.theaters,
                text: 'Indie Cinema',
                iconColor: const Color(0xFFFFA9A1),
              ),
            ],
          ),
          const SizedBox(height: 13),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF1C1B1F),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: redColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                const Flexible(
                  child: Text(
                    'OVER 120,000+ TITLES IN 4K DOLBY ATMOS',
                    maxLines: 1,
                    style: TextStyle(
                      color: Color(0xFFE6B9B5),
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryChip({
    required IconData icon,
    required String text,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF29282D),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: iconColor),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(
              color: Color(0xFFE5E0E2),
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}