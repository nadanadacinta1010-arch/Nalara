import 'package:flutter/material.dart';

void main() {
  runApp(const NalaraApp());
}

class NalaraApp extends StatelessWidget {
  const NalaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nalara',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4A5D4E),
          primary: const Color(0xFF4A5D4E),
          secondary: const Color(0xFF6B7E6F),
          surface: const Color(0xFFF7FAF8),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7FAF8),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF4A5D4E),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _nameCtrl = TextEditingController(text: 'Abian');
  final _emailCtrl = TextEditingController(text: 'user@nalara.id');
  final _passCtrl = TextEditingController(text: '123456');
  bool _isRegister = false;

  void _submit() {
    if (_emailCtrl.text.isEmpty || _passCtrl.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi email valid & password min. 6 karakter')),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => MainNavigation(
          userName: _nameCtrl.text.isEmpty ? 'Teman Nalara' : _nameCtrl.text,
        ),
      ),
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
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4A5D4E),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.spa_rounded, size: 54, color: Colors.white),
                      SizedBox(height: 8),
                      Text(
                        'NALARA',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        'A place where you can be heard.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFFDCE7DF),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                if (_isRegister) ...[
                  TextField(
                    controller: _nameCtrl,
                    decoration: InputDecoration(
                      labelText: 'Nama Panggilan',
                      filled: true,
                      fillColor: const Color(0xFFEEF3EF),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                TextField(
                  controller: _emailCtrl,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    filled: true,
                    fillColor: const Color(0xFFEEF3EF),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _passCtrl,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Kata Sandi',
                    filled: true,
                    fillColor: const Color(0xFFEEF3EF),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: FilledButton(
                    onPressed: _submit,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF4A5D4E),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      _isRegister ? 'Daftar Akun Baru' : 'Masuk ke Nalara',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() => _isRegister = !_isRegister),
                  child: Text(
                    _isRegister
                        ? 'Sudah punya akun? Masuk'
                        : 'Belum punya akun? Daftar sekarang',
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MainNavigation extends StatefulWidget {
  final String userName;
  const MainNavigation({super.key, required this.userName});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _moodLogs = [
    {
      'mood': 'Tenang',
      'intensity': 4,
      'note': 'Selesai ngerjain tugas tepat waktu',
      'time': 'Hari ini, 09:30'
    },
  ];

  final List<Map<String, String>> _journals = [
    {
      'title': 'Langkah Kecil Hari Ini',
      'content':
          'Hari ini lumayan padat, tapi aku bersyukur masih bisa meluangkan waktu untuk istirahat sebentar.',
      'date': '12 Des 2026'
    },
  ];

  void _addMood(String mood, int intensity, String note) {
    setState(() {
      _moodLogs.insert(0, {
        'mood': mood,
        'intensity': intensity,
        'note': note,
        'time': 'Baru saja'
      });
    });
  }

  void _saveJournal(String title, String content, {int? editIndex}) {
    setState(() {
      if (editIndex != null) {
        _journals[editIndex] = {
          'title': title,
          'content': content,
          'date': 'Diedit baru saja'
        };
      } else {
        _journals.insert(0, {
          'title': title,
          'content': content,
          'date': 'Hari ini'
        });
      }
    });
  }

  void _deleteJournal(int index) {
    setState(() => _journals.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeTab(
        userName: widget.userName,
        onSaveMood: _addMood,
        onQuickJournal: () => setState(() => _selectedIndex = 1),
        onGoExplore: () => setState(() => _selectedIndex = 2),
      ),
      JournalMoodTab(
        moodLogs: _moodLogs,
        journals: _journals,
        onSaveJournal: _saveJournal,
        onDeleteJournal: _deleteJournal,
      ),
      const ExploreTab(),
      ProfileHelpTab(userName: widget.userName),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: const Color(0xFFEEF3EF),
        indicatorColor: const Color(0xFFDCE7DF),
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.book_outlined),
            selectedIcon: Icon(Icons.book),
            label: 'Journal',
          ),
          NavigationDestination(
            icon: Icon(Icons.spa_outlined),
            selectedIcon: Icon(Icons.spa),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class HomeTab extends StatefulWidget {
  final String userName;
  final Function(String, int, String) onSaveMood;
  final VoidCallback onQuickJournal;
  final VoidCallback onGoExplore;

  const HomeTab({
    super.key,
    required this.userName,
    required this.onSaveMood,
    required this.onQuickJournal,
    required this.onGoExplore,
  });

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String _selectedMood = 'Tenang';
  double _intensity = 3;
  final _moodNoteCtrl = TextEditingController();
  final _reflectionCtrl = TextEditingController();
  bool _reflectionSaved = false;

  final List<String> _moodOptions = [
    'Senang',
    'Tenang',
    'Biasa',
    'Sedih',
    'Cemas',
    'Lelah'
  ];

  void _openImHereModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFFF7FAF8),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "I'm Here — Apa yang kamu butuhkan saat ini?",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2922),
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.edit_note, color: Color(0xFF4A5D4E)),
              title: const Text('Aku ingin bercerita'),
              subtitle: const Text('Tulis bebas di My Journal'),
              onTap: () {
                Navigator.pop(context);
                widget.onQuickJournal();
              },
            ),
            ListTile(
              leading: const Icon(Icons.air, color: Color(0xFF4A5D4E)),
              title: const Text('Aku ingin menenangkan pikiran'),
              subtitle: const Text('Buka panduan pernapasan Little Comfort'),
              onTap: () {
                Navigator.pop(context);
                widget.onGoExplore();
              },
            ),
            ListTile(
              leading:
                  const Icon(Icons.lightbulb_outline, color: Color(0xFF4A5D4E)),
              title: const Text('Aku belum tahu apa yang kurasakan'),
              subtitle: const Text(
                  'Coba tarik napas pelan & beri nilai emosimu 1-5 di Home'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Halo, ${widget.userName}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF4A5D4E),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "I'm Here",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Butuh ruang aman untuk bercerita atau menenangkan pikiran?',
                        style: TextStyle(color: Color(0xFFDCE7DF), fontSize: 13),
                      ),
                    ],
                  ),
                ),
                FilledButton(
                  onPressed: _openImHereModal,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF1F2922),
                  ),
                  child: const Text('Buka'),
                )
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: const Color(0xFFEEF3EF),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Mood Tracker Hari Ini',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: _moodOptions.map((m) {
                      return ChoiceChip(
                        label: Text(m),
                        selected: _selectedMood == m,
                        selectedColor: const Color(0xFF4A5D4E),
                        labelStyle: TextStyle(
                          color:
                              _selectedMood == m ? Colors.white : Colors.black87,
                        ),
                        onSelected: (_) => setState(() => _selectedMood = m),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 10),
                  Text('Intensitas Perasaan: ${_intensity.toInt()} / 5'),
                  Slider(
                    value: _intensity,
                    min: 1,
                    max: 5,
                    divisions: 4,
                    activeColor: const Color(0xFF4A5D4E),
                    onChanged: (v) => setState(() => _intensity = v),
                  ),
                  TextField(
                    controller: _moodNoteCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Catatan singkat (opsional)...',
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton(
                      onPressed: () {
                        widget.onSaveMood(
                          _selectedMood,
                          _intensity.toInt(),
                          _moodNoteCtrl.text,
                        );
                        _moodNoteCtrl.clear();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Suasana hati berhasil dicatat!'),
                          ),
                        );
                      },
                      child: const Text('Simpan Mood'),
                    ),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: const BorderSide(color: Color(0xFFDCE7DF)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daily Reflection',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '"Hal sederhana apa hari ini yang membuatmu merasa sedikit lebih lega?"',
                    style: TextStyle(fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _reflectionCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      hintText: 'Tulis jawaban refleksimu...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FilledButton.tonal(
                    onPressed: () {
                      if (_reflectionCtrl.text.isNotEmpty) {
                        setState(() => _reflectionSaved = true);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Refleksi harian tersimpan!'),
                          ),
                        );
                      }
                    },
                    child: Text(
                      _reflectionSaved ? 'Tersimpan ✓' : 'Simpan Refleksi',
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class JournalMoodTab extends StatelessWidget {
  final List<Map<String, dynamic>> moodLogs;
  final List<Map<String, String>> journals;
  final Function(String, String, {int? editIndex}) onSaveJournal;
  final Function(int) onDeleteJournal;

  const JournalMoodTab({
    super.key,
    required this.moodLogs,
    required this.journals,
    required this.onSaveJournal,
    required this.onDeleteJournal,
  });

  void _showJournalDialog(BuildContext context, {int? index}) {
    final titleCtrl =
        TextEditingController(text: index != null ? journals[index]['title'] : '');
    final contentCtrl = TextEditingController(
        text: index != null ? journals[index]['content'] : '');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(index == null ? 'Tulis Jurnal Baru' : 'Edit Jurnal'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Judul'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: contentCtrl,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Ceritamu...'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              if (titleCtrl.text.isNotEmpty && contentCtrl.text.isNotEmpty) {
                onSaveJournal(titleCtrl.text, contentCtrl.text, editIndex: index);
                Navigator.pop(context);
              }
            },
            child: const Text('Simpan'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Journal & Riwayat')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showJournalDialog(context),
        backgroundColor: const Color(0xFF4A5D4E),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Jurnal Baru'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Riwayat Suasana Hati',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...moodLogs.map(
            (log) => Card(
              color: const Color(0xFFEEF3EF),
              elevation: 0,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFF4A5D4E),
                  child: Text(
                    '${log['intensity']}',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text('${log['mood']} • ${log['time']}'),
                subtitle: Text(
                  log['note'].toString().isEmpty ? 'Tanpa catatan' : log['note'],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Catatan Pribadi (My Journal)',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...List.generate(journals.length, (i) {
            final item = journals[i];
            return Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Color(0xFFDCE7DF)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            item['title']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, size: 20),
                              onPressed: () =>
                                  _showJournalDialog(context, index: i),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                size: 20,
                                color: Colors.red,
                              ),
                              onPressed: () => onDeleteJournal(i),
                            ),
                          ],
                        )
                      ],
                    ),
                    Text(item['content']!),
                    const SizedBox(height: 6),
                    Text(
                      item['date']!,
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class ExploreTab extends StatefulWidget {
  const ExploreTab({super.key});

  @override
  State<ExploreTab> createState() => _ExploreTabState();
}

class _ExploreTabState extends State<ExploreTab> {
  String _breathPhase = 'Siap memulai latihan napas 4-7-8?';

  final List<Map<String, String>> _articles = [
    {
      'title': 'Mengenal Validasi Emosi Diri Sendiri',
      'category': 'Regulasi Emosi',
      'body':
          'Menerima perasaan sedih atau cemas tanpa menghakimi diri sendiri adalah langkah awal pemulihan mental.'
    },
    {
      'title': 'Mengatasi Kelelahan Akademik (Burnout)',
      'category': 'Manajemen Stres',
      'body':
          'Bagi tugas besar menjadi langkah kecil, terapkan jeda istirahat teratur, dan jaga kualitas tidur.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Psychology Space & Comfort')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFDCE7DF),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                const Text(
                  'Little Comfort: Teknik Napas 4-7-8',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  _breathPhase,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 15, color: Color(0xFF1F2922)),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    FilledButton(
                      onPressed: () => setState(() => _breathPhase =
                          'Tarik napas perlahan lewat hidung (4 detik)...'),
                      child: const Text('1. Tarik (4d)'),
                    ),
                    FilledButton(
                      onPressed: () => setState(() => _breathPhase =
                          'Tahan napas dengan lembut (7 detik)...'),
                      child: const Text('2. Tahan (7d)'),
                    ),
                    FilledButton(
                      onPressed: () => setState(() => _breathPhase =
                          'Hembuskan perlahan lewat mulut (8 detik)...'),
                      child: const Text('3. Hembus (8d)'),
                    ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Psychology Space (Edukasi)',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ..._articles.map(
            (art) => Card(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Color(0xFFDCE7DF)),
              ),
              child: ExpansionTile(
                title: Text(
                  art['title']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  art['category']!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF4A5D4E),
                  ),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(art['body']!),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileHelpTab extends StatelessWidget {
  final String userName;
  const ProfileHelpTab({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil & Bantuan Profesional')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0xFF4A5D4E),
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text(
              userName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Pengguna Aplikasi Nalara'),
          ),
          const Divider(height: 28),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF9EBEB),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFB83A3A)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.support_agent, color: Color(0xFFB83A3A)),
                    SizedBox(width: 8),
                    Text(
                      'Get Help — Bantuan Profesional',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7A2021),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  'Jika perasaanmu terasa terlalu berat untuk ditanggung sendiri, jangan ragu menghubungi tenaga profesional:',
                ),
                SizedBox(height: 10),
                Text(
                  '• Layanan SEJIWA Kemenkes: 119 ext. 8',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '• Halo Kemenkes: 1500-567',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '• Konseling Psikolog Puskesmas / Kampus terdekat',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Keluar dari Akun (Logout)'),
          )
        ],
      ),
    );
  }
}
