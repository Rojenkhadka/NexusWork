import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../widgets/app_button_widget.dart';
import '../widgets/app_logo_widget.dart';
import 'login_page.dart';

class OnboardingPage {
  const OnboardingPage({
    required this.icon,
    required this.title,
    required this.text,
    required this.panelColor,
    this.iconSize = 50,
    this.imagePath,
  });

  final IconData icon;
  final double iconSize;
  final String title;
  final String text;
  final Color panelColor;
  final String? imagePath;
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pageController = PageController();
  int currentPage = 0;

  final List<OnboardingPage> pages = const [
    OnboardingPage(
      icon: Icons.search,
      title: 'Find work that fits your skills',
      text: 'Browse jobs from local businesses and bid with your own price and timeline.',
      panelColor: Colors.white,
    ),
    OnboardingPage(
      icon: Icons.verified_user_outlined,
      title: 'Hire and pay safely',
      text: 'Compare bids, hire the right freelancer, and keep payment in escrow until the work is approved.',
      panelColor: Colors.white,
    ),
    OnboardingPage(
      icon: Icons.rocket_launch_outlined,
      title: "Let's get started",
      text: 'Create your free account and start finding work or hiring talent today.',
      panelColor: Colors.white,
    ),
  ];

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  void onButtonPressed() {
    if (currentPage == pages.length - 1) {
      goToLogin();
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isLastPage = currentPage == pages.length - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 12, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const AppLogo(size: 32),
                  isLastPage
                      ? const SizedBox(height: 48)
                      : TextButton(
                          onPressed: goToLogin,
                          child: const Text('Skip'),
                        ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                    child: Column(
                      children: [
                        Expanded(
                          child: Center(
                            child: Container(
                              width: 200,
                              height: 100,
                              decoration: BoxDecoration(
                                color: AppColors.background,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: page.imagePath != null
                                    ? Image.asset(
                                        page.imagePath!,
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.contain,
                                      )
                                    : Icon(
                                        page.icon,
                                        size: page.iconSize,
                                        color: AppColors.primary,
                                      ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          page.text,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            color: AppColors.textGrey,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pages.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: currentPage == index ? 28 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? AppColors.primary
                        : AppColors.fieldBorder,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: AppButton(
                label: isLastPage ? "Let's Start" : 'Next',
                onPressed: onButtonPressed,
              ),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}
