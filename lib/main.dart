import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perfil / Configurações',
      theme: ThemeData(
        primaryColor: const Color(0xFF146C43),
        scaffoldBackgroundColor: const Color(0xFFFFF7F5),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0; // 0 = Perfil, 1 = Configurações
  final Color primary = const Color(0xFF146C43);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _currentIndex == 0 ? 'Perfil' : 'Configurações',
          style: const TextStyle(fontSize: 20),
        ),
        backgroundColor: primary,
        centerTitle: false,
        actions: _currentIndex == 0
            ? const [
                Padding(
                  padding: EdgeInsets.only(right: 16.0),
                  child: Icon(Icons.more_horiz, size: 24),
                ),
              ]
            : null,
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          ProfilePage(), // now returns only content
          SettingsPage(), // now returns only content
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: primary,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Configurações',
          ),
        ],
      ),
    );
  }
}

// ProfilePage now provides only the page body (no Scaffold/bottom nav)
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = const Color(0xFF146C43);
    final lightGreen = const Color(0xFFE8F5E9);

    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 18),
          Center(
            child: Column(
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: lightGreen,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(Icons.person, color: primary, size: 36),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Ana Souza',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.circle, size: 10, color: Color(0xFF146C43)),
                    SizedBox(width: 6),
                    Text(
                      'Desenvolvedora Flutter',
                      style: TextStyle(fontSize: 14, color: Color(0xFF757575)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _StatCard(
                  icon: Icons.article,
                  label: 'Posts',
                  value: '128',
                  primary: primary,
                ),
                _StatCard(
                  icon: Icons.group,
                  label: 'Seguidores',
                  value: '389',
                  primary: primary,
                ),
                _StatCard(
                  icon: Icons.person_add,
                  label: 'Seguindo',
                  value: '56',
                  primary: primary,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit, color: Color(0xFF146C43)),
                  label: const Text(
                    'Editar Perfil',
                    style: TextStyle(color: Color(0xFF146C43)),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: BorderSide(color: Colors.grey.shade200),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share, color: Colors.white),
                  label: const Text('Compartilhar Perfil'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color primary;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6.0),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: primary, size: 28),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Color(0xFF757575)),
            ),
          ],
        ),
      ),
    );
  }
}

//aushiu
//teste
// SettingsPage now provides only the page body (no Scaffold/bottom nav)
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primary = const Color(0xFF146C43);

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          _OptionCard(
            icon: Icons.notifications,
            title: 'Notificações',
            subtitle: 'Gerencie seus alertas',
            highlight: true,
            primary: primary,
          ),
          const SizedBox(height: 12),
          _OptionCard(
            icon: Icons.lock,
            title: 'Privacidade e segurança',
            subtitle: null,
            primary: primary,
          ),
          const SizedBox(height: 12),
          _OptionCard(
            icon: Icons.help_outline,
            title: 'Ajuda e suporte',
            subtitle: null,
            primary: primary,
          ),
          const SizedBox(height: 18),
          _PremiumCard(primary: primary),
          const SizedBox(height: 28),
          Spacer(),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.brown.shade200),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
                backgroundColor: Colors.white,
              ),
              child: const Text(
                'Sair da conta',
                style: TextStyle(color: Colors.brown),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final bool highlight;
  final Color primary;

  const _OptionCard({
    required this.icon,
    required this.title,
    this.subtitle,
    this.highlight = false,
    required this.primary,
  });

  @override
  Widget build(BuildContext context) {
    final bg = highlight ? const Color(0xFFEFF7EF) : Colors.white;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFECECEC)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: highlight ? Colors.white : const Color(0xFFF5F5F5),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: highlight ? primary : Colors.black54),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: const TextStyle(
                      color: Color(0xFF9E9E9E),
                      fontSize: 13,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Color(0xFFBDBDBD)),
        ],
      ),
    );
  }
}

class _PremiumCard extends StatelessWidget {
  final Color primary;
  const _PremiumCard({required this.primary});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFECECEC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.workspace_premium, color: Color(0xFF146C43)),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Plano Premium',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Ativo',
                  style: TextStyle(color: Color(0xFF146C43), fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Armazenamento utilizado',
            style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _SmallStat(
                  title: '3',
                  subtitle: 'Dispositivos',
                  icon: Icons.devices,
                  primary: primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _SmallStat(
                  title: '12 dias',
                  subtitle: 'Expira em',
                  icon: Icons.calendar_today,
                  primary: primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SmallStat extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color primary;

  const _SmallStat({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(icon, color: primary, size: 20),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12),
          ),
        ],
      ),
    );
  }
}
