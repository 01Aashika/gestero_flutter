import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// 🌸 BACKGROUND COLOR
          Container(color: const Color(0xFFFDECF5)),

          /// TOP LEFT DECOR CIRCLE
          Positioned(
            top: -80,
            left: -80,
            child: Container(
              width: 230,
              height: 230,
              decoration: BoxDecoration(
                color: const Color(0xFFE38CB7),
                borderRadius: BorderRadius.circular(200),
              ),
            ),
          ),

          /// BOTTOM RIGHT DECOR CIRCLE
          Positioned(
            bottom: -60,
            right: -60,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: const Color(0xFFE38CB7),
                borderRadius: BorderRadius.circular(200),
              ),
            ),
          ),

          /// CONTENT
          Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                  children: [

                    const SizedBox(height: 90),

                    /// WELCOME TEXT
                    Text(
                      "Welcome to",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Colors.pink.shade900,
                      ),
                    ),

                    /// 🟣 GESTROX (Styled)
                    Text(
                      "GESTORA",
                      style: TextStyle(
                        fontSize: 52,
                        fontWeight: FontWeight.w900,
                        color:Colors.pink.shade800,
                        letterSpacing: 3,
                        shadows: [
                          Shadow(
                            offset: const Offset(5, 5),
                            color: Colors.pink.shade700.withOpacity(0.6),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// SUBTITLE
                    Text(
                      "Let’s make communication easier,\none gesture at a time ✨",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        height: 1.4,
                        color: Colors.pink.shade800,
                      ),
                    ),

                    const SizedBox(height: 60),

                    /// SIGN UP BUTTON
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.pink.shade400,
                            Colors.purple.shade300,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(0),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, "/signup");
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(0),
                          ),
                        ),
                        child: const Text(
                          "SIGN UP",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// LOGIN TEXT
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Already have an account?",
                          style: TextStyle(fontSize: 16),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, "/login");
                          },
                          child: Text(
                            "Log In",
                            style: TextStyle(
                              color: Colors.pink.shade800,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    ),

                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
