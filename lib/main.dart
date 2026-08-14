import 'package:flutter/material.dart';

void main() {
  runApp(const OurJourneyApp());
}

// ============================================================
// APP
// ============================================================

class OurJourneyApp extends StatelessWidget {
  const OurJourneyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Our Journey',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF8FAFF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4F46E5),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

// ============================================================
// COLORS
// ============================================================

const Color primaryColor = Color(0xFF4F46E5);
const Color secondaryColor = Color(0xFF7C3AED);
const Color textColor = Color(0xFF111827);
const Color mutedColor = Color(0xFF64748B);
const Color lightPurple = Color(0xFFEEF2FF);
const Color borderColor = Color(0xFFE2E8F0);
const Color successColor = Color(0xFF16A34A);
const Color warningColor = Color(0xFFF59E0B);
const Color dangerColor = Color(0xFFDC2626);

// ============================================================
// WELCOME
// ============================================================

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const Spacer(),

              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      primaryColor,
                      secondaryColor,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Icon(
                  Icons.travel_explore_rounded,
                  color: Colors.white,
                  size: 52,
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Our Journey',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Travel together.\nArrive together.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 23,
                  height: 1.3,
                  fontWeight: FontWeight.w700,
                  color: primaryColor,
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                'No need to travel alone or be bored.\n'
                'Make the travel memorable.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: mutedColor,
                ),
              ),

              const Spacer(),

              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.verified_user_outlined,
                    size: 18,
                    color: successColor,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Trusted travel community',
                    style: TextStyle(
                      color: mutedColor,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              PrimaryButton(
                text: 'Get Started',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const CountryLanguageScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 8),

              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HomeScreen(),
                    ),
                  );
                },
                child: const Text(
                  'I already have an account',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// ONBOARDING 1 — COUNTRY + LANGUAGE
// ============================================================

class CountryLanguageScreen extends StatefulWidget {
  const CountryLanguageScreen({super.key});

  @override
  State<CountryLanguageScreen> createState() =>
      _CountryLanguageScreenState();
}

class _CountryLanguageScreenState
    extends State<CountryLanguageScreen> {
  String country = 'India';
  String language = 'English';

  @override
  Widget build(BuildContext context) {
    return JourneyScaffold(
      step: '1 of 7',
      title: 'Where are you from?',
      subtitle:
          'This helps us personalize your travel experience.',
      child: Column(
        children: [
          DropdownField(
            label: 'Country',
            value: country,
            items: const [
              'India',
              'United States',
              'United Kingdom',
              'Canada',
              'Australia',
              'Germany',
              'France',
              'Japan',
              'Singapore',
              'Other',
            ],
            onChanged: (value) {
              setState(() {
                country = value!;
              });
            },
          ),

          const SizedBox(height: 22),

          DropdownField(
            label: 'Language',
            value: language,
            items: const [
              'English',
              'Hindi',
              'Bengali',
              'Tamil',
              'Telugu',
              'Marathi',
              'Spanish',
              'French',
              'German',
              'Other',
            ],
            onChanged: (value) {
              setState(() {
                language = value!;
              });
            },
          ),

          const Spacer(),

          PrimaryButton(
            text: 'Continue',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const TravelNeedScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ============================================================
// ONBOARDING 2 — NEED
// ============================================================

class TravelNeedScreen extends StatefulWidget {
  const TravelNeedScreen({super.key});

  @override
  State<TravelNeedScreen> createState() =>
      _TravelNeedScreenState();
}

class _TravelNeedScreenState
    extends State<TravelNeedScreen> {
  int selected = -1;

  final options = const [
    TravelOption(
      Icons.people_alt_outlined,
      'Find a companion',
      'Travel with someone going your way.',
    ),
    TravelOption(
      Icons.directions_transit_outlined,
      'Share transportation',
      'Coordinate transport and costs.',
    ),
    TravelOption(
      Icons.route_outlined,
      'Meet travellers',
      'Connect with travellers along your route.',
    ),
    TravelOption(
      Icons.auto_awesome_outlined,
      'Plan my journey',
      'Get help organizing your travel.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return JourneyScaffold(
      step: '2 of 7',
      title: 'What do you need?',
      subtitle:
          'Choose what you want to do with Our Journey.',
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: options.length,
              itemBuilder: (context, index) {
                final option = options[index];

                return OptionCard(
                  icon: option.icon,
                  title: option.title,
                  subtitle: option.subtitle,
                  selected: selected == index,
                  onTap: () {
                    setState(() {
                      selected = index;
                    });
                  },
                );
              },
            ),
          ),

          PrimaryButton(
            text: 'Continue',
            onPressed: selected == -1
                ? null
                : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const DestinationScreen(),
                      ),
                    );
                  },
          ),
        ],
      ),
    );
  }
}

