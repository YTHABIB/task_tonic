// lib/screens/onboarding/onboarding_screen.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import './home_screen.dart'; // HomeScreen ইম্পোর্ট করা হলো

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "title": "Plan Your Day",
      "text": "প্রতিদিন সর্বোচ্চ ৬টি গুরুত্বপূর্ণ কাজ করুন",
      "image": "assets/images/calendar_illus.png" // ডেমো ছবি
    },
    {
      "title": "Earn Rewards",
      "text": "কাজ সম্পন্ন করে পয়েন্ট ও ব্যাজ অর্জন করুন",
      "image": "assets/images/trophy_illus.png"
    },
    {
      "title": "Track Progress",
      "text": "আপনার অগ্রগতি দেখুন ও উন্নতি করুন",
      "image": "assets/images/growth_illus.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ৩টি পেজ (PageView)
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (value) => setState(() => _currentPage = value),
                itemCount: onboardingData.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Illustration Placeholder
                        Container(
                          height: 250,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.image_outlined, size: 80, color: AppColors.primary),
                        ),
                        const SizedBox(height: 40),
                        Text(onboardingData[index]["title"]!, style: AppTextStyles.heading1, textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        Text(onboardingData[index]["text"]!, style: AppTextStyles.bodyMedium, textAlign: TextAlign.center),
                      ],
                    ),
                  );
                },
              ),
            ),

            // নিচের ইন্ডিকেটর এবং বাটন
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      onboardingData.length,
                          (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 8),
                        height: 8,
                        width: _currentPage == index ? 24 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index ? AppColors.primary : AppColors.textLight.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // ঠিক করা ন্যাভিগেশন লজিক
                        if (_currentPage == onboardingData.length - 1) {
                          // শেষ পেজে থাকলে Home Screen এ যাবে
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => const HomeScreen())
                          );
                        } else {
                          // অন্য পেজে থাকলে নেক্সট পেজে স্লাইড করবে
                          _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeIn
                          );
                        }
                      },
                      child: Text(_currentPage == onboardingData.length - 1 ? "Get Started" : "Next"),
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