import 'package:flutter/material.dart';

void main() => runApp(const BattleArenaApp());

class BattleArenaApp extends StatelessWidget {
  const BattleArenaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Battle Arena',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B5CF6),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0B1020),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class Tournament {
  final String title;
  final String game;
  final String mode;
  final String time;
  final int slots;
  final String entry;
  const Tournament({
    required this.title,
    required this.game,
    required this.mode,
    required this.time,
    required this.slots,
    required this.entry,
  });
}

const tournaments = [
  Tournament(
    title: 'Evening Clash',
    game: 'Free Fire',
    mode: 'Squad • Battle Royale',
    time: 'Today • 7:00 PM',
    slots: 48,
    entry: 'FREE',
  ),
  Tournament(
    title: 'COD Mobile Showdown',
    game: 'Call of Duty Mobile',
    mode: 'Team Deathmatch • 5v5',
    time: 'Tomorrow • 6:30 PM',
    slots: 20,
    entry: 'FREE',
  ),
  Tournament(
    title: 'Solo Survival',
    game: 'Free Fire',
    mode: 'Solo • Battle Royale',
    time: 'Tomorrow • 8:00 PM',
    slots: 32,
    entry: 'FREE',
  ),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedGame = 'All Games';
  int pageIndex = 0;
  final Set<String> joined = {};

  List<Tournament> get visibleTournaments => tournaments.where((t) {
    return selectedGame == 'All Games' || t.game == selectedGame;
  }).toList();

  void join(Tournament tournament) {
    setState(() => joined.add(tournament.title));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('You joined ${tournament.title}! (Demo registration)'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const Row(
          children: [
            Icon(Icons.sports_esports, color: Color(0xFFA78BFA)),
            SizedBox(width: 9),
            Text('BATTLE ARENA', style: TextStyle(
              fontWeight: FontWeight.w900, letterSpacing: 1.2,
            )),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Profile',
            onPressed: () => setState(() => pageIndex = 2),
            icon: const CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFF312E81),
              child: Icon(Icons.person, size: 19),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(
        index: pageIndex,
        children: [
          _homeContent(),
          _leaderboard(),
          _profile(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: pageIndex,
        onDestinationSelected: (i) => setState(() => pageIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.emoji_events_outlined), selectedIcon: Icon(Icons.emoji_events), label: 'Leaderboard'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _homeContent() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color(0xFF4338CA), Color(0xFF7C3AED), Color(0xFFBE185D)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('READY. SET. BATTLE.', style: TextStyle(
                fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.8,
                color: Color(0xFFE9D5FF),
              )),
              SizedBox(height: 10),
              Text('Your next match\nstarts here.', style: TextStyle(
                fontSize: 29, height: 1.12, fontWeight: FontWeight.w900,
              )),
              SizedBox(height: 12),
              Text('Join community tournaments and climb the leaderboard.',
                style: TextStyle(color: Colors.white70, fontSize: 13)),
              SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.shield, size: 17),
                  SizedBox(width: 6),
                  Text('FREE TO JOIN', style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 1,
                  )),
                ],
              )
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text('CHOOSE YOUR GAME', style: TextStyle(
          fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 1.1,
        )),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _gameChip('All Games'),
            _gameChip('Free Fire'),
            _gameChip('Call of Duty Mobile'),
          ],
        ),
        const SizedBox(height: 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('UPCOMING TOURNAMENTS', style: TextStyle(
              fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 1,
            )),
            Text('${visibleTournaments.length} events',
              style: const TextStyle(color: Colors.white54, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 12),
        ...visibleTournaments.map(_tournamentCard),
        const SizedBox(height: 12),
        const Text(
          'Demo build: tournament times, slots and registrations are sample data. '
          'No real payment or prize distribution is enabled.',
          style: TextStyle(color: Colors.white38, fontSize: 11, height: 1.4),
        ),
      ],
    );
  }

  Widget _gameChip(String game) {
    final active = selectedGame == game;
    return ChoiceChip(
      label: Text(game),
      selected: active,
      onSelected: (_) => setState(() => selectedGame = game),
      selectedColor: const Color(0xFF6D28D9),
      backgroundColor: const Color(0xFF171F33),
      side: BorderSide(color: active ? const Color(0xFFA78BFA) : Colors.white12),
      labelStyle: TextStyle(
        color: active ? Colors.white : Colors.white70,
        fontWeight: FontWeight.w600,
        fontSize: 12,
      ),
    );
  }

  Widget _tournamentCard(Tournament t) {
    final hasJoined = joined.contains(t.title);
    final isCod = t.game == 'Call of Duty Mobile';
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF151D30),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 44, width: 44,
                decoration: BoxDecoration(
                  color: isCod ? const Color(0xFF164E63) : const Color(0xFF581C87),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(isCod ? Icons.military_tech : Icons.local_fire_department,
                  color: isCod ? const Color(0xFF67E8F9) : const Color(0xFFE9D5FF)),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 3),
                  Text(t.game, style: const TextStyle(color: Colors.white54, fontSize: 11)),
                ],
              )),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF14532D),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(t.entry, style: const TextStyle(
                  color: Color(0xFF86EFAC), fontSize: 10, fontWeight: FontWeight.w900,
                )),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              _info(Icons.groups_outlined, t.mode),
              const SizedBox(width: 14),
              _info(Icons.schedule, t.time),
            ],
          ),
          const SizedBox(height: 13),
          Row(
            children: [
              Text('${t.slots} slots', style: const TextStyle(color: Colors.white54, fontSize: 11)),
              const Spacer(),
              FilledButton(
                onPressed: hasJoined ? null : () => join(t),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF7C3AED),
                  disabledBackgroundColor: const Color(0xFF334155),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                ),
                child: Text(hasJoined ? 'Joined' : 'Join Tournament'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _info(IconData icon, String text) => Expanded(
    child: Row(children: [
      Icon(icon, size: 14, color: const Color(0xFFA78BFA)),
      const SizedBox(width: 5),
      Expanded(child: Text(text, overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Colors.white60, fontSize: 10))),
    ]),
  );

  Widget _leaderboard() {
    final names = ['ShadowX', 'ProHunter', 'NightWolf', 'ApexKing', 'Rogue'];
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('LEADERBOARD', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Sample rankings for the demo version', style: TextStyle(color: Colors.white54)),
        const SizedBox(height: 20),
        ...List.generate(names.length, (i) => ListTile(
          leading: CircleAvatar(
            backgroundColor: const Color(0xFF312E81),
            child: Text('${i + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          title: Text(names[i], style: const TextStyle(fontWeight: FontWeight.w600)),
          trailing: Text('${1200 - i * 125} pts', style: const TextStyle(color: Color(0xFFC4B5FD))),
        )),
      ],
    );
  }

  Widget _profile() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const CircleAvatar(
          radius: 38,
          backgroundColor: Color(0xFF312E81),
          child: Icon(Icons.person, size: 42),
        ),
        const SizedBox(height: 14),
        const Center(child: Text('Guest Player', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold))),
        const Center(child: Text('Sign-in will be added in the next version', style: TextStyle(color: Colors.white54, fontSize: 12))),
        const SizedBox(height: 25),
        Card(
          color: const Color(0xFF151D30),
          child: Column(children: const [
            ListTile(leading: Icon(Icons.sports_esports), title: Text('Game IDs'), subtitle: Text('Not connected')),
            Divider(height: 1, color: Colors.white10),
            ListTile(leading: Icon(Icons.event_available), title: Text('My tournaments'), subtitle: Text('Demo registrations stay on this device')),
            Divider(height: 1, color: Colors.white10),
            ListTile(leading: Icon(Icons.support_agent), title: Text('Help & support')),
          ]),
        ),
      ],
    );
  }
}
