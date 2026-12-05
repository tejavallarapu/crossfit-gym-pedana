
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GymApp());
}

const plans = {
  'Monthly': 1200,
  '3 Months': 3000,
  '6 Months': 5500,
  '1 Year': 9000,
};

const durations = {
  'Monthly': 30,
  '3 Months': 90,
  '6 Months': 180,
  '1 Year': 365,
};

class Member {
  String name, phone, plan, start;
  bool paid;

  Member({
    required this.name,
    required this.phone,
    required this.plan,
    required this.start,
    this.paid = false,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'phone': phone,
    'plan': plan,
    'start': start,
    'paid': paid,
  };

  factory Member.fromJson(Map<String, dynamic> j) => Member(
    name: j['name'],
    phone: j['phone'],
    plan: j['plan'],
    start: j['start'],
    paid: j['paid'] ?? false,
  );

  DateTime get expiry =>
      DateTime.parse(start).add(Duration(days: durations[plan]!));

  int get remaining => expiry
      .add(const Duration(days: 3))
      .difference(DateTime.now())
      .inDays;
}

class GymApp extends StatelessWidget {
  const GymApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CrossFit Gym Pedana',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const AdminScreen(),
    );
  }
}

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  List<Member> members = [];
  bool loading = true;
  bool loggedIn = false;

  @override
  void initState() {
    super.initState();
    loadMembers();
  }

  Future<void> loadMembers() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('members') ?? '[]';
    final list = jsonDecode(data) as List;

    setState(() {
      members = list.map((e) => Member.fromJson(e)).toList();
      loading = false;
    });
  }

  Future<void> saveMembers() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'members',
      jsonEncode(members.map((e) => e.toJson()).toList()),
    );
    setState(() {});
  }

  void login() {
    final pin = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Admin Login'),
        content: TextField(
          controller: pin,
          obscureText: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Enter Admin PIN',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (pin.text == '1234') {
                setState(() => loggedIn = true);
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Wrong PIN')),
                );
              }
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }

  Future<void> editMember([int? index]) async {
    final old = index == null ? null : members[index];
    final name = TextEditingController(text: old?.name ?? '');
    final phone = TextEditingController(text: old?.phone ?? '');

    String plan = old?.plan ?? 'Monthly';
    DateTime start = old == null
        ? DateTime.now()
        : DateTime.parse(old.start);
    bool paid = old?.paid ?? false;

    await showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, refresh) => AlertDialog(
          title: Text(
            old == null ? 'Add Customer' : 'Edit Customer',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: name,
                  decoration: const InputDecoration(
                    labelText: 'Customer Name',
                  ),
                ),
                TextField(
                  controller: phone,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: plan,
                  decoration: const InputDecoration(
                    labelText: 'Membership Plan',
                  ),
                  items: plans.keys.map((p) {
                    return DropdownMenuItem(
                      value: p,
                      child: Text('$p - ₹${plans[p]}'),
                    );
                  }).toList(),
                  onChanged: (v) {
                    if (v != null) refresh(() => plan = v);
                  },
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: start,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      refresh(() => start = picked);
                    }
                  },
                  child: Text(
                    'Start Date: ${start.day}/${start.month}/${start.year}',
                  ),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Fee Paid'),
                  value: paid,
                  onChanged: (v) => refresh(() => paid = v),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (name.text.trim().isEmpty ||
                    phone.text.trim().isEmpty) {
                  return;
                }

                final member = Member(
                  name: name.text.trim(),
                  phone: phone.text.trim(),
                  plan: plan,
                  start: start.toIso8601String(),
                  paid: paid,
                );

                if (index == null) {
                  members.add(member);
                } else {
                  members[index] = member;
                }

                await saveMembers();

                if (dialogContext.mounted) {
                  Navigator.pop(dialogContext);
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> sendWhatsApp(Member m) async {
    final message =
        'Hello ${m.name}, this is CrossFit Gym Pedana. '
        'Your ${m.plan} membership expires on '
        '${m.expiry.day}/${m.expiry.month}/${m.expiry.year}. '
        'Please contact the gym for renewal.';

    String number = m.phone.replaceAll(RegExp(r'[^0-9]'), '');

    if (number.length == 10) {
      number = '91$number';
    }

    final uri = Uri.parse(
      'https://wa.me/$number?text=${Uri.encodeComponent(message)}',
    );

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open WhatsApp'),
          ),
        );
      }
    }
  }

  void deleteMember(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Customer?'),
        content: const Text(
          'Are you sure you want to delete this customer?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              members.removeAt(index);
              await saveMembers();

              if (dialogContext.mounted) {
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (!loggedIn) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.fitness_center,
                size: 65,
                color: Colors.green,
              ),
              const SizedBox(height: 15),
              const Text(
                'CROSSFIT GYM PEDANA',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: login,
                child: const Text('ADMIN LOGIN'),
              ),
            ],
          ),
        ),
      );
    }

    final active =
        members.where((m) => m.remaining >= 0).length;
    final expired = members.length - active;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CrossFit Gym Pedana Admin'),
        actions: [
          IconButton(
            onPressed: () => setState(() => loggedIn = false),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => editMember(),
        icon: const Icon(Icons.person_add),
        label: const Text('Add Customer'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Row(
            children: [
              Expanded(
                child: statCard(
                  'Customers',
                  '${members.length}',
                  Colors.blue,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: statCard(
                  'Active',
                  '$active',
                  Colors.green,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: statCard(
                  'Expired',
                  '$expired',
                  Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'MEMBERSHIP PLANS',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          ...plans.entries.map(
            (p) => ListTile(
              leading: const Icon(Icons.card_membership),
              title: Text(p.key),
              trailing: Text('₹${p.value}'),
            ),
          ),
          const Divider(),
          const Text(
            'CUSTOMER DETAILS',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (members.isEmpty)
            const Padding(
              padding: EdgeInsets.all(25),
              child: Text(
                'No customers added yet. Tap Add Customer.',
              ),
            ),
          ...members.asMap().entries.map((entry) {
            final i = entry.key;
            final m = entry.value;
            final expiredNow = m.remaining < 0;

            return Card(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      m.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text('Phone: ${m.phone}'),
                    Text('Plan: ${m.plan} - ₹${plans[m.plan]}'),
                    Text(
                      'Expiry: ${m.expiry.day}/${m.expiry.month}/${m.expiry.year}',
                    ),
                    Text(
                      expiredNow
                          ? 'Grace period ended / Expired'
                          : 'Active - ${m.remaining} days remaining',
                      style: TextStyle(
                        color: expiredNow ? Colors.red : Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      m.paid ? 'Fee: PAID' : 'Fee: NOT PAID',
                      style: TextStyle(
                        color: m.paid ? Colors.green : Colors.red,
                      ),
                    ),
                    Wrap(
                      children: [
                        IconButton(
                          tooltip: 'Edit',
                          onPressed: () => editMember(i),
                          icon: const Icon(Icons.edit),
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          onPressed: () => deleteMember(i),
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () => sendWhatsApp(m),
                          icon: const Icon(Icons.message),
                          label: const Text('WhatsApp'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget statCard(String title, String value, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }
}
