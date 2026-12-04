
import 'package:flutter/material.dart';

void main() {
  runApp(const CrossFitGymApp());
}

const Color bg = Color(0xFF10131C);
const Color cardColor = Color(0xFF1D2330);
const Color accent = Color(0xFFFFC107);

class CrossFitGymApp extends StatelessWidget {
  const CrossFitGymApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CrossFit Gym Pedana',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accent,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: bg,
          foregroundColor: Colors.white,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    WorkoutPage(),
    MembershipPage(),
    TrainerPage(),
    ProfilePage(),
  ];

  final List<String> titles = [
    'CrossFit Gym Pedana',
    'Workout Programs',
    'Membership Plans',
    'Our Trainers',
    'My Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              showMessage(context, 'No new notifications');
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: cardColor,
        indicatorColor: accent.withOpacity(0.2),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: accent),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.fitness_center),
            label: 'Workout',
          ),
          NavigationDestination(
            icon: Icon(Icons.card_membership),
            label: 'Plans',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            label: 'Trainers',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// HOME PAGE

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [Color(0xFF343D50), Color(0xFF171D2B)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'WELCOME TO',
                style: TextStyle(
                  color: accent,
                  letterSpacing: 3,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'CROSSFIT GYM\nPEDANA',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Train Hard. Stay Strong. Be Your Best.',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accent,
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
                  showMessage(context, 'Welcome! Visit our gym to join.');
                },
                icon: const Icon(Icons.flash_on),
                label: const Text('START YOUR FITNESS JOURNEY'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const SectionTitle(title: 'YOUR FITNESS GOALS'),
        const SizedBox(height: 12),
        Row(
          children: const [
            Expanded(
              child: StatCard(
                icon: Icons.local_fire_department,
                value: '05',
                label: 'Workouts',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: StatCard(
                icon: Icons.timer,
                value: '30',
                label: 'Minutes',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: StatCard(
                icon: Icons.bolt,
                value: '100%',
                label: 'Energy',
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        const SectionTitle(title: 'POPULAR PROGRAMS'),
        const SizedBox(height: 12),
        const ProgramCard(
          icon: Icons.fitness_center,
          title: 'Strength Training',
          subtitle: 'Build muscle and increase strength',
        ),
        const ProgramCard(
          icon: Icons.directions_run,
          title: 'Cardio Fitness',
          subtitle: 'Improve stamina and endurance',
        ),
        const ProgramCard(
          icon: Icons.sports_gymnastics,
          title: 'CrossFit Training',
          subtitle: 'Functional fitness and conditioning',
        ),
        const SizedBox(height: 25),
        const SectionTitle(title: 'WHY CHOOSE US?'),
        const SizedBox(height: 12),
        const FeatureTile(
          icon: Icons.verified,
          title: 'Professional Training',
          subtitle: 'Structured fitness guidance',
        ),
        const FeatureTile(
          icon: Icons.people,
          title: 'Friendly Environment',
          subtitle: 'Train together and grow stronger',
        ),
        const FeatureTile(
          icon: Icons.favorite,
          title: 'Focus on Your Health',
          subtitle: 'Make fitness part of your lifestyle',
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

// WORKOUT PAGE

class WorkoutPage extends StatelessWidget {
  const WorkoutPage({super.key});

  final List<Map<String, dynamic>> workouts = const [
    {
      'name': 'Strength Training',
      'desc': 'Build muscle and improve strength.',
      'icon': Icons.fitness_center,
      'duration': '45 Minutes',
    },
    {
      'name': 'Weight Loss',
      'desc': 'Burn calories and improve fitness.',
      'icon': Icons.local_fire_department,
      'duration': '40 Minutes',
    },
    {
      'name': 'Cardio Training',
      'desc': 'Improve heart health and stamina.',
      'icon': Icons.directions_run,
      'duration': '30 Minutes',
    },
    {
      'name': 'CrossFit',
      'desc': 'High intensity functional workouts.',
      'icon': Icons.sports_gymnastics,
      'duration': '45 Minutes',
    },
    {
      'name': 'Core Training',
      'desc': 'Strengthen your abdominal muscles.',
      'icon': Icons.accessibility_new,
      'duration': '25 Minutes',
    },
    {
      'name': 'Flexibility',
      'desc': 'Stretching and mobility exercises.',
      'icon': Icons.self_improvement,
      'duration': '20 Minutes',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SectionTitle(title: 'CHOOSE YOUR WORKOUT'),
        const SizedBox(height: 15),
        ...workouts.map((workout) {
          return ProgramCard(
            icon: workout['icon'] as IconData,
            title: workout['name'] as String,
            subtitle: workout['desc'] as String,
            trailing: workout['duration'] as String,
            onTap: () {
              showMessage(
                context,
                '${workout['name']} selected. Contact your trainer for guidance.',
              );
            },
          );
        }),
      ],
    );
  }
}

// MEMBERSHIP PAGE

class MembershipPage extends StatelessWidget {
  const MembershipPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SectionTitle(title: 'MEMBERSHIP PLANS'),
        const SizedBox(height: 8),
        const Text(
          'Choose a plan that matches your fitness goals.',
          style: TextStyle(color: Colors.white60),
        ),
        const SizedBox(height: 20),
        PlanCard(
          title: 'BASIC PLAN',
          price: 'Contact Gym',
          duration: 'Monthly Membership',
          features: const [
            'Gym Access',
            'Basic Workout Guidance',
            'Fitness Support',
          ],
        ),
        PlanCard(
          title: 'STANDARD PLAN',
          price: 'Contact Gym',
          duration: 'Quarterly Membership',
          features: const [
            'Gym Access',
            'Workout Programs',
            'Trainer Guidance',
            'Fitness Support',
          ],
        ),
        PlanCard(
          title: 'PREMIUM PLAN',
          price: 'Contact Gym',
          duration: 'Yearly Membership',
          features: const [
            'Gym Access',
            'Personal Training Guidance',
            'Workout Programs',
            'Progress Monitoring',
            'Fitness Support',
          ],
          featured: true,
        ),
        const SizedBox(height: 15),
        const Text(
          '* Contact the gym for actual fees, availability and membership conditions.',
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),
      ],
    );
  }
}

// TRAINER PAGE

class TrainerPage extends StatelessWidget {
  const TrainerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final trainers = [
      ['Fitness Trainer', 'Strength & Conditioning', Icons.person],
      ['CrossFit Coach', 'Functional Training', Icons.sports],
      ['Fitness Guide', 'Cardio & Weight Management', Icons.person_outline],
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SectionTitle(title: 'MEET OUR TRAINING TEAM'),
        const SizedBox(height: 12),
        ...trainers.map((trainer) {
          return Card(
            color: cardColor,
            margin: const EdgeInsets.only(bottom: 14),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: CircleAvatar(
                radius: 27,
                backgroundColor: accent.withOpacity(0.15),
                child: Icon(
                  trainer[2] as IconData,
                  color: accent,
                  size: 30,
                ),
              ),
              title: Text(
                trainer[0] as String,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(trainer[1] as String),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                showMessage(
                  context,
                  'Contact the gym for trainer details and availability.',
                );
              },
            ),
          );
        }),
        const SizedBox(height: 15),
        const Text(
          'Our team is here to support your fitness journey.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white60),
        ),
      ],
    );
  }
}

// PROFILE PAGE

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SizedBox(height: 20),
        const CircleAvatar(
          radius: 48,
          backgroundColor: accent,
          child: Icon(Icons.person, size: 55, color: Colors.black),
        ),
        const SizedBox(height: 15),
        const Text(
          'Welcome, Fitness Lover!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'CrossFit Gym Pedana Member',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white60),
        ),
        const SizedBox(height: 30),
        const SectionTitle(title: 'GYM INFORMATION'),
        const FeatureTile(
          icon: Icons.fitness_center,
          title: 'Gym Name',
          subtitle: 'CrossFit Gym Pedana',
        ),
        const FeatureTile(
          icon: Icons.location_on,
          title: 'Location',
          subtitle: 'Pedana',
        ),
        const FeatureTile(
          icon: Icons.schedule,
          title: 'Opening Hours',
          subtitle: 'Contact gym for timings',
        ),
        const FeatureTile(
          icon: Icons.phone,
          title: 'Contact',
          subtitle: 'Visit gym reception for details',
        ),
        const SizedBox(height: 25),
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            onPressed: () {
              showMessage(context, 'Thank you for choosing CrossFit Gym Pedana!');
            },
            icon: const Icon(Icons.info_outline),
            label: const Text('ABOUT OUR GYM'),
          ),
        ),
      ],
    );
  }
}

