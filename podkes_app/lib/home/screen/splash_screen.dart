import 'package:flutter/material.dart';
import 'dart:async';
import 'package:podkes_app/home/screen/home_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final PageController _pageController = PageController();
  int currentPage = 0;
  Timer? _autoNavigateTimer;

  // Onboarding content for 3 pages
  final List<OnboardingContent> onboardingPages = [
    OnboardingContent(
      image: 'assets/images/podcast_logo.png',
      title: 'Podkes',
      description: 'A podcast is an episodic series of spoken word digital audio files that a user can download to a personal device for easy listening.',
    ),
    OnboardingContent(
      image: 'assets/images/podcast_logo.png',
      title: 'Podkes',
      description: 'A podcast is an episodic series of spoken word digital audio files that a user can download to a personal device for easy listening.',
    ),
    OnboardingContent(
      image: 'assets/images/podcast_logo.png',
      title: 'Podkes',
      description: 'A podcast is an episodic series of spoken word digital audio files that a user can download to a personal device for easy listening.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
    
    // Go home after 10 seconds
    _autoNavigateTimer = Timer(Duration(seconds: 10), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      }
    });

    // Listen to page changes
    _pageController.addListener(() {
      int newPage = _pageController.page?.round() ?? 0;
      if (newPage != currentPage) {
        setState(() {
          currentPage = newPage;
        });
      }
    });
  }

  @override
  void dispose() {
    _autoNavigateTimer?.cancel();
    _controller.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _navigateToHome() {
    _autoNavigateTimer?.cancel();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()),
    );
  }

  void _nextPage() {
    if (currentPage < onboardingPages.length - 1) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _navigateToHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF2A2A3E),
      body: SafeArea(
        child: Column(
          children: [
            // Skip button at the top right
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: TextButton(
                  onPressed: _navigateToHome,
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
            
            // PageView for onboarding content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardingPages.length,
                itemBuilder: (context, index) {
                  return FadeTransition(
                    opacity: _animation,
                    child: OnboardingPage(
                      content: onboardingPages[index],
                    ),
                  );
                },
              ),
            ),
            
            // Page indicator
            Padding(
              padding: EdgeInsets.only(bottom: 30),
              child: SmoothPageIndicator(
                controller: _pageController,
                count: onboardingPages.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: Colors.purple,
                  dotColor: Colors.purple,
                  dotHeight: 10,
                  dotWidth: 10,
                  expansionFactor: 3,
                  spacing: 8,
                ),
              ),
            ),
            
            // Get Started / Next button
            Padding(
              padding: EdgeInsets.only(bottom: 50, left: 40, right: 40),
              child: ElevatedButton(
                onPressed: _nextPage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      currentPage == onboardingPages.length - 1 
                        ? 'Get Started' 
                        : 'Next',
                      style: TextStyle(
                        color: Color(0xFF2A2A3E),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, color: Color(0xFF2A2A3E)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// "Onboarding" content model
class OnboardingContent {
  final String image;
  final String title;
  final String description;

  OnboardingContent({
    required this.image,
    required this.title,
    required this.description,
  });
}

// Individual onboarding page widget
class OnboardingPage extends StatelessWidget {
  final OnboardingContent content;

  const OnboardingPage({
    super.key,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black,
                  blurRadius: 20,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Image.asset(
                content.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.podcasts,
                    size: 80,
                    color: Color(0xFF2A2A3E),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 40),
          Text(
            content.title,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 20),
          Text(
            content.description,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white70,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}