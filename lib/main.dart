import 'package:flutter/material.dart';

void main() => runApp(const BidhanApp());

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
                const Text('Version V1.3 Demo',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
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
      case 'Certificate Services':
        return const CertificateListPage();
      default:
        return PlaceholderPage(title: f.title, icon: f.icon);
    }
  }

  @override
  Widget build(BuildContext context) {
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

class StatusPage extends StatefulWidget {
  const StatusPage({super.key});

  @override
  State<StatusPage> createState() => _StatusPageState();
}

class _StatusPageState extends State<StatusPage> {
  @override
  Widget build(BuildContext context) {
    const sample = [
      ['APP-001', 'Income Certificate', 'Approved'],
      ['APP-002', 'Residential Certificate', 'Pending'],
      ['APP-003', 'Caste Certificate', 'In Review'],
      ['APP-004', 'Trade License', 'Rejected'],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Application Status')),
      body: ListView(
        children: [
          if (certApplications.isNotEmpty)
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text('নতুন আবেদন',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ...certApplications.map((a) => ListTile(
                leading: const Icon(Icons.description, color: Colo
                                    class CertificateListPage extends StatelessWidget {
  const CertificateListPage({super.key});

  static const List<List<dynamic>> _certs = [
    ['Income Certificate', 'আয়ের শংসাপত্র', Icons.currency_rupee],
    ['Residential Certificate', 'বাসিন্দা শংসাপত্র', Icons.home],
    ['Caste Certificate', 'জাতি শংসাপত্র', Icons.groups],
    ['Birth Certificate', 'জন্ম শংসাপত্র', Icons.child_care],
    ['Death Certificate', 'মৃত্যু শংসাপত্র', Icons.sentiment_neutral],
    ['Family Certificate', 'পারিবারিক শংসাপত্র', Icons.family_restroom],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Certificate Services')),
      body: ListView(
        children: _certs
            .map((c) => Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Icon(c[2] as IconData, color: Colors.orange),
                    title: Text(c[0] as String),
                    subtitle: Text(c[1] as String),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            CertificateFormPage(type: c[0] as String),
                      ),
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }
}

class CertificateFormPage extends StatefulWidget {
  final String type;
  const CertificateFormPage({super.key, required this.type});

  @override
  State<CertificateFormPage> createState() => _CertificateFormPageState();
}

class _CertificateFormPageState extends State<CertificateFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _father = TextEditingController();
  final _village = TextEditingController(text: 'Jajigram');
  final _mobile = TextEditingController();

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final id =
        'APP-${(certApplications.length + 5).toString().padLeft(3, '0')}';
    certApplications.add(CertApplication(
      id: id,
      type: widget.type,
      name: _name.text.trim(),
      father: _father.text.trim(),
      village: _village.text.trim(),
      mobile: _mobile.text.trim(),
    ));

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
        title: const Text('আবেদন জমা হয়েছে'),
        content: Text(
            'আবেদন নম্বর: $id\n${widget.type}\nআবেদনকারী: ${_name.text.trim()}'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('ঠিক আছে'),
          ),
        ],
      ),
    );
  }

  Widget _field(TextEditingController c, String label, IconData icon,
      {TextInputType? type, String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: c,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
        validator: validator ??
            (v) => (v == null || v.trim().isEmpty) ? 'এই ঘর পূরণ করুন' : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.type)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _field(_name, 'আবেদনকারীর নাম', Icons.person),
              _field(_father, 'পিতা / স্বামীর নাম', Icons.person_outline),
              _field(_village, 'গ্রাম', Icons.location_on),
              _field(
                _mobile,
                'মোবাইল নম্বর',
                Icons.phone,
                type: TextInputType.phone,
                validator: (v) {
                  final t = (v ?? '').trim();
                  if (t.length != 10) return '১০ অঙ্কের মোবাইল নম্বর দিন';
                  return null;
                },
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: _submit,
                  child: const Text('আবেদন জমা দিন'),
                ),
              ),
            ],
