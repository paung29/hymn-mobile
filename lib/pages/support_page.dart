import 'package:flutter/material.dart';

class SupportersPage extends StatelessWidget {
  const SupportersPage({super.key});

  final List<String> supporters = const [
    "Joseph Sam Khun Nap",
    "Yex Rong Taung",
    "Yex Nang Bra",
    "Sam Chin",
    "Moe Sharr",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF5EF),
      appBar: AppBar(
        title: const Text("Special Thanks"),
        backgroundColor: const Color(0xFF624E5B),
        foregroundColor: Colors.white,
        elevation: 1.5,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Card(
            elevation: 5,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "People Behind the Songs",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF624E5B),
                      ),
                    ),

                    const SizedBox(height: 18),

                    ...supporters.map(
                      (name) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          name,
                          style: _nameStyle,
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    const SizedBox(height: 14),

                    const Text(
                      "Thank you to everyone who helped write, collect, check, and prepare the lyrics of these hymn songs. Your time, care, and support made this hymn collection possible.",
                      style: _letterStyle,
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      "May these songs continue to bless many hearts and help the next generation worship God.",
                      style: _letterStyle,
                    ),

                    const SizedBox(height: 24),

                    const Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "- Ai Pao Bra",
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 16,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

const TextStyle _letterStyle = TextStyle(
  fontSize: 16,
  height: 1.6,
  color: Colors.black87,
  fontFamily: 'Georgia',
);

const TextStyle _nameStyle = TextStyle(
  fontSize: 17,
  height: 1.5,
  color: Colors.black87,
  fontWeight: FontWeight.w500,
  fontFamily: 'Georgia',
);