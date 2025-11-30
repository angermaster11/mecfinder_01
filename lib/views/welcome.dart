import 'package:flutter/material.dart';
import '../auth/login.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _controller = PageController();
  int _pageIndex = 0;

  final List<Map<String, dynamic>> pages = [
    {
      "icon": Icons.location_on_rounded,
      "bg": const Color(0xffE7F0FF),
      "iconColor": const Color(0xff0061FF),
      "title": "Track Your Mechanic",
      "subtitle":
          "Real-time tracking of your mechanic’s movement and accurate arrival timing.",
    },
    {
      "icon": Icons.shopping_cart_rounded,
      "bg": const Color(0xffE8FFE9),
      "iconColor": const Color(0xff00B34A),
      "title": "Shop Auto Parts",
      "subtitle":
          "Easily buy genuine auto parts, lubricants, and accessories at best prices.",
    },
    {
      "icon": Icons.handyman_rounded,
      "bg": const Color(0xffF4E7FF),
      "iconColor": const Color(0xff8A2BE2),
      "title": "Expert Mechanics",
      "subtitle":
          "Verified professionals ensuring reliable & high-quality vehicle service.",
    },
  ];

  void _nextPage() {
    if (_pageIndex == pages.length - 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Login()),
      );
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),

            // MAIN PAGES
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (i) => setState(() => _pageIndex = i),
                itemBuilder: (_, i) {
                  final item = pages[i];

                  return Column(
                    children: [
                      const SizedBox(height: 20),

                      // ICON AREA
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          color: item["bg"],
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 12,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Icon(
                          item["icon"],
                          size: 95,
                          color: item["iconColor"],
                        ),
                      ),

                      const SizedBox(height: 45),

                      // TITLE
                      Text(
                        item["title"],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: Color(0xff0D0D16),
                          letterSpacing: 0.3,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // SUBTITLE
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 38),
                        child: Text(
                          item["subtitle"],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15.5,
                            height: 1.55,
                            color: Color(0xff6E7C8A),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // PAGE INDICATOR
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                pages.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  width: _pageIndex == i ? 26 : 10,
                  height: 10,
                  decoration: BoxDecoration(
                    gradient: _pageIndex == i
                        ? const LinearGradient(
                            colors: [
                              Color(0xff0061FF),
                              Color(0xff2BC0E4),
                            ],
                          )
                        : null,
                    color: _pageIndex == i ? null : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // NEXT / GET STARTED BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xff0061FF),
                        Color(0xff2BC0E4),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: _nextPage,
                    child: Text(
                      _pageIndex == pages.length - 1
                          ? "Get Started"
                          : "Next",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            // SKIP BUTTON
            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const Login()),
                );
              },
              child: const Text(
                "Skip",
                style: TextStyle(
                  color: Color(0xff6E7C8A),
                  fontSize: 15.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.25,
                ),
              ),
            ),

            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}
