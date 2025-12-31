import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../utils/theme.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _glowController;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    // Navigate to home screen after 3.5 seconds
    Future.delayed(const Duration(milliseconds: 3500), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                const HomeScreen(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 800),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _glowController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final logoSize = screenWidth * 0.45;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.gradientStart,
              AppTheme.gradientMiddle,
              AppTheme.gradientEnd,
              AppTheme.lightBlue,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),

                // Animated Logo with Glow Effect
                AnimatedBuilder(
                  animation: _glowController,
                  builder: (context, child) {
                    return Container(
                      width: logoSize,
                      height: logoSize,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.white.withOpacity(
                                0.4 + (_glowController.value * 0.3)),
                            blurRadius: 40 + (_glowController.value * 30),
                            spreadRadius: 10 + (_glowController.value * 15),
                          ),
                          BoxShadow(
                            color: AppTheme.accentBlue.withOpacity(0.6),
                            blurRadius: 60,
                            spreadRadius: 20,
                          ),
                        ],
                      ),
                      child: AnimatedBuilder(
                        animation: _pulseController,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: 1.0 + (_pulseController.value * 0.05),
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    AppTheme.white,
                                    AppTheme.accentBlue.withOpacity(0.9),
                                    AppTheme.lightBlue.withOpacity(0.7),
                                  ],
                                ),
                                border: Border.all(
                                  color: AppTheme.white.withOpacity(0.5),
                                  width: 3,
                                ),
                              ),
                              padding: EdgeInsets.all(screenWidth * 0.05),
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/images/applogo.png',
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                )
                    .animate()
                    .fadeIn(duration: 800.ms)
                    .scale(delay: 200.ms, duration: 600.ms),

                SizedBox(height: screenHeight * 0.06),

                // App Name with Animated Text
                DefaultTextStyle(
                  style: GoogleFonts.righteous(
                    fontSize: screenWidth * 0.1,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.white,
                    letterSpacing: 2,
                    shadows: [
                      Shadow(
                        color: AppTheme.darkBlue.withOpacity(0.5),
                        offset: const Offset(0, 4),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: AnimatedTextKit(
                    animatedTexts: [
                      TypewriterAnimatedText(
                        'LalaAdsZone',
                        speed: const Duration(milliseconds: 150),
                      ),
                    ],
                    totalRepeatCount: 1,
                    displayFullTextOnTap: true,
                  ),
                )
                    .animate()
                    .fadeIn(delay: 600.ms, duration: 600.ms)
                    .slideY(begin: 0.3, end: 0, delay: 600.ms),

                SizedBox(height: screenHeight * 0.018),

                // Tagline
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'Sticker Printing Management',
                      style: GoogleFonts.poppins(
                        fontSize: screenWidth * 0.04,
                        color: AppTheme.white.withOpacity(0.95),
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ).animate().fadeIn(delay: 1200.ms, duration: 600.ms),

                const Spacer(flex: 2),

                // Loading Indicator
                SizedBox(
                  width: screenWidth * 0.15,
                  height: screenWidth * 0.15,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppTheme.white.withOpacity(0.9),
                    ),
                    strokeWidth: 3,
                  ),
                ).animate().fadeIn(delay: 1800.ms).scale(delay: 1800.ms),

                SizedBox(height: screenHeight * 0.035),

                // Branding with Glowing Pegas
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FittedBox(
                        child: Text(
                          'Powered by ',
                          style: GoogleFonts.poppins(
                            fontSize: screenWidth * 0.035,
                            color: AppTheme.white.withOpacity(0.9),
                            fontWeight: FontWeight.w400,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      AnimatedBuilder(
                        animation: _glowController,
                        builder: (context, child) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.03,
                              vertical: screenHeight * 0.008,
                            ),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(screenWidth * 0.03),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFFFD700).withOpacity(
                                      0.08 + (_glowController.value * 0.12)),
                                  blurRadius: 4 + (_glowController.value * 4),
                                  spreadRadius:
                                      0.5 + (_glowController.value * 1),
                                ),
                              ],
                            ),
                            child: ShaderMask(
                              shaderCallback: (bounds) => LinearGradient(
                                colors: [
                                  AppTheme.white,
                                  const Color(0xFFFFD700),
                                  AppTheme.white,
                                ],
                                stops: const [0.0, 0.5, 1.0],
                                tileMode: TileMode.mirror,
                              ).createShader(bounds),
                              child: FittedBox(
                                child: Text(
                                  'Pegas(Pvt)Ltd',
                                  style: GoogleFonts.righteous(
                                    fontSize: screenWidth * 0.04,
                                    color: AppTheme.white,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                )
                    .animate()
                    .fadeIn(delay: 2000.ms)
                    .shimmer(delay: 2200.ms, duration: 2000.ms),

                SizedBox(height: screenHeight * 0.05),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
