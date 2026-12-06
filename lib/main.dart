import 'package:flutter/material.dart';

void main() {
  runApp(const CSTTechFest());
}

class RegistrationData {
  final String fullName;
  final String email;
  final String studentNumber;
  final String academicProgram;
  final String session;
  final List<String> workshops;
  final bool needsCertificate;
  final double interestLevel;

  RegistrationData({
    required this.fullName,
    required this.email,
    required this.studentNumber,
    required this.academicProgram,
    required this.session,
    required this.workshops,
    required this.needsCertificate,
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
            borderSide: const BorderSide(color: Color(0xFFB00020), width: 1.5),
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
          Image.asset(
            'assets/images/bg.png',
            fit: BoxFit.cover,
          ),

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
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                      color: Color(0xFFE0AAFF),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'CST Tech Fest\n2027',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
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
                        fontSize: 14.5,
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
                    label: const Text('Enter Event Hub'),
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
  bool _showAnnouncement = true;
  bool _hasUnreadReminder = true;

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
      'title': 'Tech Showcase & E-Certificate Awarding',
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
              'Reminder: Bring your own laptop if attending the Flutter or Cybersecurity breakout labs.',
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
                  key: const Key('violet_event_announcement'),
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

              ..._eventSchedule.map((item) {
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
}

class RegistrationFormScreen extends StatefulWidget {
  const RegistrationFormScreen({super.key});

  @override
  State<RegistrationFormScreen> createState() => _RegistrationFormScreenState();
}

class _RegistrationFormScreenState extends State<RegistrationFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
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
    'Flutter & Mobile Dev',
    'UI/UX Violet Design',
    'AI & Data Science',
    'Cybersecurity',
  ];
  final List<String> _selectedWorkshops = ['Flutter & Mobile Dev'];

  bool _needsCertificate = true;
  double _interestLevel = 4.0;

  @override
  void dispose() {
    _nameController.dispose();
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
          ? 'Please select your academic program.'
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
        email: _emailController.text.trim(),
        studentNumber: _studentNumberController.text.trim(),
        academicProgram: _selectedProgram!,
        session: _selectedSession,
        workshops: _selectedWorkshops.isEmpty
            ? ['General Admission']
            : List.from(_selectedWorkshops),
        needsCertificate: _needsCertificate,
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
      appBar: AppBar(
        title: const Text('Student Registration'),
        actions: [
          // Back to Home Icon Button in AppBar
          IconButton(
            tooltip: 'Back to Home',
            icon: const Icon(Icons.home_rounded, color: Color(0xFF6A1B9A)),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSectionHeader('1. Personal Information'),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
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
                const SizedBox(height: 16),

                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Student Email Address',
                    hintText: 'e.g., gehlee.dangca@gsu.edu.ph',
                    prefixIcon: Icon(Icons.mail_outline_rounded),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email address is required.';
                    }
                    final emailRegex = RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    );
                    if (!emailRegex.hasMatch(value.trim())) {
                      return 'Please enter a valid email address.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _studentNumberController,
                  decoration: const InputDecoration(
                    labelText: 'Student Number',
                    hintText: 'e.g., 2026-1-1234',
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Student number is required.';
                    }
                    if (value.trim().length < 5) {
                      return 'Enter a valid student ID number.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                _buildSectionHeader('2. Academic Program'),
                const SizedBox(height: 12),

                LayoutBuilder(
                  builder: (context, constraints) {
                    return DropdownMenu<String>(
                      width: constraints.maxWidth,
                      label: const Text('Select Program / Course'),
                      leadingIcon: const Icon(Icons.school_outlined),
                      errorText: _programError,
                      inputDecorationTheme: theme.inputDecorationTheme,
                      menuStyle: MenuStyle(
                        backgroundColor: WidgetStateProperty.all(Colors.white),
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
                          .map<DropdownMenuEntry<String>>((String program) {
                            return DropdownMenuEntry<String>(
                              value: program,
                              label: program,
                            );
                          })
                          .toList(),
                    );
                  },
                ),
                const SizedBox(height: 24),

                _buildSectionHeader('3. Event Session'),
                const SizedBox(height: 12),

                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment<String>(
                      value: 'Morning',
                      label: Text('Morning'),
                      icon: Icon(Icons.wb_sunny_outlined, size: 18),
                    ),
                    ButtonSegment<String>(
                      value: 'Afternoon',
                      label: Text('Afternoon'),
                      icon: Icon(Icons.wb_twilight_rounded, size: 18),
                    ),
                    ButtonSegment<String>(
                      value: 'Whole Day',
                      label: Text('Whole Day'),
                      icon: Icon(Icons.auto_awesome_outlined, size: 18),
                    ),
                  ],
                  selected: {_selectedSession},
                  onSelectionChanged: (Set<String> newSelection) {
                    setState(() {
                      _selectedSession = newSelection.first;
                    });
                  },
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.resolveWith<Color>((
                      states,
                    ) {
                      if (states.contains(WidgetState.selected)) {
                        return const Color(0xFFEDE4FF);
                      }
                      return Colors.white;
                    }),
                    foregroundColor: WidgetStateProperty.resolveWith<Color>((
                      states,
                    ) {
                      if (states.contains(WidgetState.selected)) {
                        return theme.colorScheme.primary;
                      }
                      return const Color(0xFF230C33);
                    }),
                  ),
                ),
                const SizedBox(height: 24),

                _buildSectionHeader('4. Workshop Tracks & Perks'),
                const SizedBox(height: 8),
                const Text(
                  'Select preferred breakout topics:',
                  style: TextStyle(fontSize: 13, color: Color(0xFF5E4570)),
                ),
                const SizedBox(height: 8),

                Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: _availableWorkshops.map((workshop) {
                    final isSelected = _selectedWorkshops.contains(workshop);
                    return ChoiceChip(
                      label: Text(workshop),
                      selected: isSelected,
                      selectedColor: const Color(0xFFEDE4FF),
                      backgroundColor: Colors.white,
                      checkmarkColor: theme.colorScheme.primary,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? theme.colorScheme.primary
                            : const Color(0xFF230C33),
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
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
                const SizedBox(height: 16),

                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFD1C4E9)),
                  ),
                  child: SwitchListTile(
                    title: const Text(
                      'Request Digital E-Certificate',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    subtitle: const Text(
                      'Sent to your student email after the event',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: _needsCertificate,
                    activeThumbColor: theme.colorScheme.primary,
                    onChanged: (bool value) {
                      setState(() {
                        _needsCertificate = value;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 24),

                _buildSectionHeader('5. Expected Participation Level'),
                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFD1C4E9)),
                  ),
                  child: Column(
                    children: [
                      Text(
                        _getInterestLabel(_interestLevel),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.primary,
                          fontSize: 15,
                        ),
                      ),
                      Slider(
                        value: _interestLevel,
                        min: 1,
                        max: 5,
                        divisions: 4,
                        activeColor: theme.colorScheme.primary,
                        inactiveColor: const Color(0xFFEDE4FF),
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
                const SizedBox(height: 28),

                // Primary Submit Button
                ElevatedButton.icon(
                  onPressed: _submitForm,
                  icon: const Icon(Icons.check_circle_outline_rounded),
                  label: const Text('Submit Registration'),
                ),
                const SizedBox(height: 12),

                // Secondary Back to Home Button
                OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.home_outlined),
                  label: const Text('Back to Home'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.colorScheme.primary,
                    side: BorderSide(
                      color: theme.colorScheme.primary,
                      width: 1.5,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: Color(0xFF230C33),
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
      appBar: AppBar(
        title: const Text('Registration Pass'),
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
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFEDE4FF), Color(0xFFE1BEE7)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: const Color(0xFFB388FF),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    children: [
                      const Hero(
                        tag: 'cst_event_emblem',
                        child: CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.verified_rounded,
                            color: Color(0xFF6A1B9A),
                            size: 32,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Registration Confirmed!',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF230C33),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Your seat for CST Tech Fest is officially reserved. Please check your student email for the e-certificate and event reminders.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.5,
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: const Color(0xFFD1C4E9),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF6A1B9A).withValues(alpha: 0.08),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'ATTENDEE SUMMARY',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                          color: Color(0xFF6A1B9A),
                        ),
                      ),
                      const Divider(height: 24, color: Color(0xFFEDE4FF)),
                      _buildSummaryRow(
                        Icons.person_rounded,
                        'Full Name',
                        data.fullName,
                      ),
                      _buildSummaryRow(
                        Icons.badge_rounded,
                        'Student Number',
                        data.studentNumber,
                      ),
                      _buildSummaryRow(
                        Icons.mail_rounded,
                        'Email Address',
                        data.email,
                      ),
                      _buildSummaryRow(
                        Icons.school_rounded,
                        'Program',
                        data.academicProgram,
                      ),
                      _buildSummaryRow(
                        Icons.schedule_rounded,
                        'Session',
                        data.session,
                      ),
                      _buildSummaryRow(
                        Icons.auto_awesome_rounded,
                        'Workshops',
                        data.workshops.join(', '),
                      ),
                      _buildSummaryRow(
                        Icons.workspace_premium_rounded,
                        'E-Certificate',
                        data.needsCertificate
                            ? 'Requested (Yes)'
                            : 'Not Requested',
                      ),
                      _buildSummaryRow(
                        Icons.bolt_rounded,
                        'Engagement Level',
                        '${data.interestLevel.round()} / 5',
                        isLast: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                ElevatedButton.icon(
                  onPressed: () => _backToHomeScreen(context),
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
                      borderRadius: BorderRadius.circular(30),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15.5,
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

  Widget _buildSummaryRow(
    IconData icon,
    String label,
    String value, {
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F2FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 18, color: const Color(0xFF6A1B9A)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6A527A),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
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
