import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/college_post.dart';
import '../services/college_api.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  late Future<List<CollegePost>> _notices;

  static const _portalStudent = 'https://ssmv-cloud.in/StudentPortal/Login.aspx';
  static const _portalStaff = 'https://ssmv-cloud.in/Login.aspx?redirecturl=College&type=S';
  static const _portalAlumni = 'https://ssmv-cloud.in/alumni/alumnilogin.aspx';

  @override
  void initState() {
    super.initState();
    _notices = CollegeApi.fetchNotices();
  }

  Future<void> _open(String value) async {
    final uri = Uri.parse(value);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication) && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('লিংকটি খোলা যাচ্ছে না।')));
    }
  }

  Widget _home() => RefreshIndicator(
    onRefresh: () async { setState(() => _notices = CollegeApi.fetchNotices()); await _notices; },
    child: ListView(padding: const EdgeInsets.all(16), children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: const Color(0xFF12345A), borderRadius: BorderRadius.circular(18)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('SUKUMAR SENGUPTA MAHAVIDYALAYA', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Keshpur, Paschim Medinipur, West Bengal', style: TextStyle(color: Colors.white70)),
          SizedBox(height: 12),
          Text('Welcome to SSMV', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w600)),
        ]),
      ),
      const SizedBox(height: 18),
      const Text('Quick Access', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, childAspectRatio: 2.4, mainAxisSpacing: 10, crossAxisSpacing: 10, children: [
        _quick('Student Login', Icons.school, () => _open(_portalStudent)),
        _quick('Staff Login', Icons.person, () => _open(_portalStaff)),
        _quick('Alumni Login', Icons.groups, () => _open(_portalAlumni)),
        _quick('College Website', Icons.language, () => _open(CollegeApi.baseUrl)),
      ]),
      const SizedBox(height: 20),
      const Text('Latest Notices', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      _noticeList(),
    ]),
  );

  Widget _quick(String label, IconData icon, VoidCallback action) => Card(
    child: InkWell(onTap: action, borderRadius: BorderRadius.circular(12), child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(children: [Icon(icon, color: const Color(0xFF12345A)), const SizedBox(width: 8), Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))) ]),
    )),
  );

  Widget _noticeList() => FutureBuilder<List<CollegePost>>(
    future: _notices,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) return const Padding(padding: EdgeInsets.all(20), child: Center(child: CircularProgressIndicator()));
      if (snapshot.hasError) return Card(child: Padding(padding: const EdgeInsets.all(14), child: Text('নোটিশ লোড করা যায়নি। ওয়েবসাইটে নোটিশ দেখতে এখানে চাপুন।', textAlign: TextAlign.center)));
      final items = snapshot.data ?? [];
      if (items.isEmpty) return const Text('এই মুহূর্তে কোনো নোটিশ পাওয়া যায়নি।');
      return Column(children: items.map((post) => Card(
        child: ListTile(
          leading: const Icon(Icons.campaign_outlined),
          title: Text(post.title.isEmpty ? 'Notice' : post.title, maxLines: 2, overflow: TextOverflow.ellipsis),
          subtitle: post.date == null ? null : Text('${post.date!.day}/${post.date!.month}/${post.date!.year}'),
          trailing: const Icon(Icons.open_in_new),
          onTap: () => _open(post.link),
        ),
      )).toList());
    },
  );

  Widget _simplePage(String title, List<(String, IconData, String)> links) => ListView(padding: const EdgeInsets.all(16), children: [
    Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12),
    ...links.map((item) => Card(child: ListTile(leading: Icon(item.$2), title: Text(item.$1), trailing: const Icon(Icons.open_in_new), onTap: () => _open(item.$3)))),
  ]);

  @override
  Widget build(BuildContext context) {
    final pages = [
      _home(),
      _simplePage('Departments', [('College Website – Departments', Icons.account_balance, '${CollegeApi.baseUrl}/departments/')]),
      _simplePage('Gallery', [('College Gallery', Icons.photo_library, '${CollegeApi.baseUrl}/gallery/')]),
      _simplePage('More', [
        ('Student Login', Icons.school, _portalStudent),
        ('Staff Login', Icons.person, _portalStaff),
        ('Alumni Login', Icons.groups, _portalAlumni),
        ('Downloads', Icons.download, '${CollegeApi.baseUrl}/downloads/'),
        ('Contact', Icons.contact_phone, '${CollegeApi.baseUrl}/contact/'),
        ('Vidyasagar University', Icons.account_balance, 'https://www.vidyasagar.ac.in/'),
      ]),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('SSMV'), actions: [IconButton(onPressed: () => _open(CollegeApi.baseUrl), icon: const Icon(Icons.language), tooltip: 'College Website')]),
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(selectedIndex: _index, onDestinationSelected: (value) => setState(() => _index = value), destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.account_balance_outlined), label: 'Departments'),
        NavigationDestination(icon: Icon(Icons.photo_library_outlined), label: 'Gallery'),
        NavigationDestination(icon: Icon(Icons.menu), label: 'More'),
      ]),
    );
  }
}