// ============================================================
// ONBOARDING 3 — DESTINATION
// ============================================================

class DestinationScreen extends StatefulWidget {
  const DestinationScreen({super.key});

  @override
  State<DestinationScreen> createState() =>
      _DestinationScreenState();
}

class _DestinationScreenState
    extends State<DestinationScreen> {
  final fromController = TextEditingController();
  final toController = TextEditingController();

  @override
  void dispose() {
    fromController.dispose();
    toController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ready =
        fromController.text.trim().isNotEmpty &&
        toController.text.trim().isNotEmpty;

    return JourneyScaffold(
      step: '3 of 7',
      title: 'Where are you going?',
      subtitle:
          'Tell us your route. You can change it later.',
      child: Column(
        children: [
          TextInputField(
            label: 'Starting point',
            hint: 'e.g. Agra',
            icon: Icons.trip_origin_rounded,
            controller: fromController,
            onChanged: (_) => setState(() {}),
          ),

          const SizedBox(height: 20),

          TextInputField(
            label: 'Destination',
            hint: 'e.g. Bhagalpur',
            icon: Icons.location_on_outlined,
            controller: toController,
            onChanged: (_) => setState(() {}),
          ),

          const SizedBox(height: 20),

          if (ready)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: lightPurple,
                borderRadius:
                    BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.route_rounded,
                    color: primaryColor,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${fromController.text} → ${toController.text}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF3730A3),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          const Spacer(),

          PrimaryButton(
            text: 'Continue',
            onPressed: ready
                ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const DateTimeScreen(),
                      ),
                    );
                  }
                : null,
          ),
        ],
      ),
    );
  }
}

// ============================================================
// ONBOARDING 4 — DATE & TIME
// ============================================================

class DateTimeScreen extends StatefulWidget {
  const DateTimeScreen({super.key});

  @override
  State<DateTimeScreen> createState() =>
      _DateTimeScreenState();
}

class _DateTimeScreenState
    extends State<DateTimeScreen> {
  DateTime? date;
  TimeOfDay? time;
  bool flexible = false;

  Future<void> selectDate() async {
    final now = DateTime.now();

    final result = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
      initialDate: now,
    );

    if (result != null) {
      setState(() {
        date = result;
      });
    }
  }

  Future<void> selectTime() async {
    final result = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (result != null) {
      setState(() {
        time = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final ready =
        flexible ||
        (date != null && time != null);

    return JourneyScaffold(
      step: '4 of 7',
      title: 'When are you travelling?',
      subtitle:
          'Choose when your journey begins.',
      child: Column(
        children: [
          SelectionCard(
            icon: Icons.calendar_month_outlined,
            title: date == null
                ? 'Choose date'
                : '${date!.day}/${date!.month}/${date!.year}',
            onTap: selectDate,
          ),

          const SizedBox(height: 14),

          SelectionCard(
            icon: Icons.access_time_rounded,
            title: time == null
                ? 'Choose time'
                : time!.format(context),
            onTap: selectTime,
          ),

          const SizedBox(height: 16),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
                  BorderRadius.circular(18),
              border: Border.all(
                color: borderColor,
              ),
            ),
            child: SwitchListTile(
              value: flexible,
              onChanged: (value) {
                setState(() {
                  flexible = value;
                });
              },
              title: const Text(
                'My time is flexible',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'Find more compatible travellers.',
              ),
            ),
          ),

          const Spacer(),

          PrimaryButton(
            text: 'Continue',
            onPressed: ready
                ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const TransportScreen(),
                      ),
                    );
                  }
                : null,
          ),
        ],
      ),
    );
  }
}

