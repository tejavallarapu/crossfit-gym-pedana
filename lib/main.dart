
import 'package:flutter/material.dart';

void main() => runApp(const CrossFitGymApp());

class CrossFitGymApp extends StatelessWidget {
  const CrossFitGymApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CrossFit Gym Pedana',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF146C5A)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7F6),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  final plans = const [
    ('Monthly', '1 Month', '₹1,200'),
    ('Quarterly', '3 Months', '₹3,000'),
    ('Half Yearly', '6 Months', '₹5,500'),
    ('Yearly', '1 Year', '₹9,000'),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      _dashboard(),
      _plans(),
      _support(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('CROSSFIT GYM PEDANA',
            style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: .4)),
        centerTitle: false,
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.card_membership), label: 'Plans'),
          NavigationDestination(icon: Icon(Icons.support_agent), label: 'Support'),
        ],
      ),
    );
  }

  Widget _dashboard() => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(
            colors: [Color(0xFF124F43), Color(0xFF19866D)],
            begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('WELCOME TO', style: TextStyle(color: Colors.white70, letterSpacing: 2)),
          SizedBox(height: 8),
          Text('CROSSFIT GYM\\nPEDANA', style: TextStyle(color: Colors.white,
              fontSize: 28, height: 1.1, fontWeight: FontWeight.w900)),
          SizedBox(height: 12),
          Text('Train Strong. Stay Healthy.', style: TextStyle(color: Colors.white)),
        ]),
      ),
      const SizedBox(height: 18),
      const Text('Member Dashboard', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      const _InfoTile(icon: Icons.event_available, title: 'Membership status',
          subtitle: 'Connect member login to view your live status'),
      const _InfoTile(icon: Icons.fitness_center, title: 'Workout plan',
          subtitle: 'Your trainer can share your workout plan here'),
      const _InfoTile(icon: Icons.payments_outlined, title: 'Fee payments',
          subtitle: 'Payment history will appear after backend setup'),
      const SizedBox(height: 12),
      const Text('Note: This is the app preview. Member accounts and live records are not connected yet.',
          style: TextStyle(color: Colors.black54, fontSize: 12)),
    ],
  );

  Widget _plans() => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text('Membership Plans', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      const Text('Choose a plan at the gym reception.'),
      const SizedBox(height: 14),
      ...plans.map((p) => Card(
        elevation: 0,
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          leading: const CircleAvatar(child: Icon(Icons.fitness_center)),
          title: Text(p.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(p.$2),
          trailing: Text(p.$3, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
        ),
      )),
      const Card(
        elevation: 0,
        child: ListTile(
          leading: Icon(Icons.info_outline),
          title: Text('Grace Period'),
          subtitle: Text('3 days after membership expiry'),
        ),
      ),
    ],
  );

  Widget _support() => ListView(
    padding: const EdgeInsets.all(18),
    children: const [
      Text('Gym Support', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      SizedBox(height: 10),
      _InfoTile(icon: Icons.location_on_outlined, title: 'CrossFit Gym Pedana',
          subtitle: 'Pedana'),
      _InfoTile(icon: Icons.chat_outlined, title: 'WhatsApp support',
          subtitle: 'Add the gym WhatsApp number after setup'),
      SizedBox(height: 10),
      Text('Contact details and WhatsApp messaging will be enabled after the owner connects the official business account.',
          style: TextStyle(color: Colors.black54)),
    ],
  );
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _InfoTile({required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Card(
    elevation: 0,
    margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(subtitle),
    ),
  );
}
