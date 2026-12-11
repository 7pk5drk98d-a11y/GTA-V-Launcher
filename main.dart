import 'package:flutter/material.dart';

void main() => runApp(const GtaFanHubApp());

const gold = Color(0xFFE7B936);
const bg = Color(0xFF101114);
const panel = Color(0xFF1B1D21);

class GtaFanHubApp extends StatelessWidget {
  const GtaFanHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GTA-V-Launcher',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(primary: gold, secondary: gold),
        useMaterial3: true,
      ),
      home: const HubHome(),
    );
  }
}

class HubHome extends StatefulWidget {
  const HubHome({super.key});

  @override
  State<HubHome> createState() => _HubHomeState();
}

class _HubHomeState extends State<HubHome> {
  int section = 0;
  int storyTab = 0;
  int onlineTab = 0;
  final Set<String> completed = <String>{};

  final storyTasks = const [
    'Continue the main story',
    'Complete a Strangers & Freaks mission',
    'Find a hidden collectible',
    'Visit the Los Santos customs / activity spot',
  ];
  final onlineTasks = const [
    'Check the current weekly bonuses',
    'Plan a heist with your crew',
    'Restock or source a business',
    'Complete a daily objective',
  ];

  void notice(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF30291B), bg, Color(0xFF08090B)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _header(),
              Expanded(
                child: Row(
                  children: [
                    _navigation(),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(18, 20, 18, 28),
                        child: _content(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        decoration: const BoxDecoration(
          color: Color(0xCC08090B),
          border: Border(bottom: BorderSide(color: Color(0x33E7B936))),
        ),
        child: Row(
          children: [
            const Icon(Icons.sports_esports, color: gold),
            const SizedBox(width: 10),
            const Expanded(
              child: Text('GTA-V-LAUNCHER',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.7,
                    fontSize: 14,
                  )),
            ),
            Text('MADE BY VENOM',
                style: TextStyle(
                    color: gold.withOpacity(.8),
                    fontSize: 9,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      );

  Widget _navigation() => Container(
        width: 58,
        color: const Color(0x99000000),
        child: Column(
          children: [
            _navIcon(Icons.home_rounded, 0, 'HOME'),
            _navIcon(Icons.movie_filter_outlined, 1, 'STORY'),
            _navIcon(Icons.public, 2, 'ONLINE'),
            _navIcon(Icons.tune, 3, 'SETTINGS'),
          ],
        ),
      );

  Widget _navIcon(IconData icon, int index, String tooltip) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: IconButton(
          tooltip: tooltip,
          onPressed: () => setState(() => section = index),
          icon: Icon(icon, color: section == index ? gold : Colors.white60),
        ),
      );

  Widget _content() {
    switch (section) {
      case 1:
        return _storyPage();
      case 2:
        return _onlinePage();
      case 3:
        return _settingsPage();
      default:
        return _homePage();
    }
  }

  Widget _eyebrow(String text) => Text(
        text.toUpperCase(),
        style: const TextStyle(
          color: gold,
          fontSize: 10,
          letterSpacing: 2.2,
          fontWeight: FontWeight.w900,
        ),
      );

  Widget _heroTitle(String title, String subtitle) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _eyebrow('Grand Theft Auto V • Fan companion'),
          const SizedBox(height: 10),
          Text(title,
              style: const TextStyle(
                  fontSize: 35, height: 1, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text(subtitle,
              style: const TextStyle(color: Colors.white70, height: 1.4)),
        ],
      );

  Widget _modeCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required String tag,
    required VoidCallback onTap,
  }) =>
      InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: panel,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0x44E7B936)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Icon(icon, color: gold, size: 26),
                const Spacer(),
                _eyebrow(tag),
              ]),
              const SizedBox(height: 22),
              Text(title,
                  style: const TextStyle(
                      fontSize: 23, fontWeight: FontWeight.w900)),
              const SizedBox(height: 6),
              Text(subtitle,
                  style: const TextStyle(color: Colors.white70, height: 1.4)),
              const SizedBox(height: 16),
              const Row(children: [
                Text('OPEN SECTION',
                    style: TextStyle(
                        color: gold,
                        fontSize: 10,
                        letterSpacing: 1.8,
                        fontWeight: FontWeight.bold)),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward, color: gold, size: 15),
              ]),
            ],
          ),
        ),
      );

  Widget _homePage() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _heroTitle('LOS SANTOS', 'Choose your side of the GTA V experience.'),
          const SizedBox(height: 24),
          _modeCard(
            title: 'STORY MODE',
            subtitle:
                'Follow the single-player journey, keep mission notes and track personal progress.',
            icon: Icons.theater_comedy,
            tag: 'SINGLE PLAYER',
            onTap: () => setState(() => section = 1),
          ),
          const SizedBox(height: 14),
          _modeCard(
            title: 'GTA ONLINE',
            subtitle:
                'Plan heists, track businesses, organise activities and keep a weekly checklist.',
            icon: Icons.groups_2_outlined,
            tag: 'ONLINE WORLD',
            onTap: () => setState(() => section = 2),
          ),
          const SizedBox(height: 18),
          _infoPanel(
            'PLAY GTA V',
            'This hub does not contain or run the game. Launch your owned copy on its platform, or connect using a compatible remote-play service.',
            Icons.play_circle_outline,
            action: 'HOW TO PLAY',
            onAction: () => notice(
                'Use your legitimate GTA V installation on a supported platform. iPhone gameplay needs a compatible remote-play setup.'),
          ),
        ],
      );

  Widget _storyPage() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _heroTitle('STORY MODE', 'Single-player progress and mission companion.'),
          const SizedBox(height: 18),
          _tabBar(['OVERVIEW', 'CHECKLIST'], storyTab,
              (v) => setState(() => storyTab = v)),
          const SizedBox(height: 16),
          if (storyTab == 0) ...[
            _infoPanel('THREE PROTAGONISTS',
                'Switch between Michael, Franklin and Trevor as you progress through the story.',
                Icons.people_alt_outlined),
            const SizedBox(height: 12),
            _infoPanel('MISSION JOURNAL',
                'Use this space to keep your own mission notes, favourite moments and next objectives.',
                Icons.menu_book_outlined),
            const SizedBox(height: 12),
            _infoPanel('100% COMPLETION',
                'Track story missions, hobbies, strangers and freaks, random events and collectibles.',
                Icons.military_tech_outlined),
          ] else
            _checklist(storyTasks, 'story'),
        ],
      );

  Widget _onlinePage() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _heroTitle('GTA ONLINE', 'Your multiplayer planning dashboard.'),
          const SizedBox(height: 18),
          _tabBar(['OVERVIEW', 'WEEKLY PLAN'], onlineTab,
              (v) => setState(() => onlineTab = v)),
          const SizedBox(height: 16),
          if (onlineTab == 0) ...[
            _infoPanel('HEISTS & CREW',
                'Plan a heist, note your crew roles and keep track of preparation tasks.',
                Icons.groups_outlined),
            const SizedBox(height: 12),
            _infoPanel('CAREER & BUSINESSES',
                'Keep personal notes for properties, businesses, vehicles and career goals.',
                Icons.business_center_outlined),
            const SizedBox(height: 12),
            _infoPanel('ACTIVITIES',
                'Organise races, adversary modes, missions and free-roam sessions.',
                Icons.flag_outlined),
          ] else
            _checklist(onlineTasks, 'online'),
        ],
      );

  Widget _tabBar(List<String> labels, int selected, ValueChanged<int> onTap) =>
      Row(
        children: List.generate(
          labels.length,
          (i) => Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: OutlinedButton(
                onPressed: () => onTap(i),
                style: OutlinedButton.styleFrom(
                  foregroundColor: selected == i ? gold : Colors.white70,
                  side: BorderSide(
                      color: selected == i ? gold : Colors.white24),
                ),
                child: Text(labels[i],
                    style: const TextStyle(
                        fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ),
      );

  Widget _checklist(List<String> tasks, String prefix) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _eyebrow('YOUR CHECKLIST'),
            const SizedBox(height: 10),
            ...tasks.map((task) {
              final key = '$prefix:$task';
              return CheckboxListTile(
                value: completed.contains(key),
                activeColor: gold,
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(task, style: const TextStyle(fontSize: 13)),
                onChanged: (value) => setState(() {
                  if (value == true) {
                    completed.add(key);
                  } else {
                    completed.remove(key);
                  }
                }),
              );
            }),
          ],
        ),
      );

  Widget _settingsPage() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _heroTitle('SETTINGS', 'Companion hub preferences.'),
          const SizedBox(height: 18),
          _infoPanel('DISPLAY',
              'This interface adapts to your phone or desktop browser size.',
              Icons.phone_iphone),
          const SizedBox(height: 12),
          _infoPanel('GAME CONNECTION',
              'No Rockstar account sign-in or game connection is collected by this prototype.',
              Icons.link_off),
          const SizedBox(height: 12),
          _infoPanel('FAN PROJECT',
              'Unofficial fan-made companion. Not affiliated with Rockstar Games.',
              Icons.info_outline),
        ],
      );

  Widget _infoPanel(String title, String body, IconData icon,
          {String? action, VoidCallback? onAction}) =>
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(icon, color: gold, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.1,
                        fontSize: 13)),
              ),
            ]),
            const SizedBox(height: 10),
            Text(body,
                style: const TextStyle(
                    color: Colors.white70, height: 1.45, fontSize: 12)),
            if (action != null) ...[
              const SizedBox(height: 12),
              OutlinedButton(
                  onPressed: onAction,
                  child: Text(action,
                      style: const TextStyle(
                          color: gold,
                          fontWeight: FontWeight.bold,
                          fontSize: 10))),
            ],
          ],
        ),
      );
}
