import 'package:flutter/material.dart';

void main() => runApp(const BidhanApp());

// ---------------- Shared data ----------------
class CertApplication {
  final String id;
  final String type;
  final String name;
  final String father;
  final String village;
  final String mobile;
  String status;
  CertApplication({
    required this.id,
    required this.type,
    required this.name,
    required this.father,
    required this.village,
    required this.mobile,
    this.status = 'Pending',
  });
}

final List<CertApplication> certApplications = [];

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
