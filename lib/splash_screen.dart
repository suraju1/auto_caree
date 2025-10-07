import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:cached_network_image/cached_network_image.dart';

class SplashScreen extends StatefulWidget {
  final Widget nextScreen;
  const SplashScreen({super.key, required this.nextScreen});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutBack,
    );
    _controller.forward();

    // ⏱️ Delay 5 seconds then navigate
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => widget.nextScreen),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 🔹 Dark stylish bike background (network cached)
          CachedNetworkImage(
            imageUrl:
                "https://images.unsplash.com/photo-1518655048521-f130df041f66?auto=format&fit=crop&w=800&q=80",
            fit: BoxFit.cover,
            color: Colors.black.withOpacity(0.65),
            colorBlendMode: BlendMode.darken,
            placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator(color: Colors.white)),
            errorWidget: (context, url, error) => const Icon(Icons.error),
          ),

          // 🔹 Animated logo & text
          Center(
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 🧩 Lottie engine animation looping until navigation
                 
                  const SizedBox(height: 20),

                  // ⚙️ App name
                  Text(
                    "AutoCare",
                    style: GoogleFonts.orbitron(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ✨ Animated slogan
                  AnimatedTextKit(
                    animatedTexts: [
                      FadeAnimatedText(
                        'Your Ride, Our Pride ',
                        textStyle: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: 18,
                        ),
                        duration: const Duration(seconds: 3),
                      ),
                      FadeAnimatedText(
                        'Fast • Reliable • Trusted',
                        textStyle: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: 18,
                        ),
                        duration: const Duration(seconds: 3),
                      ),
                    ],
                    repeatForever: true,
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