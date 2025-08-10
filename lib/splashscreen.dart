import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mbshop/homescreen.dart';

class MubiqueApp extends StatelessWidget {
  const MubiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SplashScreen());
  }
}

// Splash Screen
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _bgController;

  @override
  void initState() {
    super.initState();
    // Delay animation start
 
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5500),
    );
    Future.delayed(const Duration(seconds: 1), () {
      _logoController.forward();
    });

    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();

    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Homescreen()),
      );
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _bgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bgSize = MediaQuery.of(context).size;

    final titleStyle = GoogleFonts.orbitron(
      fontSize: 55,
      fontWeight: FontWeight.bold,
      letterSpacing: 3,
      color: Colors.orange,
      shadows: const [
        Shadow(
          blurRadius: 7,

          color: Color.fromARGB(255, 5, 5, 5),
          offset: Offset(1, 3),
        ),
      ],
    );

    final subtitleStyle = const TextStyle(
      fontSize: 18,
      color: Colors.white70,
      fontWeight: FontWeight.w500,
      letterSpacing: 1.1,
    );

    return Scaffold(
      backgroundColor: Colors.grey,
      body: AnimatedBuilder(
        animation: _bgController,
        builder: (context, child) {
          return CustomPaint(
            painter: BackgroundPainter(_bgController.value),
            child: Container(
              width: bgSize.width,
              height: bgSize.height,
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Glowing animated logo
                  ScaleTransition(
                    scale: Tween(begin: 0.2, end: 1.0).animate(
                      CurvedAnimation(
                        parent: _logoController,
                        curve: Curves.elasticOut,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 60),
                      child: Container(
                        height: 110,
                        width: 110,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Colors.cyanAccent, Colors.red],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.cyanAccent.withAlpha(
                                (0.7 * 255).toInt(),
                              ), // ✅ fixed
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.shopping_bag_rounded,
                          size: 60,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // MUBIQUE animated letters
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      
                      animatedLetter(
                        'M',
                        0,
                        const Offset(200, 1000),
                        titleStyle,
                      ),
                      animatedLetter(
                        'U',
                        100,
                        const Offset(300, -450),
                        titleStyle,
                      ),
                      animatedLetter(
                        'B',
                        200,
                        const Offset(150, 500),
                        titleStyle,
                      ),
                      animatedLetter(
                        'I',
                        300,
                        const Offset(10, 100),
                        titleStyle,
                      ),
                      animatedLetter(
                        'Q',
                        400,
                        const Offset(50, 500),
                        titleStyle,
                      ),
                      animatedLetter(
                        'U',
                        500,
                        const Offset(-180, -450),
                        titleStyle,
                      ),
                      animatedLetter(
                        'E',
                        600,
                        const Offset(-100, 1000),
                        titleStyle,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Subtitle words
                  Wrap(
                    spacing: 12,
                    alignment: WrapAlignment.center,
                    children: [
                      animatedLetter(
                        'Style',
                        800,
                        const Offset(1210, 1100),
                        subtitleStyle,
                      ),
                      animatedLetter(
                        'Meets',
                        1000,
                        const Offset(-100, -1100),
                        subtitleStyle,
                      ),
                      animatedLetter(
                        'Innovation',
                        1200,
                        const Offset(-1200, 1100),
                        subtitleStyle,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Helper function for each animated letter or word

Widget animatedLetter(
  String text,
  int delayMillis,
  Offset beginOffset,
  TextStyle style,
) {
  return TweenAnimationBuilder(
    tween: Tween<Offset>(begin: beginOffset, end: Offset.zero),
    duration: const Duration(milliseconds: 2000),
    curve: Curves.ease,
    // dur: Duration(milliseconds: delayMillis),
    builder: (context, offset, child) {
      return Transform.translate(
        offset: offset,
        child: TweenAnimationBuilder(
          tween: Tween<double>(begin: 0.6, end: 1),
          duration: const Duration(milliseconds: 1000),
          curve: Curves.bounceIn,
          // delay: Duration(milliseconds: delayMillis),
          builder: (context, scale, child) {
            return Transform.scale(scale: scale, child: child);
          },
          child: child,
        ),
      );
    },
    child: Text(text, style: style),
  );
}

// Glowing animated background
class BackgroundPainter extends CustomPainter {
  final double progress;
  BackgroundPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 10; i++) {
      final radius = 250.0 + sin(progress * 2 * pi + i) * 80;
      final opacity = 0.02 * (10 - i);
      final baseColor = Color.lerp(
        const Color.fromARGB(255, 34, 1, 246),
        Colors.orange,
        i / 10,
      )!;
      final alpha = (opacity * 255).clamp(0.5, 255).toInt();
      paint.color = baseColor.withAlpha(alpha); // ✅ fixed
      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2.1),
        radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
