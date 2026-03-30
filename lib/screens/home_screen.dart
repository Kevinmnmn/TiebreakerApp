import 'package:flutter/material.dart';
import 'processing_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  late AnimationController _animController;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideUp;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeIn = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideUp = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic));
    _animController.forward();
    _controller.addListener(() {
      setState(() => _hasText = _controller.text.isNotEmpty);
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: Stack(
        children: [
          // Background ambient glow
          Positioned(
            top: -120,
            left: -80,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF6C3EE8).withOpacity(0.25),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            right: -60,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFE040FB).withOpacity(0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Main content
          SafeArea(
            child: FadeTransition(
              opacity: _fadeIn,
              child: SlideTransition(
                position: _slideUp,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 60),

                      // Icon badge
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6C3EE8), Color(0xFFB06EF5)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6C3EE8).withOpacity(0.5),
                              blurRadius: 20,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.balance_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Headline
                      const Text(
                        'Tiebreaker',
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 42,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: -1.5,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'AI-powered clarity for your\nhardest decisions.',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.45),
                          height: 1.6,
                          letterSpacing: 0.1,
                        ),
                      ),

                      const SizedBox(height: 56),

                      // Input label
                      Text(
                        'WHAT ARE YOU DECIDING?',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF9B6EF5).withOpacity(0.9),
                          letterSpacing: 2.2,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Input field
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: _hasText
                                ? const Color(0xFF6C3EE8).withOpacity(0.6)
                                : Colors.white.withOpacity(0.08),
                            width: 1.5,
                          ),
                          color: Colors.white.withOpacity(0.04),
                        ),
                        child: TextField(
                          controller: _controller,
                          maxLines: 4,
                          minLines: 4,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            height: 1.6,
                          ),
                          decoration: InputDecoration(
                            hintText:
                            'e.g. Should I quit my job to start a startup?',
                            hintStyle: TextStyle(
                              color: Colors.white.withOpacity(0.22),
                              fontSize: 15,
                              height: 1.6,
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.all(20),
                          ),
                          cursorColor: const Color(0xFF9B6EF5),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // CTA Button
                      AnimatedOpacity(
                        opacity: _hasText ? 1.0 : 0.4,
                        duration: const Duration(milliseconds: 250),
                        child: GestureDetector(
                          onTap: _hasText
                              ? () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (_, anim, __) =>
                                    ProcessingScreen(
                                        decision: _controller.text),
                                transitionsBuilder: (_, anim, __, child) =>
                                    FadeTransition(
                                        opacity: anim, child: child),
                                transitionDuration:
                                const Duration(milliseconds: 500),
                              ),
                            );
                          }
                              : null,
                          child: Container(
                            width: double.infinity,
                            height: 58,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF6C3EE8),
                                  Color(0xFFB06EF5),
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              boxShadow: _hasText
                                  ? [
                                BoxShadow(
                                  color: const Color(0xFF6C3EE8)
                                      .withOpacity(0.45),
                                  blurRadius: 24,
                                  offset: const Offset(0, 8),
                                ),
                              ]
                                  : [],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Text(
                                  'Help me Decide',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Icon(Icons.arrow_forward_rounded,
                                    color: Colors.white, size: 20),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const Spacer(),

                      // Footer hint
                      Center(
                        child: Text(
                          'Powered by Gemini AI',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withOpacity(0.2),
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}