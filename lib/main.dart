import 'package:flutter/material.dart';

void main() {
  runApp(const CSTTechFest());
}

class RegistrationData {
  final String fullName;
  final String yearAndSection;
  final String email;
  final String studentNumber;
  final String academicProgram;
  final String session;
  final List<String> workshops;
  final double interestLevel;

  RegistrationData({
    required this.fullName,
    required this.yearAndSection,
    required this.email,
    required this.studentNumber,
    required this.academicProgram,
    required this.session,
    required this.workshops,
    required this.interestLevel,
  });
}

class CSTTechFest extends StatelessWidget {
  const CSTTechFest({super.key});

  @override
  Widget build(BuildContext context) {
    const Color lavenderBackground = Color(0xFFF6F2FF);
    const Color softVioletCard = Color(0xFFEDE4FF);
    const Color royalPurplePrimary = Color(0xFF6A1B9A);
    const Color vividVioletAccent = Color(0xFF8E24AA);
    const Color deepPlumText = Color(0xFF230C33);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CST Tech Fest 2027',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: lavenderBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: royalPurplePrimary,
          primary: royalPurplePrimary,
          secondary: vividVioletAccent,
          surface: lavenderBackground,
          onSurface: deepPlumText,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: lavenderBackground,
          foregroundColor: deepPlumText,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: deepPlumText,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Color(0xFFD1C4E9)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Color(0xFFD1C4E9), width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: royalPurplePrimary, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(
              color: Color.fromARGB(255, 190, 12, 44),
              width: 1.5,
            ),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: royalPurplePrimary,
            foregroundColor: Colors.white,
            elevation: 3,
            shadowColor: royalPurplePrimary.withValues(alpha: 0.35),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),
        cardTheme: CardThemeData(
          color: softVioletCard,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: const BorderSide(color: Color(0xFFD1C4E9), width: 1.2),
          ),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFF2E0854),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF2E0854),
                  Color(0xFF4A148C),
                  Color(0xFF140326),
                ],
              ),
            ),
          ),
          Image.asset('assets/images/bg.png', fit: BoxFit.cover),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF1F053A).withValues(alpha: 0.65),
                  const Color(0xFF3A0CA3).withValues(alpha: 0.78),
                  const Color(0xFF140326).withValues(alpha: 0.92),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 28.0,
                vertical: 24.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(flex: 2),

                  Center(
                    child: Hero(
                      tag: 'cst_event_emblem',
                      child: Container(
                        width: 112,
                        height: 112,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFE0AAFF),
                            width: 2.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF9D4EDD)
                                  .withValues(alpha: 0.45),
                              blurRadius: 24,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.hub_rounded,
                          size: 54,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  const Text(
                    'COLLEGE OF SCIENCE AND TECHNOLOGY',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                      color: Color(0xFFE0AAFF),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'CST TECH FEST\n2027',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 18),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.25),
                      ),
                    ),
                    child: const Text(
                      'Join fellow innovators, developers, and designers for a day of hands-on coding workshops, UI/UX showcases, and emerging tech talks tailored for CST students. Don’t miss out on the chance to network, learn, and win exciting prizes!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10.5,
                        height: 1.5,
                        color: Color(0xFFF3E5F5),
                      ),
                    ),
                  ),

                  const Spacer(flex: 3),

                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF9D4EDD),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: const Text('Join now'),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _homeBannerAsset = 'assets/images/home_banner.jpg';

  bool _showAnnouncement = true;
  bool _hasUnreadReminder = true;
  String _selectedScheduleFilter = 'All';

  final List<Map<String, String>> _eventSchedule = [
    {
      'time': '08:30 AM',
      'title': 'Opening Keynote: Future of Computing',
      'venue': 'CST Building Grounds',
      'session': 'Morning',
    },
    {
      'time': '10:30 AM',
      'title': 'Hands-On Workshop: Flutter & Mobile UI',
      'venue': 'Computer Lab A',
      'session': 'Morning',
    },
    {
      'time': '01:30 PM',
      'title': 'AI, Data Science & Cyber Defense Panel',
      'venue': 'Computer Lab B',
      'session': 'Afternoon',
    },
    {
      'time': '04:00 PM',
      'title': 'Tech Showcase & Closing Ceremony',
      'venue': 'CST Building Grounds',
      'session': 'Afternoon',
    },
  ];

  void _showEventReminderDialog() {
    setState(() {
      _hasUnreadReminder = false;
    });

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Color(0xFFEDE4FF),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_active_rounded,
                color: Color(0xFF6A1B9A),
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Event Reminders',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF230C33),
                ),
              ),
            ),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Date: January 26, 2027 (Tuesday)',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            SizedBox(height: 6),
            Text(
              'Check-in opens at 8:00 AM sharp. Please bring your Student ID and digital registration pass.',
              style: TextStyle(fontSize: 13.5, height: 1.4),
            ),
            SizedBox(height: 10),
            Text(
              'Reminder: Bring your own laptop if attending the UI/UX or Cybersecurity breakout labs.',
              style: TextStyle(fontSize: 13.5, height: 1.4),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Got It',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6A1B9A),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back to Welcome Cover',
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Hero(
              tag: 'cst_event_emblem',
              child: Icon(
                Icons.hub_rounded,
                color: Color(0xFF6A1B9A),
                size: 24,
              ),
            ),
            SizedBox(width: 8),
            Text('CST Event Hub'),
          ],
        ),
        actions: [
          // Notification Bell
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  tooltip: 'Event Reminders',
                  icon: const Icon(Icons.notifications_outlined, size: 26),
                  onPressed: _showEventReminderDialog,
                ),
                if (_hasUnreadReminder)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD500F9),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildFeaturedImageBanner(),
              const SizedBox(height: 24),

              // 1. ANNOUNCEMENT AREA
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Announcements',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF230C33),
                    ),
                  ),
                  if (!_showAnnouncement)
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _showAnnouncement = true;
                        });
                      },
                      icon: const Icon(Icons.refresh_rounded, size: 16),
                      label: const Text('Restore'),
                    ),
                ],
              ),
              const SizedBox(height: 8),

              if (_showAnnouncement)
                Dismissible(
                  key: const Key('CST Tech Fest Announcement'),
                  direction: DismissDirection.horizontal,
                  onDismissed: (_) {
                    setState(() {
                      _showAnnouncement = false;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Announcement dismissed'),
                        backgroundColor: theme.colorScheme.primary,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    );
                  },
                  background: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFB388FF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 20),
                    child: const Icon(
                      Icons.check_circle_outline,
                      color: Colors.white,
                    ),
                  ),
                  secondaryBackground: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFB388FF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.close, color: Colors.white),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF6A1B9A)
                              .withValues(alpha: 0.25),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.campaign_rounded,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Registration Now Open!',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Reserve your slot before January 20 to claim a free CST Tech Fest lanyard. (Swipe to dismiss)',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFFF3E5F5),
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFFD1C4E9)),
                  ),
                  child: const Center(
                    child: Text(
                      'No active announcements.',
                      style: TextStyle(color: Color(0xFF6A527A), fontSize: 13),
                    ),
                  ),
                ),

              const SizedBox(height: 24),

              // 2. EVENT SCHEDULE SECTION
              const Text(
                'Event Schedule',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF230C33),
                ),
              ),
              const SizedBox(height: 12),

              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'All', label: Text('All')),
                  ButtonSegment(value: 'Morning', label: Text('Morning')),
                  ButtonSegment(value: 'Afternoon', label: Text('Afternoon')),
                ],
                selected: {_selectedScheduleFilter},
                onSelectionChanged: (selection) {
                  setState(() {
                    _selectedScheduleFilter = selection.first;
                  });
                },
              ),
              const SizedBox(height: 12),

              ..._eventSchedule
                  .where(
                    (item) =>
                        _selectedScheduleFilter == 'All' ||
                        item['session'] == _selectedScheduleFilter,
                  )
                  .map((item) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFD1C4E9)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEDE4FF),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              item['time']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                                color: Color(0xFF6A1B9A),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title']!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                    color: Color(0xFF230C33),
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.location_on_outlined,
                                      size: 14,
                                      color: Color(0xFF7E57C2),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      item['venue']!,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF5E4570),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

              const SizedBox(height: 20),

              // 3. PROCEED TO REGISTRATION BUTTON
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegistrationFormScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.how_to_reg_rounded),
                label: const Text('Proceed to Registration'),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedImageBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        height: 190,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              _homeBannerAsset,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFF3A0CA3),
                  alignment: Alignment.center,
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.add_photo_alternate_outlined,
                        color: Colors.white,
                        size: 38,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Image not found',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'assets/images/home_banner.jpg',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                );
              },
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    const Color(0xFF230C33).withValues(alpha: 0.8),
                  ],
                ),
              ),
            ),
            const Positioned(
              left: 18,
              right: 18,
              bottom: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FEATURED EVENT',
                    style: TextStyle(
                      color: Color(0xFFE1BEE7),
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'CST Tech Fest 2027',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'January 26  •  Guimaras State University',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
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

class RegistrationFormScreen extends StatefulWidget {
  const RegistrationFormScreen({super.key});

  @override
  State<RegistrationFormScreen> createState() => _RegistrationFormScreenState();
}

class _RegistrationFormScreenState extends State<RegistrationFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _yearAndSectionController = TextEditingController();
  final _emailController = TextEditingController();
  final _studentNumberController = TextEditingController();

  final List<String> _programs = [
    'BS Information Technology',
    'BS Computer Science',
    'BS Information Systems',
    'BS Entertainment and Multimedia Computing',
    'BS Library and Information Science',
  ];
  String? _selectedProgram;
  String? _programError;

  String _selectedSession = 'Whole Day';

  final List<String> _availableWorkshops = [
    'Software & App Development',
    'Generative AI & APIs',
    'Figma UI/UX Prototyping',
    'Ethical Hacking 101',
    'Cloud & Firebase Basics',
    'Git & GitHub Mastery',
  ];
  final List<String> _selectedWorkshops = ['Software & App Development'];

  double _interestLevel = 4.0;

  @override
  void dispose() {
    _nameController.dispose();
    _yearAndSectionController.dispose();
    _emailController.dispose();
    _studentNumberController.dispose();
    super.dispose();
  }

  String _getInterestLabel(double value) {
    switch (value.round()) {
      case 1:
        return '1 - Just Curious';
      case 2:
        return '2 - Casual Attendee';
      case 3:
        return '3 - Active Listener';
      case 4:
        return '4 - Hands-On Coder';
      case 5:
        return '5 - Hackathon Ready!';
      default:
        return '4 - Hands-On Coder';
    }
  }

  void _submitForm() {
    setState(() {
      _programError = _selectedProgram == null
          ? 'Please select your course.'
          : null;
    });

    final isFormValid = _formKey.currentState?.validate() ?? false;

    if (isFormValid && _selectedProgram != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Registration verified! Generating your pass...'),
          backgroundColor: Theme.of(context).colorScheme.primary,
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      );

      final registrationData = RegistrationData(
        fullName: _nameController.text.trim(),
        yearAndSection: _yearAndSectionController.text.trim(),
        email: _emailController.text.trim(),
        studentNumber: _studentNumberController.text.trim(),
        academicProgram: _selectedProgram!,
        session: _selectedSession,
        workshops: _selectedWorkshops.isEmpty
            ? ['General Admission']
            : List.from(_selectedWorkshops),
        interestLevel: _interestLevel,
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SummaryScreen(data: registrationData),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF3EEFF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          tooltip: 'Back to Event Hub',
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Registration Form'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: TextButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.home_rounded, size: 18),
              label: const Text('Home'),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF6A1B9A),
                backgroundColor: const Color(0xFFE7DCFF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 1. LIVE INTERACTIVE ATTENDEE BADGE PREVIEW
                      _buildLiveBadgePreview(),
                      const SizedBox(height: 22),

                      // 2. STEP 01: CREDENTIALS CARD (Side-by-side layout)
                      _buildBentoCard(
                        stepNumber: '01',
                        title: 'Attendee Credentials',
                        subtitle: 'Enter your details to generate a personalized event pass',
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _nameController,
                              textCapitalization: TextCapitalization.words,
                              onChanged: (_) =>
                                  setState(() {}), // Updates live badge
                              decoration: const InputDecoration(
                                labelText: 'Full Name',
                                hintText: 'e.g., Gehlee Dangca',
                                prefixIcon: Icon(Icons.person_outline_rounded),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Full name is required.';
                                }
                                if (value.trim().length < 3) {
                                  return 'Please enter at least 3 characters.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: _yearAndSectionController,
                              textCapitalization: TextCapitalization.words,
                              onChanged: (_) => setState(() {}),
                              decoration: const InputDecoration(
                                labelText: 'Year and Section',
                                hintText: 'e.g., 2A',
                                prefixIcon: Icon(Icons.groups_outlined),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Year and section are required.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 14),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: TextFormField(
                                    controller: _emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    decoration: const InputDecoration(
                                      labelText: 'Email',
                                      hintText: 'name@gsu.edu.ph',
                                      prefixIcon: Icon(
                                        Icons.alternate_email_rounded,
                                        size: 20,
                                      ),
                                    ),
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Required';
                                      }
                                      final emailRegex = RegExp(
                                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                                      );
                                      if (!emailRegex.hasMatch(value.trim())) {
                                        return 'Invalid email';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    controller: _studentNumberController,
                                    onChanged: (_) =>
                                        setState(() {}), // Updates live badge
                                    decoration: const InputDecoration(
                                      labelText: 'ID No.',
                                      hintText: '2026-1-1234',
                                    ),
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Required';
                                      }
                                      if (value.trim().length < 5) {
                                        return 'Min 5 chars';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            LayoutBuilder(
                              builder: (context, constraints) {
                                return DropdownMenu<String>(
                                  width: constraints.maxWidth,
                                  label: const Text('Academic Program/Course'),
                                  leadingIcon: const Icon(
                                    Icons.school_outlined,
                                  ),
                                  errorText: _programError,
                                  inputDecorationTheme:
                                      theme.inputDecorationTheme,
                                  menuStyle: MenuStyle(
                                    backgroundColor: WidgetStateProperty.all(
                                      Colors.white,
                                    ),
                                    shape: WidgetStateProperty.all(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                    ),
                                  ),
                                  onSelected: (String? value) {
                                    setState(() {
                                      _selectedProgram = value;
                                      _programError = null;
                                    });
                                  },
                                  dropdownMenuEntries: _programs
                                      .map<DropdownMenuEntry<String>>((
                                        String program,
                                      ) {
                                        return DropdownMenuEntry<String>(
                                          value: program,
                                          label: program,
                                        );
                                      })
                                      .toList(),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      // 3. STEP 02: SCHEDULE & BREAKOUT TRACKS CARD
                      _buildBentoCard(
                        stepNumber: '02',
                        title: 'Pass Access & Labs',
                        subtitle: 'Customize your session window and tech labs',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SegmentedButton<String>(
                              segments: const [
                                ButtonSegment<String>(
                                  value: 'Morning',
                                  label: Text('AM'),
                                  icon: Icon(Icons.wb_sunny_outlined, size: 17),
                                ),
                                ButtonSegment<String>(
                                  value: 'Afternoon',
                                  label: Text('PM'),
                                  icon: Icon(
                                    Icons.wb_twilight_rounded,
                                    size: 17,
                                  ),
                                ),
                                ButtonSegment<String>(
                                  value: 'Whole Day',
                                  label: Text('Whole day'),
                                  icon: Icon(
                                    Icons.auto_awesome_outlined,
                                    size: 17,
                                  ),
                                ),
                              ],
                              selected: {_selectedSession},
                              onSelectionChanged: (Set<String> newSelection) {
                                setState(() {
                                  _selectedSession = newSelection.first;
                                });
                              },
                              style: ButtonStyle(
                                backgroundColor:
                                    WidgetStateProperty.resolveWith<Color>((
                                      states,
                                    ) {
                                      if (states.contains(
                                        WidgetState.selected,
                                      )) {
                                        return const Color(0xFF6A1B9A);
                                      }
                                      return const Color(0xFFF6F2FF);
                                    }),
                                foregroundColor:
                                    WidgetStateProperty.resolveWith<Color>((
                                      states,
                                    ) {
                                      if (states.contains(
                                        WidgetState.selected,
                                      )) {
                                        return Colors.white;
                                      }
                                      return const Color(0xFF230C33);
                                    }),
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Breakout Lab Access (Tap to toggle):',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF5E4570),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8.0,
                              runSpacing: 8.0,
                              children: _availableWorkshops.map((workshop) {
                                final isSelected = _selectedWorkshops.contains(
                                  workshop,
                                );
                                return ChoiceChip(
                                  label: Text(workshop),
                                  selected: isSelected,
                                  selectedColor: const Color(0xFFEDE4FF),
                                  backgroundColor: const Color(0xFFFAF8FF),
                                  checkmarkColor: theme.colorScheme.primary,
                                  labelStyle: TextStyle(
                                    fontSize: 12.5,
                                    color: isSelected
                                        ? theme.colorScheme.primary
                                        : const Color(0xFF230C33),
                                    fontWeight: isSelected
                                        ? FontWeight.w700
                                        : FontWeight.normal,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    side: BorderSide(
                                      color: isSelected
                                          ? theme.colorScheme.primary
                                          : const Color(0xFFD1C4E9),
                                    ),
                                  ),
                                  onSelected: (bool selected) {
                                    setState(() {
                                      if (selected) {
                                        _selectedWorkshops.add(workshop);
                                      } else {
                                        _selectedWorkshops.remove(workshop);
                                      }
                                    });
                                  },
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      // 4. STEP 03: HYPE METER & E-CERTIFICATE CARD
                      _buildBentoCard(
                        stepNumber: '03',
                        title: 'Engagement & Perks',
                        subtitle:
                            'Let organizers know how you plan to participate.',
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF6F2FF),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Participation Vibe:',
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF5E4570),
                                        ),
                                      ),
                                      Text(
                                        _getInterestLabel(_interestLevel),
                                        style: TextStyle(
                                          fontWeight: FontWeight.w800,
                                          color: theme.colorScheme.primary,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Slider(
                                    value: _interestLevel,
                                    min: 1,
                                    max: 5,
                                    divisions: 4,
                                    activeColor: theme.colorScheme.primary,
                                    inactiveColor: const Color(0xFFD1C4E9),
                                    label: _interestLevel.round().toString(),
                                    onChanged: (double value) {
                                      setState(() {
                                        _interestLevel = value;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 5. DOCKED BOTTOM ACTION BAR
              Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF230C33).withValues(alpha: 0.08),
                      blurRadius: 16,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: theme.colorScheme.primary,
                        side: BorderSide(
                          color: theme.colorScheme.primary,
                          width: 1.5,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Icon(Icons.home_rounded),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _submitForm,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        icon: const Icon(Icons.confirmation_number_rounded),
                        label: const Text('Generate Event Pass'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // LIVE DIGITAL BADGE PREVIEW WIDGET
  Widget _buildLiveBadgePreview() {
    final displayName = _nameController.text.trim().isEmpty
        ? 'YOUR NAME HERE'
        : _nameController.text.trim().toUpperCase();
    final displayYearAndSection = _yearAndSectionController.text.trim().isEmpty
        ? 'Year and section not entered'
        : _yearAndSectionController.text.trim();
    final displayId = _studentNumberController.text.trim().isEmpty
        ? 'ID: 2026-1-1234'
        : 'ID: ${_studentNumberController.text.trim()}';
    final displayProgram = _selectedProgram ?? 'Select Academic Program';
  
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4A148C), Color(0xFF7B1FA2), Color(0xFF9C27B0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6A1B9A).withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$_selectedSession PASS'.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                  ),
                ),
              ),
              const Hero(
                tag: 'cst_event_emblem',
                child: Icon(
                  Icons.hub_rounded,
                  color: Color(0xFFE1BEE7),
                  size: 26,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            displayName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            displayProgram,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFFE1BEE7),
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            displayYearAndSection,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFFF3E5F5),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: Colors.white24, height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                displayId,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '${_selectedWorkshops.length} Lab(s) Selected',
                style: const TextStyle(
                  color: Color(0xFFF3E5F5),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // BENTO SECTION CARD CONTAINER
  Widget _buildBentoCard({
    required String stepNumber,
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2D6F9), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4A148C).withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE4FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  stepNumber,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                    color: Color(0xFF6A1B9A),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF230C33),
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF7A638C),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class SummaryScreen extends StatelessWidget {
  final RegistrationData data;

  const SummaryScreen({super.key, required this.data});

  void _backToHomeScreen(BuildContext context) {
    int count = 0;
    Navigator.popUntil(context, (route) => count++ >= 2);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF3EEFF),
      appBar: AppBar(
        title: const Text('Official Event Ticket'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            tooltip: 'Back to Home',
            icon: const Icon(Icons.home_rounded, color: Color(0xFF6A1B9A)),
            onPressed: () => _backToHomeScreen(context),
          ),
        ],
      ),
      body: SafeArea(
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 650),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 30 * (1 - value)),
                child: child,
              ),
            );
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: const Color(0xFFD1C4E9),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF6A1B9A).withValues(alpha: 0.12),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(22),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFF4A148C),
                              Color(0xFF7B1FA2),
                              Color(0xFF9C27B0),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(26),
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    '${data.session.toUpperCase()} PASS',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.1,
                                    ),
                                  ),
                                ),
                                const Hero(
                                  tag: 'cst_event_emblem',
                                  child: Icon(
                                    Icons.verified_rounded,
                                    color: Color(0xFFE1BEE7),
                                    size: 28,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'CST Tech Fest 2027',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Official Verified Admission Pass',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12.5,
                                color: Color(0xFFE1BEE7),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          children: [
                            Container(
                              width: 16,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: Color(0xFFF3EEFF),
                                borderRadius: BorderRadius.horizontal(
                                  right: Radius.circular(16),
                                ),
                              ),
                            ),
                            Expanded(
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  const dashWidth = 8.0;
                                  const dashSpace = 6.0;
                                  final dashCount =
                                      (constraints.constrainWidth() /
                                              (dashWidth + dashSpace))
                                          .floor();
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: List.generate(dashCount, (_) {
                                      return SizedBox(
                                        width: dashWidth,
                                        height: 1.5,
                                        child: DecoratedBox(
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade400,
                                          ),
                                        ),
                                      );
                                    }),
                                  );
                                },
                              ),
                            ),
                            Container(
                              width: 16,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: Color(0xFFF3EEFF),
                                borderRadius: BorderRadius.horizontal(
                                  left: Radius.circular(16),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(22.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'ATTENDEE CREDENTIALS',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                                color: Color(0xFF6A1B9A),
                              ),
                            ),
                            const SizedBox(height: 14),
                            _buildTicketRow(
                              Icons.person_rounded,
                              'Full Name',
                              data.fullName,
                            ),
                            _buildTicketRow(
                              Icons.groups_rounded,
                              'Year and Section',
                              data.yearAndSection,
                            ),
                            _buildTicketRow(
                              Icons.badge_rounded,
                              'Student Number',
                              data.studentNumber,
                            ),
                            _buildTicketRow(
                              Icons.mail_rounded,
                              'Student Email',
                              data.email,
                            ),
                            _buildTicketRow(
                              Icons.school_rounded,
                              'Academic Program',
                              data.academicProgram,
                            ),
                            _buildTicketRow(
                              Icons.schedule_rounded,
                              'Registered Session',
                              data.session,
                            ),
                            _buildTicketRow(
                              Icons.auto_awesome_rounded,
                              'Breakout Workshops',
                              data.workshops.join(', '),
                            ),
                            _buildTicketRow(
                              Icons.bolt_rounded,
                              'Engagement Level',
                              '${data.interestLevel.round()} / 5',
                              isLast: true,
                            ),

                            const SizedBox(height: 20),
                            const Divider(color: Color(0xFFEDE4FF), height: 1),
                            const SizedBox(height: 18),

                            // SIMULATED BARCODE FOOTER
                            Center(
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(28, (index) {
                                      return Container(
                                        width: index % 3 == 0
                                            ? 3.0
                                            : (index % 2 == 0 ? 1.5 : 4.0),
                                        height: 38,
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 1.5,
                                        ),
                                        color: const Color(0xFF230C33),
                                      );
                                    }),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'CST-2027-${data.studentNumber.replaceAll(RegExp(r'[^0-9]'), '')}',
                                    style: const TextStyle(
                                      fontFamily: 'monospace',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 2.0,
                                      color: Color(0xFF6A527A),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // ACTION BUTTONS
                ElevatedButton.icon(
                  onPressed: () => _backToHomeScreen(context),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                  icon: const Icon(Icons.home_rounded),
                  label: const Text('Back to Home'),
                ),
                const SizedBox(height: 12),

                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit Registration Details'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.colorScheme.primary,
                    side: BorderSide(
                      color: theme.colorScheme.primary,
                      width: 1.5,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTicketRow(
    IconData icon,
    String label,
    String value, {
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 14.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F2FF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 16, color: const Color(0xFF6A1B9A)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: Color(0xFF7A638C),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF230C33),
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
