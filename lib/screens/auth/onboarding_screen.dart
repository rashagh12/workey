import 'package:flutter/material.dart';
import 'package:m_pro/core/constants/image.dart';
import 'package:m_pro/screens/auth/welcome_screen.dart';
//import '../../../core/constants/app_images.dart';
//import '../../auth/login_screen.dart';
import '../../widgets/onboarding_page.dart';
import 'login_screen.dart';
//import 'widgets/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {

  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> pages = [
    {
      "image": AppImages.img1,
      "title": "Start Your Career with Confidence",
      "desc": "Discover job opportunities tailored to your skills and ambitions.",
    },
    {
      "image":AppImages.img2,
      "title": "Work Your Way & Grow",
      "desc": "Choose between jobs or freelancing and build your career path.",
    },
    {
      "image": AppImages.img3,
      "title": "All in One Platform",
      "desc": "Apply, get tested, and attend interviews  with a smart system that supports you. .",
    },
  ];

  void nextPage() {
    if (currentIndex < pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const WelcomeScreen(),
        ),
      );
    }
  }

  void skip() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [

            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemCount: pages.length,
                itemBuilder: (context, index) {
                  final page = pages[index];

                  return OnboardingPage(
                    image: page["image"]!,
                    title: page["title"]!,
                    description: page["desc"]!,
                  );
                },
              ),
            ),

            /// Indicator + Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  GestureDetector(
                    onTap: skip,
                    child: const Text(
                      "Skip",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),

                  Row(
                    children: List.generate(
                      pages.length,
                          (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: currentIndex == index
                              ? const Color(0xFF1B4FBF)
                              : Colors.grey.shade300,
                        ),
                      ),
                    ),
                  ),

                  GestureDetector(
                    onTap: nextPage,
                    child: Container(
                      width: 55,
                      height: 55,
                      decoration: const BoxDecoration(
                        color: Color(0xFF1B4FBF),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                      ),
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
}