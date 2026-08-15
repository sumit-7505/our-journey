import 'package:flutter/material.dart';

void main() {
  runApp(const OurJourneyApp());
}

class OurJourneyApp extends StatelessWidget {
  const OurJourneyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Our Journey',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4F46E5),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

// ============================================================
// HOME
// ============================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final pages = const [
    HomeDashboard(),
    DiscoverScreen(),
    MessagesScreen(),
    SafetyScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Messages',
          ),
          NavigationDestination(
            icon: Icon(Icons.shield_outlined),
            selectedIcon: Icon(Icons.shield),
            label: 'Safety',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ============================================================
// HOME DASHBOARD
// ============================================================

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Our Journey',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF25245C),
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'No need to travel alone in boredom.\nMake the travel memorable.',
              style: TextStyle(
                color: Colors.black54,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 28),

            _action(
              context,
              Icons.group_outlined,
              'Find a Companion',
              'Find compatible travellers on your route',
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CompanionScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 14),

            _action(
              context,
              Icons.route_outlined,
              'My Journey',
              'View and manage your journeys',
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MyJourneyScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 14),

            _action(
              context,
              Icons.auto_awesome_outlined,
              'Ask AI',
              'Get help planning your journey',
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AiScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            const Text(
              'Travel together.',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Arrive together.',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4F46E5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _action(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: const Color(0xFFE4E4ED),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                color: const Color(0xFFEEF0FF),
                borderRadius: BorderRadius.circular(17),
              ),
              child: Icon(
                icon,
                color: const Color(0xFF4F46E5),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 17,
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// COMPANION MATCHING
// ============================================================

class Traveller {
  final String name;
  final String country;
  final String ageRange;
  final String languages;
  final int journeys;
  final double rating;
  final int reliability;
  final int compatibility;
  final bool verified;
  final String photoLetter;
  final List<String> reasons;

  const Traveller({
    required this.name,
    required this.country,
    required this.ageRange,
    required this.languages,
    required this.journeys,
    required this.rating,
    required this.reliability,
    required this.compatibility,
    required this.verified,
    required this.photoLetter,
    required this.reasons,
  });
}

const demoTravellers = [
  Traveller(
    name: 'Arjun',
    country: 'India',
    ageRange: '21–25',
    languages: 'Hindi · English',
    journeys: 8,
    rating: 4.8,
    reliability: 96,
    compatibility: 92,
    verified: true,
    photoLetter: 'A',
    reasons: [
      'Same route',
      'Similar departure time',
      'Both prefer train travel',
    ],
  ),
  Traveller(
    name: 'Priya',
    country: 'India',
    ageRange: '21–25',
    languages: 'English · Hindi',
    journeys: 12,
    rating: 4.9,
    reliability: 98,
    compatibility: 88,
    verified: true,
    photoLetter: 'P',
    reasons: [
      'Same destination',
      'Similar travel preferences',
      'Compatible journey timing',
    ],
  ),
  Traveller(
    name: 'Daniel',
    country: 'Germany',
    ageRange: '26–30',
    languages: 'English · German',
    journeys: 15,
    rating: 4.7,
    reliability: 94,
    compatibility: 84,
    verified: true,
    photoLetter: 'D',
    reasons: [
      'Overlapping route',
      'English language match',
      'Similar travel style',
    ],
  ),
];

class CompanionScreen extends StatelessWidget {
  const CompanionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compatible Travellers'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFEEF0FF),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.route,
                  color: Color(0xFF4F46E5),
                  size: 30,
                ),
                SizedBox(height: 10),
                Text(
                  'Your route',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Agra → Bhagalpur',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Tomorrow · Flexible transport',
                  style: TextStyle(
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Travellers going your way',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            'Matches are based on journey compatibility, not popularity.',
            style: TextStyle(
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 18),

          ...demoTravellers.map(
            (traveller) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: TravellerCard(traveller: traveller),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// TRAVELLER CARD
// ============================================================

class TravellerCard extends StatelessWidget {
  final Traveller traveller;

  const TravellerCard({
    super.key,
    required this.traveller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFE3E3EC),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 29,
                backgroundColor: const Color(0xFFEEF0FF),
                child: Text(
                  traveller.photoLetter,
                  style: const TextStyle(
                    color: Color(0xFF4F46E5),
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 13),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          traveller.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (traveller.verified) ...[
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.verified,
                            size: 18,
                            color: Color(0xFF4F46E5),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${traveller.country} · ${traveller.ageRange}',
                      style: const TextStyle(
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 17),

          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: [
              _chip(
                Icons.language,
                traveller.languages,
              ),
              _chip(
                Icons.luggage_outlined,
                '${traveller.journeys} journeys',
              ),
              _chip(
                Icons.star_outline,
                traveller.rating.toString(),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              const Text(
                'Reliability',
                style: TextStyle(
                  color: Colors.black54,
                ),
              ),
              const Spacer(),
              Text(
                '${traveller.reliability}%',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: traveller.reliability / 100,
              minHeight: 7,
              backgroundColor: const Color(0xFFECECF2),
              color: Colors.green,
            ),
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7FB),
              borderRadius: BorderRadius.circular(17),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.auto_awesome,
                  size: 20,
                  color: Color(0xFF4F46E5),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Trip compatibility: ${traveller.compatibility}%',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TravellerProfileScreen(
                      traveller: traveller,
                    ),
                  ),
                );
              },
              child: const Text('View profile'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 15,
            color: Colors.black54,
          ),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// TRAVELLER PROFILE
// ============================================================

class TravellerProfileScreen extends StatelessWidget {
  final Traveller traveller;

  const TravellerProfileScreen({
    super.key,
    required this.traveller,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Traveller Profile'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: const Color(0xFFEEF0FF),
              child: Text(
                traveller.photoLetter,
                style: const TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4F46E5),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  traveller.name,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (traveller.verified) ...[
                  const SizedBox(width: 7),
                  const Icon(
                    Icons.verified,
                    color: Color(0xFF4F46E5),
                  ),
                ],
              ],
            ),

            const SizedBox(height: 5),

            Text(
              '${traveller.country} · ${traveller.ageRange}',
              style: const TextStyle(
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: _stat(
                    '${traveller.journeys}',
                    'Journeys',
                  ),
                ),
                Expanded(
                  child: _stat(
                    traveller.rating.toString(),
                    'Rating',
                  ),
                ),
                Expanded(
                  child: _stat(
                    '${traveller.reliability}%',
                    'Reliability',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            _section(
              'Verification',
              [
                _verificationRow(
                  Icons.verified_user_outlined,
                  'Identity verified',
                ),
                _verificationRow(
                  Icons.language,
                  'Languages: ${traveller.languages}',
                ),
              ],
            ),

            const SizedBox(height: 16),

            _section(
              'Why we matched',
              traveller.reasons
                  .map(
                    (reason) => _verificationRow(
                      Icons.check_circle_outline,
                      reason,
                    ),
                  )
                  .toList(),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChatScreen(
                        traveller: traveller,
                      ),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.chat_bubble_outline,
                ),
                label: Text(
                  'Start conversation with ${traveller.name}',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.black54,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _section(
    String title,
    List<Widget> children,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(21),
        border: Border.all(
          color: const Color(0xFFE4E4ED),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 13),
          ...children,
        ],
      ),
    );
  }

  Widget _verificationRow(
    IconData icon,
    String text,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(
            icon,
            size: 19,
            color: const Color(0xFF4F46E5),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// CHAT
// ============================================================

class ChatScreen extends StatefulWidget {
  final Traveller traveller;

  const ChatScreen({
    super.key,
    required this.traveller,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();

  final List<String> messages = [
    'Hi! I am also travelling on this route.',
    'Would you like to coordinate the journey?',
  ];

  void sendMessage() {
    final text = controller.text.trim();

    if (text.isEmpty) return;

    setState(() {
      messages.add(text);
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFFEEF0FF),
              child: Text(
                widget.traveller.photoLetter,
                style: const TextStyle(
                  color: Color(0xFF4F46E5),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(widget.traveller.name),
          ],
        ),
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(18),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final isMine = index == messages.length - 1 &&
                    messages[index] == controller.text;

                return Align(
                  alignment: isMine
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(13),
                    constraints: const BoxConstraints(
                      maxWidth: 300,
                    ),
                    decoration: BoxDecoration(
                      color: isMine
                          ? const Color(0xFF4F46E5)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Text(
                      messages[index],
                      style: TextStyle(
                        color: isMine
                            ? Colors.white
                            : Colors.black87,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                12,
                8,
                12,
                12,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: 'Write a message...',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: sendMessage,
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// PLACEHOLDER SCREENS
// ============================================================

class MyJourneyScreen extends StatelessWidget {
  const MyJourneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _Placeholder(
      title: 'My Journey',
      text: 'Your saved and active journeys will appear here.',
      icon: Icons.route_outlined,
    );
  }
}

class AiScreen extends StatelessWidget {
  const AiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _Placeholder(
      title: 'Ask AI',
      text: 'Your travel assistant will be connected in a later phase.',
      icon: Icons.auto_awesome_outlined,
    );
  }
}

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _Placeholder(
      title: 'Discover',
      text: 'Discover journeys going your way.',
      icon: Icons.explore_outlined,
    );
  }
}

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _Placeholder(
      title: 'Messages',
      text: 'Your travel conversations will appear here.',
      icon: Icons.chat_bubble_outline,
    );
  }
}

class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _Placeholder(
      title: 'Safety',
      text: 'Journey Guardian safety tools will be added later.',
      icon: Icons.shield_outlined,
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _Placeholder(
      title: 'Profile',
      text: 'Your traveller profile will appear here.',
      icon: Icons.person_outline,
    );
  }
}

class _Placeholder extends StatelessWidget {
  final String title;
  final String text;
  final IconData icon;

  const _Placeholder({
    required this.title,
    required this.text,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 60,
                color: const Color(0xFF4F46E5),
              ),
              const SizedBox(height: 18),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}