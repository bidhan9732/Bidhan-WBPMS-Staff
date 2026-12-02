import 'package:flutter/material.dart';

void main() => runApp(const BidhanApp());

class BidhanApp extends StatelessWidget {
  const BidhanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bidhan WBPMS Staff',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const LoginPage(),
    );
  }
}

// ---------------- Login ----------------
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _user = TextEditingController();
  final _pass = TextEditingController();

  void _login() {
    final u = _user.text.trim();
    final p = _pass.text.trim();
    String? role;
    if (u == 'admin' && p == 'admin123') role = 'Admin';
    if (u == 'operator' && p == 'op123') role = 'Operator';

    if (role == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ইউজারনেম বা পাসওয়ার্ড ভুল')),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => DashboardPage(role: role!)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Icon(Icons.account_balance, size: 80, color: Colors.indigo),
                const SizedBox(height: 12),
                const Text('Bidhan WBPMS Staff',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const Text('Jajigram GP, Murarai-II, Birbhum'),
                const SizedBox(height: 28),
                TextField(
                  controller: _user,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _pass,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    onPressed: _login,
                    child: const Text('Login'),
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Demo: admin / admin123  |  operator / op123',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
                const Text('Version V1.2 Demo',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------- Dashboard ----------------
class Feature {
  final String title;
  final IconData icon;
  final MaterialColor color;
  const Feature(this.title, this.icon, this.color);
}

class DashboardPage extends StatelessWidget {
  final String role;
  const DashboardPage({super.key, required this.role});

  static const List<Feature> _all = [
    Feature('Application Status', Icons.track_changes, Colors.blue),
    Feature('Beneficiary Search', Icons.search, Colors.green),
    Feature('Certificate Services', Icons.workspace_premium, Colors.orange),
    Feature('Form Download', Icons.download, Colors.purple),
    Feature('Document Upload', Icons.upload_file, Colors.teal),
    Feature('Online Application', Icons.edit_document, Colors.red),
    Feature('Report Generation', Icons.bar_chart, Colors.brown),
  ];

  Widget _pageFor(Feature f) {
    switch (f.title) {
      case 'Application Status':
        return const StatusPage();
      case 'Beneficiary Search':
        return const SearchPage();
      default:
        return PlaceholderPage(title: f.title, icon: f.icon);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Operator-এর জন্য Report Generation থাকবে না
    final items = role == 'Admin'
        ? _all
        : _all.where((f) => f.title != 'Report Generation').toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('$role Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginPage()),
            ),
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: items.map((f) {
          return InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => _pageFor(f)),
            ),
            child: Card(
              color: f.color.shade50,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(f.icon, size: 44, color: f.color),
                  const SizedBox(height: 10),
                  Text(f.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ---------------- Application Status ----------------
class StatusPage extends StatelessWidget {
  const StatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    const data = [
      ['APP-001', 'Income Certificate', 'Approved'],
      ['APP-002', 'Residential Certificate', 'Pending'],
      ['APP-003', 'Caste Certificate', 'In Review'],
      ['APP-004', 'Trade License', 'Rejected'],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Application Status')),
      body: ListView(
        children: data
            .map((d) => ListTile(
                  leading: const Icon(Icons.description),
                  title: Text(d[1]),
                  subtitle: Text(d[0]),
                  trailing: Chip(label: Text(d[2])),
                ))
            .toList(),
      ),
    );
  }
}

// ---------------- Beneficiary Search ----------------
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _all = const [
    'Rahim Sheikh - Old Age Pension',
    'Sumita Das - Widow Pension',
    'Anil Mondal - Lakshmir Bhandar',
    'Rina Bibi - Kanyashree',
    'Kartik Bauri - Swasthya Sathi',
  ];
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final result =
        _all.where((e) => e.toLowerCase().contains(_q.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Beneficiary Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (v) => setState(() => _q = v),
              decoration: const InputDecoration(
                labelText: 'নাম লিখে খুঁজুন',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              children: result
                  .map((e) => ListTile(
                        leading: const Icon(Icons.person),
                        title: Text(e),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- Placeholder ----------------
class PlaceholderPage extends StatelessWidget {
  final String title;
  final IconData icon;
  const PlaceholderPage({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: Colors.indigo),
            const SizedBox(height: 16),
            Text(title,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('এই ফিচার পরের ভার্সনে আসছে'),
          ],
        ),
      ),
    );
  }
}
