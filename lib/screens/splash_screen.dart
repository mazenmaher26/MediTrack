import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _textController;
  late Animation<double> _logoScale;
  late Animation<Offset> _mediSlide;
  late Animation<Offset> _trackSlide;
  late Animation<double> _tagFade;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _logoScale = CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    );
    _mediSlide = Tween<Offset>(
      begin: const Offset(-1.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.easeOutCubic,
    ));
    _trackSlide = Tween<Offset>(
      begin: const Offset(1.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.easeOutCubic,
    ));
    _tagFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeIn),
    );
    _startSequence();
  }

  void _startSequence() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _logoController.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    _textController.forward();
    await Future.delayed(const Duration(milliseconds: 1500));
    _navigate();
  }

  void _navigate() {
    final user = FirebaseAuth.instance.currentUser;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
            user != null ? const HomeScreen() : const LoginScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A5C35),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _logoScale,
              child: Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: const Color(0xFF0E2316),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Center(
                  child: CustomPaint(
                    size: const Size(52, 52),
                    painter: LogoPainter(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            ClipRect(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SlideTransition(
                    position: _mediSlide,
                    child: const Text(
                      'Medi',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SlideTransition(
                    position: _trackSlide,
                    child: const Text(
                      'Track',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6EDB9A),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            FadeTransition(
              opacity: _tagFade,
              child: const Text(
                'Your health companion',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFFA8D5BC),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    final heartPath = Path();
    heartPath.moveTo(w * 0.5, h * 0.82);
    heartPath.cubicTo(
        w * 0.1, h * 0.55, w * 0.0, h * 0.3, w * 0.25, h * 0.15);
    heartPath.cubicTo(
        w * 0.37, h * 0.07, w * 0.5, h * 0.18, w * 0.5, h * 0.24);
    heartPath.cubicTo(
        w * 0.5, h * 0.18, w * 0.63, h * 0.07, w * 0.75, h * 0.15);
    heartPath.cubicTo(
        w * 1.0, h * 0.3, w * 0.9, h * 0.55, w * 0.5, h * 0.82);
    canvas.drawPath(heartPath, paint);

    final ecgPath = Path();
    ecgPath.moveTo(w * 0.08, h * 0.5);
    ecgPath.lineTo(w * 0.28, h * 0.5);
    ecgPath.lineTo(w * 0.36, h * 0.35);
    ecgPath.lineTo(w * 0.44, h * 0.65);
    ecgPath.lineTo(w * 0.5, h * 0.2);
    ecgPath.lineTo(w * 0.56, h * 0.5);
    ecgPath.lineTo(w * 0.72, h * 0.5);
    canvas.drawPath(ecgPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}