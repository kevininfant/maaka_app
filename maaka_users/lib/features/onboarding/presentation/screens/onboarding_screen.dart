import 'package:flutter/material.dart';
import '../widgets/onboarding_page.dart';
import '../../../auth/presentation/screens/mobile_entry_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              children: [
                // Screen 1: Order Easily
                OnboardingPage(
                  title: "Order Easily, Anytime",
                  description: "Place your order from nearby stores with just a few taps. Simple, safe, and convenient.",
                  visualContent: Image.network(
                    "https://lh3.googleusercontent.com/aida-public/AB6AXuDXn55uNFnnaJpn2qwgwFDi046Pcivd3r0GxhSSgQJO0gYp6Z71lZvEy0wIMCJnz8oKyM4-QZMlww01dLvAzJGNNt_Ea7-2GG6Bp1yqCmGQ_MY-uRrA4Q8urKet9YGZoZhh30DaR-psZiBr6srMCKS1TcU5EHuUt8OrqqXyCfTFXrTH0Bpq4QrFGDEUVAZPB3meARhqxcLlkuRi1L5nRcNshxUYapLDQ6gYuzayiwfzw2dOz7KJfrAWqpJwjT4qCBW2JacnZ1aOsnL9",
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.shopping_cart, size: 100),
                  ),
                ),
                // Screen 2: Earn Money
                OnboardingPage(
                  title: "Earn Pocket Money by\nHelping Others",
                  description: "Accept delivery requests from nearby elders, deliver with kindness, and grow your savings every day.",
                  visualContent: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Glow
                      Container(
                        width: 256,
                        height: 256,
                        decoration: BoxDecoration(
                          color: Colors.teal.shade50,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.teal.withOpacity(0.1),
                              blurRadius: 60,
                              spreadRadius: 20,
                            ),
                          ],
                        ),
                      ),
                      // Illustration Container
                      SizedBox(
                        width: 256,
                        height: 256,
                        child: Stack(
                          children: [
                            // Gray Body (Bottom Center)
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Align( // Align to center horizontally
                                alignment: Alignment.bottomCenter,
                                child: Container(
                                  width: 128, // w-32
                                  height: 160, // h-40
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF1F2937), // gray-800
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(24), // rounded-t-3xl
                                      topRight: Radius.circular(24),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Beige Face/Shape (Centered)
                            Positioned(
                              bottom: 128, // bottom-32 (32 * 4 = 128)
                              left: 0,
                              right: 0,
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: Container(
                                  width: 64, // w-16
                                  height: 80, // h-20
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFCD3BC), // [#fcd3bc]
                                    borderRadius: BorderRadius.circular(12), // rounded-xl
                                  ),
                                ),
                              ),
                            ),
                            // Black Hair/Cap
                             Positioned(
                              bottom: 196, // bottom-48 (48 * 4 = 192) - adjusted slightly visually
                              left: 0,
                              right: 0,
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: Container(
                                  width: 80, // w-20
                                  height: 32, // h-8
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF111827), // gray-900
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(12), // rounded-t-xl
                                      topRight: Radius.circular(12),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Bag/Grid Item (Right Side)
                            Positioned(
                              bottom: 40, // bottom-10
                              right: 32, // right-8
                              child: Container(
                                width: 96, // w-24
                                height: 80, // h-20
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0F766E), // teal-700
                                  borderRadius: BorderRadius.circular(16), // rounded-2xl
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 10,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                alignment: Alignment.center,
                                child: Transform.rotate(
                                  angle: 1.5708, // 90 degrees
                                  child: Container(
                                    width: 8, // w-2
                                    height: 32, // h-8
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF134E4A).withOpacity(0.2), // teal-900/20
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Coin 1 (Top Left)
                            Positioned(
                              top: 40, // top-10
                              left: 40, // left-10
                              child: Container(
                                width: 48, // w-12
                                height: 48,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFACC15), // yellow-400
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFFEAB308), // yellow-500
                                    width: 4,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 6,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  "\$",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFA16207), // yellow-700
                                  ),
                                ),
                              ),
                            ),
                            // Coin 2 (Top Right)
                            Positioned(
                              top: 80, // top-20
                              right: 16, // right-4
                              child: Container(
                                width: 40, // w-10
                                height: 40,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFACC15), // yellow-400
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFFEAB308), // yellow-500
                                    width: 4,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 6,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  "\$",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFA16207), // yellow-700
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Screen 3: Helped by youth
                OnboardingPage(
                  title: "Helped by Youth Around You",
                  description: "Local students earn pocket money by helping with deliveries. You support their savings journey.",
                  visualContent: Container(
                     width: 300,
                     height: 300,
                     decoration: BoxDecoration(
                       color: Colors.green.shade50,
                       shape: BoxShape.circle,
                     ),
                     child: const Icon(Icons.volunteer_activism, size: 120, color: Colors.blueGrey),
                  ),
                ),
              ],
            ),
          ),
          
          // Fixed Bottom Footer
          Padding(
            padding: const EdgeInsets.fromLTRB(32, 0, 32, 48),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Indicators
                Row(
                  children: List.generate(3, (index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(right: 6),
                      height: 6,
                      width: index == _currentIndex ? 24 : 6,
                      decoration: BoxDecoration(
                        color: index == _currentIndex
                            ? const Color(0xFF13EC6D) // Primary Green
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                ),
                
                // Next Button
                ElevatedButton(
                  onPressed: () {
                     if (_currentIndex == 2) {
                       Navigator.pushReplacement(
                         context,
                         MaterialPageRoute(builder: (context) => const MobileEntryScreen()),
                       );
                     } else {
                       _controller.nextPage(
                         duration: const Duration(milliseconds: 300), 
                         curve: Curves.easeInOut
                       );
                     }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF13EC6D), // Primary Green
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                  ),
                  child: Text(
                    _currentIndex == 2 ? 'Get Started' : 'Next',
                    style: const TextStyle(
                      fontFamily: 'WorkSans',
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