// REUSABLE WIDGETS

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        letterSpacing: 1,
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const StatCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 5),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(icon, color: accent, size: 26),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.white60,
            ),
          ),
        ],
      ),
    );
  }
}

class ProgramCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? trailing;
  final VoidCallback? onTap;

  const ProgramCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: cardColor,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: accent.withOpacity(0.15),
          child: Icon(icon, color: accent),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: trailing != null
            ? Text(
                trailing!,
                style: const TextStyle(color: accent, fontSize: 12),
              )
            : const Icon(Icons.arrow_forward_ios, size: 15),
      ),
    );
  }
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 5),
      leading: Icon(icon, color: accent, size: 28),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(subtitle),
    );
  }
}

class PlanCard extends StatelessWidget {
  final String title;
  final String price;
  final String duration;
  final List<String> features;
  final bool featured;

  const PlanCard({
    super.key,
    required this.title,
    required this.price,
    required this.duration,
    required this.features,
    this.featured = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: featured ? const Color(0xFF30313A) : cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: featured ? accent : Colors.transparent,
          width: 1.5,
        ),
      ),
      margin: const EdgeInsets.only(bottom: 18),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (featured)
              const Text(
                'RECOMMENDED',
                style: TextStyle(
                  color: accent,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              price,
              style: const TextStyle(
                fontSize: 24,
                color: accent,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              duration,
              style: const TextStyle(color: Colors.white60),
            ),
            const Divider(height: 28),
            ...features.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: accent,
                      size: 19,
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(feature)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accent,
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
                  showMessage(
                    context,
                    'Please contact CrossFit Gym Pedana to enquire about $title.',
                  );
                },
                child: const Text('ENQUIRE NOW'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      behavior: SnackBarBehavior.floating,
    ),
  );
}