// ============================================================
// TRANSPORT MODEL
// ============================================================

class TransportSegment {
  final String mode;

  TransportSegment(this.mode);
}

// ============================================================
// ONBOARDING 5 — TRANSPORT
// ============================================================

class TransportScreen extends StatefulWidget {
  const TransportScreen({super.key});

  @override
  State<TransportScreen> createState() =>
      _TransportScreenState();
}

class _TransportScreenState
    extends State<TransportScreen> {
  final List<TransportSegment> segments = [];

  final transportOptions = const [
    ['Train', Icons.train_outlined],
    ['Bus', Icons.directions_bus_outlined],
    ['Flight', Icons.flight_outlined],
    ['Car', Icons.directions_car_outlined],
    ['Metro', Icons.subway_outlined],
    ['Taxi', Icons.local_taxi_outlined],
    ['Walk', Icons.directions_walk_outlined],
    ['Other', Icons.more_horiz_rounded],
  ];

  void addTransport() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Choose transport',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 14),

                ...transportOptions.map((item) {
                  return ListTile(
                    leading: Icon(
                      item[1] as IconData,
                      color: primaryColor,
                    ),
                    title: Text(item[0] as String),
                    onTap: () {
                      setState(() {
                        segments.add(
                          TransportSegment(
                            item[0] as String,
                          ),
                        );
                      });

                      Navigator.pop(sheetContext);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  IconData transportIcon(String mode) {
    switch (mode) {
      case 'Train':
        return Icons.train_outlined;
      case 'Bus':
        return Icons.directions_bus_outlined;
      case 'Flight':
        return Icons.flight_outlined;
      case 'Car':
        return Icons.directions_car_outlined;
      case 'Metro':
        return Icons.subway_outlined;
      case 'Taxi':
        return Icons.local_taxi_outlined;
      case 'Walk':
        return Icons.directions_walk_outlined;
      default:
        return Icons.more_horiz_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return JourneyScaffold(
      step: '5 of 7',
      title: 'How are you travelling?',
      subtitle:
          'Add every part of your journey. You can mix transport types.',
      child: Column(
        children: [
          Expanded(
            child: segments.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize:
                          MainAxisSize.min,
                      children: [
                        Container(
                          width: 84,
                          height: 84,
                          decoration:
                              BoxDecoration(
                            color: lightPurple,
                            borderRadius:
                                BorderRadius.circular(
                              24,
                            ),
                          ),
                          child: const Icon(
                            Icons.alt_route_rounded,
                            size: 42,
                            color: primaryColor,
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Build your route',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight:
                                FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'For example:\nTrain → Car → Train',
                          textAlign:
                              TextAlign.center,
                          style: TextStyle(
                            color: mutedColor,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: segments.length,
                    itemBuilder:
                        (context, index) {
                      final segment =
                          segments[index];

                      return Container(
                        margin:
                            const EdgeInsets.only(
                          bottom: 12,
                        ),
                        padding:
                            const EdgeInsets.all(16),
                        decoration:
                            BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(
                            18,
                          ),
                          border: Border.all(
                            color: borderColor,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration:
                                  BoxDecoration(
                                color: lightPurple,
                                borderRadius:
                                    BorderRadius.circular(
                                  14,
                                ),
                              ),
                              child: Icon(
                                transportIcon(
                                  segment.mode,
                                ),
                                color:
                                    primaryColor,
                              ),
                            ),

                            const SizedBox(
                              width: 14,
                            ),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,
                                children: [
                                  Text(
                                    'Segment ${index + 1}',
                                    style:
                                        const TextStyle(
                                      fontSize: 12,
                                      color:
                                          mutedColor,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Text(
                                    segment.mode,
                                    style:
                                        const TextStyle(
                                      fontSize: 17,
                                      fontWeight:
                                          FontWeight
                                              .w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                setState(() {
                                  segments
                                      .removeAt(
                                    index,
                                  );
                                });
                              },
                              icon: const Icon(
                                Icons.close_rounded,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),

          OutlinedButton.icon(
            onPressed: addTransport,
            icon: const Icon(Icons.add_rounded),
            label: const Text(
              'Add another transport',
            ),
            style: OutlinedButton.styleFrom(
              minimumSize:
                  const Size(double.infinity, 52),
              foregroundColor: primaryColor,
              side: const BorderSide(
                color: primaryColor,
              ),
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(16),
              ),
            ),
          ),

          const SizedBox(height: 12),

          PrimaryButton(
            text: 'Continue',
            onPressed: segments.isEmpty
                ? null
                : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const BasicProfileScreen(),
                      ),
                    );
                  },
          ),
        ],
      ),
    );
  }
}

// ============================================================
// ONBOARDING 6 — PROFILE
// ============================================================

class BasicProfileScreen extends StatefulWidget {
  const BasicProfileScreen({super.key});

  @override
  State<BasicProfileScreen> createState() =>
      _BasicProfileScreenState();
}

class _BasicProfileScreenState
    extends State<BasicProfileScreen> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final bioController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ready =
        nameController.text.trim().isNotEmpty &&
        ageController.text.trim().isNotEmpty;

    return JourneyScaffold(
      step: '6 of 7',
      title: 'Create your profile',
      subtitle:
          'A simple profile helps travellers know who they are travelling with.',
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: lightPurple,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFDDE3FF),
                    width: 2,
                  ),
                ),
                child: const Icon(
                  Icons.person_outline_rounded,
                  size: 42,
                  color: primaryColor,
                ),
              ),
            ),

            const SizedBox(height: 10),

            const Center(
              child: Text(
                'Profile photo can be added later',
                style: TextStyle(
                  fontSize: 13,
                  color: mutedColor,
                ),
              ),
            ),

            const SizedBox(height: 26),

            TextInputField(
              label: 'First name',
              hint: 'e.g. Rahul',
              icon: Icons.person_outline_rounded,
              controller: nameController,
              onChanged: (_) => setState(() {}),
            ),

            const SizedBox(height: 18),

            TextInputField(
              label: 'Age',
              hint: 'e.g. 20',
              icon: Icons.cake_outlined,
              controller: ageController,
              keyboardType:
                  TextInputType.number,
              onChanged: (_) => setState(() {}),
            ),

            const SizedBox(height: 18),

            TextInputField(
              label: 'Travel bio',
              hint:
                  'Tell travellers something about you...',
              icon: Icons.edit_note_rounded,
              controller: bioController,
              maxLines: 3,
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius:
                    BorderRadius.circular(16),
              ),
              child: const Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lock_outline_rounded,
                    color: successColor,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Your private information stays private. '
                      'Only information you choose to share appears on your profile.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.45,
                        color: Color(0xFF166534),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            PrimaryButton(
              text: 'Continue to Verification',
              onPressed: ready
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const VerificationScreen(),
                        ),
                      );
                    }
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// ONBOARDING 7 — VERIFICATION
// ============================================================

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return JourneyScaffold(
      step: '7 of 7',
      title: 'Verify your account',
      subtitle:
          'Verification helps make Our Journey safer and more trustworthy.',
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          VerificationRow(
            icon: Icons.email_outlined,
            title: 'Email verification',
            subtitle: 'Verify your email address',
          ),

          VerificationRow(
            icon: Icons.phone_outlined,
            title: 'Phone verification',
            subtitle: 'Verify your phone number',
          ),

          VerificationRow(
            icon: Icons.badge_outlined,
            title: 'Identity verification',
            subtitle: 'Verify your identity',
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: lightPurple,
              borderRadius:
                  BorderRadius.circular(18),
            ),
            child: const Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.shield_outlined,
                  color: primaryColor,
                  size: 28,
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'Your verification information is private. '
                    'Other travellers see your verification status, '
                    'not your government ID.',
                    style: TextStyle(
                      height: 1.5,
                      color: Color(0xFF3730A3),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          PrimaryButton(
            text: 'Complete Setup',
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const HomeScreen(),
                ),
                (route) => false,
              );
            },
          ),

          const SizedBox(height: 10),

          Center(
            child: TextButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const HomeScreen(),
                  ),
                  (route) => false,
                );
              },
              child: const Text(
                'Skip verification for now',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// HOME
// ============================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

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
      body: pages[currentIndex],
      bottomNavigationBar:
          NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon:
                Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon:
                Icon(Icons.explore_rounded),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon:
                Icon(Icons.chat_bubble_rounded),
            label: 'Messages',
          ),
          NavigationDestination(
            icon: Icon(Icons.shield_outlined),
            selectedIcon:
                Icon(Icons.shield_rounded),
            label: 'Safety',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon:
                Icon(Icons.person_rounded),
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
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good morning 👋',
                        style: TextStyle(
                          fontSize: 14,
                          color: mutedColor,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Our Journey',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight:
                              FontWeight.w800,
                          color: textColor,
                        ),
                      ),
                    ],
                  ),
                ),
                CircleAvatar(
                  backgroundColor: lightPurple,
                  child: const Icon(
                    Icons.person_outline,
                    color: primaryColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              'Where are you going?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 14),

            PrimaryActionCard(
              icon: Icons.people_alt_outlined,
              title: 'Find a Companion',
              subtitle:
                  'Discover verified travellers on your route.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const CompanionScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 12),

            PrimaryActionCard(
              icon: Icons.route_outlined,
              title: 'My Journey',
              subtitle:
                  'Create and manage your upcoming journey.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const JourneyDetailsScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 12),

            PrimaryActionCard(
              icon: Icons.auto_awesome_outlined,
              title: 'Ask AI',
              subtitle:
                  'Get help planning your travel.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const AiScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 26),

            const Text(
              'Your next journey',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 14),

            JourneyCard(
              from: 'Agra',
              to: 'Bhagalpur',
              date: 'Tomorrow',
              transport: 'Train → Car',
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius:
                    BorderRadius.circular(18),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.verified_user_outlined,
                    color: successColor,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Your safety tools are ready for your journey.',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF166534),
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

// ============================================================
// COMPANION SCREEN
// ============================================================

class CompanionScreen extends StatelessWidget {
  const CompanionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Find a Companion',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Travellers going your way',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Based on your route and travel preferences.',
            style: TextStyle(
              color: mutedColor,
            ),
          ),

          const SizedBox(height: 20),

          CompanionCard(
            name: 'Aarav',
            age: '21',
            languages: 'English • Hindi',
            journeys: '8 journeys',
            rating: '4.9',
          ),

          CompanionCard(
            name: 'Priya',
            age: '22',
            languages: 'English • Hindi',
            journeys: '12 journeys',
            rating: '4.8',
          ),

          CompanionCard(
            name: 'Aditya',
            age: '20',
            languages: 'English • Hindi',
            journeys: '5 journeys',
            rating: '4.7',
          ),
        ],
      ),
    );
  }
}

// ============================================================
// JOURNEY DETAILS
// ============================================================

class JourneyDetailsScreen
    extends StatelessWidget {
  const JourneyDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Journey',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          JourneyCard(
            from: 'Agra',
            to: 'Bhagalpur',
            date: 'Tomorrow',
            transport: 'Train → Car',
          ),

          const SizedBox(height: 20),

          InfoCard(
            title: 'People',
            icon: Icons.people_outline,
            child: const Text(
              '3 travellers',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          InfoCard(
            title: 'Estimated shared cost',
            icon: Icons.currency_rupee,
            child: const Text(
              '₹400 estimated share',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          InfoCard(
            title: 'Meeting point',
            icon: Icons.location_on_outlined,
            child: const Text(
              'To be decided with travellers',
              style: TextStyle(
                color: mutedColor,
              ),
            ),
          ),

          InfoCard(
            title: 'Journey status',
            icon: Icons.check_circle_outline,
            child: const StatusChip(
              text: 'On track',
              type: StatusType.success,
            ),
          ),

          const SizedBox(height: 16),

          PrimaryButton(
            text: 'Open Live Journey',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const LiveJourneyScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ============================================================
// LIVE JOURNEY
// ============================================================

class LiveJourneyScreen
    extends StatelessWidget {
  const LiveJourneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Live Journey',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFE0E7FF),
                    Color(0xFFF5F3FF),
                  ],
                ),
                borderRadius:
                    BorderRadius.circular(24),
              ),
              child: Stack(
                children: [
                  const Center(
                    child: Icon(
                      Icons.map_outlined,
                      size: 100,
                      color: Color(0xFF818CF8),
                    ),
                  ),

                  Positioned(
                    top: 24,
                    left: 24,
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(20),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.circle,
                            size: 10,
                            color: successColor,
                          ),
                          SizedBox(width: 7),
                          Text(
                            'On track',
                            style: TextStyle(
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(28),
              ),
            ),
            child: Column(
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.route_outlined,
                      color: primaryColor,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Agra → Bhagalpur',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                const Text(
                  'Location sharing is currently enabled.',
                  style: TextStyle(
                    color: mutedColor,
                  ),
                ),

                const SizedBox(height: 16),

                PrimaryButton(
                  text: 'Safety Check',
                  onPressed: () {
                    showSafetyDialog(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// AI
// ============================================================

class AiScreen extends StatefulWidget {
  const AiScreen({super.key});

  @override
  State<AiScreen> createState() =>
      _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  final controller = TextEditingController();

  final messages = <String>[
    'Hi! I am your Our Journey assistant. How can I help with your trip?',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(
              Icons.auto_awesome,
              color: primaryColor,
            ),
            SizedBox(width: 8),
            Text(
              'Our Journey AI',
              style: TextStyle(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return Container(
                  margin:
                      const EdgeInsets.only(
                    bottom: 12,
                  ),
                  padding:
                      const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: index == 0
                        ? lightPurple
                        : Colors.white,
                    borderRadius:
                        BorderRadius.circular(18),
                  ),
                  child: Text(
                    messages[index],
                    style: const TextStyle(
                      height: 1.5,
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration:
                        const InputDecoration(
                      hintText:
                          'Ask about your journey...',
                      border: InputBorder.none,
                    ),
                  ),
                ),

                IconButton(
                  onPressed: () {
                    if (controller.text
                        .trim()
                        .isEmpty) {
                      return;
                    }

                    setState(() {
                      messages.add(
                        controller.text.trim(),
                      );

                      messages.add(
                        'I can help you organize that journey. '
                        'In the next version I will connect to the real travel assistant.',
                      );

                      controller.clear();
                    });
                  },
                  icon: const Icon(
                    Icons.send_rounded,
                    color: primaryColor,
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

// ============================================================
// DISCOVER
// ============================================================

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Discover',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Explore journeys and travellers.',
            style: TextStyle(
              color: mutedColor,
            ),
          ),

          const SizedBox(height: 24),

          InfoCard(
            title: 'Popular route',
            icon: Icons.route_outlined,
            child: const Text(
              'Delhi → Lucknow',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          InfoCard(
            title: 'Travellers nearby',
            icon: Icons.people_outline,
            child: const Text(
              '24 verified travellers',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// MESSAGES
// ============================================================

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Messages',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 20),

          MessageCard(
            name: 'Aarav',
            message:
                'Are we meeting at the station?',
          ),

          MessageCard(
            name: 'Priya',
            message:
                'I will reach around 10 minutes early.',
          ),

          MessageCard(
            name: 'Our Journey AI',
            message:
                'Your pre-trip meeting is tomorrow.',
          ),
        ],
      ),
    );
  }
}

// ============================================================
// SAFETY
// ============================================================

class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Safety',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Calm, simple tools for your journey.',
            style: TextStyle(
              color: mutedColor,
            ),
          ),

          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              borderRadius:
                  BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.shield_rounded,
                  color: successColor,
                  size: 34,
                ),
                SizedBox(height: 12),
                Text(
                  'Journey Guardian',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                        FontWeight.w700,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Your safety tools are ready.',
                  style: TextStyle(
                    color: Color(0xFF166534),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          InfoCard(
            title: 'Trusted contact',
            icon: Icons.contact_phone_outlined,
            child: const Text(
              'Not configured',
              style: TextStyle(
                color: mutedColor,
              ),
            ),
          ),

          InfoCard(
            title: 'Location sharing',
            icon: Icons.location_on_outlined,
            child: const StatusChip(
              text: 'Available',
              type: StatusType.success,
            ),
          ),

          const SizedBox(height: 16),

          PrimaryButton(
            text: 'Test Safety Check',
            onPressed: () {
              showSafetyDialog(context);
            },
          ),
        ],
      ),
    );
  }
}

// ============================================================
// PROFILE
// ============================================================

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 46,
              backgroundColor: lightPurple,
              child: Icon(
                Icons.person_outline_rounded,
                size: 46,
                color: primaryColor,
              ),
            ),
          ),

          const SizedBox(height: 14),

          const Center(
            child: Text(
              'Rahul',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),

          const SizedBox(height: 6),

          const Center(
            child: Text(
              'Our Journey traveller',
              style: TextStyle(
                color: mutedColor,
              ),
            ),
          ),

          const SizedBox(height: 28),

          InfoCard(
            title: 'Verification',
            icon: Icons.verified_outlined,
            child: const StatusChip(
              text: 'Verified',
              type: StatusType.success,
            ),
          ),

          InfoCard(
            title: 'Languages',
            icon: Icons.language_outlined,
            child: const Text(
              'English • Hindi',
            ),
          ),

          InfoCard(
            title: 'Journeys completed',
            icon: Icons.route_outlined,
            child: const Text(
              '0',
            ),
          ),

          InfoCard(
            title: 'Reliability',
            icon: Icons.star_outline_rounded,
            child: const Text(
              'New traveller',
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// REUSABLE SCAFFOLD
// ============================================================

class JourneyScaffold extends StatelessWidget {
  final String step;
  final String title;
  final String subtitle;
  final Widget child;

  const JourneyScaffold({
    super.key,
    required this.step,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_rounded,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          step,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            24,
            14,
            24,
            24,
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: mutedColor,
                ),
              ),

              const SizedBox(height: 24),

              Expanded(
                child: child,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// PRIMARY BUTTON
// ============================================================

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          disabledBackgroundColor:
              const Color(0xFFE2E8F0),
          disabledForegroundColor:
              const Color(0xFF94A3B8),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(17),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

// ============================================================
// TEXT INPUT
// ============================================================

class TextInputField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final TextInputType keyboardType;
  final int maxLines;

  const TextInputField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    this.onChanged,
    this.keyboardType =
        TextInputType.text,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF334155),
          ),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: controller,
          onChanged: onChanged,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(
              icon,
              color: primaryColor,
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: borderColor,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: borderColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: primaryColor,
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================
// DROPDOWN
// ============================================================

class DropdownField extends StatelessWidget {
  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const DropdownField({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 8),

        Container(
          width: double.infinity,
          padding:
              const EdgeInsets.symmetric(
            horizontal: 14,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(16),
            border: Border.all(
              color: borderColor,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              items: items.map((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================
// OPTION CARD
// ============================================================

class OptionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  const OptionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin:
            const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: selected
              ? lightPurple
              : Colors.white,
          borderRadius:
              BorderRadius.circular(18),
          border: Border.all(
            color: selected
                ? primaryColor
                : borderColor,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 28,
              color: selected
                  ? primaryColor
                  : const Color(0xFF475569),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: mutedColor,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              selected
                  ? Icons.check_circle
                  : Icons
                      .radio_button_unchecked,
              color: selected
                  ? primaryColor
                  : const Color(0xFFCBD5E1),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// SELECTION CARD
// ============================================================

class SelectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const SelectionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(18),
          border: Border.all(
            color: borderColor,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: primaryColor,
              size: 27,
            ),
            const SizedBox(width: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight:
                    FontWeight.w600,
              ),
            ),
            const Spacer(),
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFF94A3B8),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// PRIMARY ACTION CARD
// ============================================================

class PrimaryActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const PrimaryActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(20),
          border: Border.all(
            color: borderColor,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: lightPurple,
                borderRadius:
                    BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: primaryColor,
                size: 27,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight:
                          FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: mutedColor,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFF94A3B8),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// JOURNEY CARD
// ============================================================

class JourneyCard extends StatelessWidget {
  final String from;
  final String to;
  final String date;
  final String transport;

  const JourneyCard({
    super.key,
    required this.from,
    required this.to,
    required this.date,
    required this.transport,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFEEF2FF),
            Color(0xFFF5F3FF),
          ],
        ),
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.route_rounded,
                color: primaryColor,
              ),
              const SizedBox(width: 10),
              Text(
                date,
                style: const TextStyle(
                  color: mutedColor,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: Text(
                  from,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight:
                        FontWeight.w700,
                  ),
                ),
              ),

              const Icon(
                Icons.arrow_forward_rounded,
                color: primaryColor,
              ),

              Expanded(
                child: Text(
                  to,
                  textAlign:
                      TextAlign.end,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight:
                        FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            transport,
            style: const TextStyle(
              color: primaryColor,
              fontWeight:
                  FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// COMPANION CARD
// ============================================================

class CompanionCard extends StatelessWidget {
  final String name;
  final String age;
  final String languages;
  final String journeys;
  final String rating;

  const CompanionCard({
    super.key,
    required this.name,
    required this.age,
    required this.languages,
    required this.journeys,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(20),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 28,
                backgroundColor: lightPurple,
                child: Icon(
                  Icons.person_outline,
                  color: primaryColor,
                  size: 30,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$name, $age',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight:
                            FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      languages,
                      style: const TextStyle(
                        color: mutedColor,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.verified,
                color: successColor,
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              const Icon(
                Icons.route_outlined,
                size: 17,
                color: mutedColor,
              ),
              const SizedBox(width: 6),
              Text(journeys),

              const Spacer(),

              const Icon(
                Icons.star_rounded,
                size: 18,
                color: warningColor,
              ),
              const SizedBox(width: 4),
              Text(rating),
            ],
          ),

          const SizedBox(height: 14),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: lightPurple,
              borderRadius:
                  BorderRadius.circular(12),
            ),
            child: const Text(
              'Why we matched: Similar route, timing and travel preferences.',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF3730A3),
              ),
            ),
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text(
                    'View Profile',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        primaryColor,
                    foregroundColor:
                        Colors.white,
                  ),
                  child: const Text(
                    'Connect',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================
// INFO CARD
// ============================================================

class InfoCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const InfoCard({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin:
          const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: primaryColor,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    color: mutedColor,
                  ),
                ),
                const SizedBox(height: 5),
                child,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// STATUS CHIP
// ============================================================

enum StatusType {
  success,
  warning,
  danger,
}

class StatusChip extends StatelessWidget {
  final String text;
  final StatusType type;

  const StatusChip({
    super.key,
    required this.text,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    Color background;
    Color foreground;

    switch (type) {
      case StatusType.success:
        background = const Color(0xFFDCFCE7);
        foreground = const Color(0xFF166534);
        break;

      case StatusType.warning:
        background = const Color(0xFFFEF3C7);
        foreground = const Color(0xFF92400E);
        break;

      case StatusType.danger:
        background = const Color(0xFFFEE2E2);
        foreground = const Color(0xFF991B1B);
        break;
    }

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: foreground,
          fontWeight:
              FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}

// ============================================================
// VERIFICATION ROW
// ============================================================

class VerificationRow
    extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const VerificationRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: lightPurple,
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: primaryColor,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: mutedColor,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.chevron_right_rounded,
            color: Color(0xFF94A3B8),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// MESSAGE CARD
// ============================================================

class MessageCard
    extends StatelessWidget {
  final String name;
  final String message;

  const MessageCard({
    super.key,
    required this.name,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: lightPurple,
            child: Icon(
              Icons.person_outline,
              color: primaryColor,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight:
                        FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: mutedColor,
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

// ============================================================
// TRAVEL OPTION MODEL
// ============================================================

class TravelOption {
  final IconData icon;
  final String title;
  final String subtitle;

  const TravelOption(
    this.icon,
    this.title,
    this.subtitle,
  );
}

// ============================================================
// SAFETY DIALOG
// ============================================================

void showSafetyDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Row(
          children: [
            Icon(
              Icons.shield_outlined,
              color: primaryColor,
            ),
            SizedBox(width: 10),
            Text('Safety check'),
          ],
        ),
        content: const Text(
          'We noticed something different from your planned route. '
          'Is everything okay?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "I'm okay",
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              'My plan changed',
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "I'm delayed",
            ),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(
              backgroundColor: dangerColor,
            ),
            child: const Text(
              'I need help',
            ),
          ),
        ],
      );
    },
  );
}