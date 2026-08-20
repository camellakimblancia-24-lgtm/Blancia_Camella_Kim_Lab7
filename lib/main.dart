import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Playlist',
      debugShowCheckedModeBanner: false,
      home: const PlaylistScreen(),
    );
  }
}

class Song {
  const Song({
    required this.title,
    required this.artist,
    required this.duration,
  });

  final String title;
  final String artist;
  final int duration;
}

class PlaylistScreen extends StatelessWidget {
  const PlaylistScreen({super.key});

  static const List<Song> songs = [
    Song(title: 'Shape Of You', artist: 'Ed Sheeran', duration: 334),
    Song(title: 'Let It Happen', artist: 'Tame Impala', duration: 408),
    Song(title: 'Renegades', artist: 'X Ambassadors', duration: 334),
    Song(title: 'My House', artist: 'Flo Rida', duration: 408),
    Song(title: 'Eye Of The Tiger', artist: 'Survivor', duration: 334),
    Song(title: 'Sunset Drive', artist: 'Unknown', duration: 272),
    Song(title: 'Strategy (feat. Megan Thee Stallion)', artist: 'Unknown', duration: 245),
    Song(title: 'Upuan by GloC-9', artist: 'GloC-9', duration: 299),
    Song(title: 'Kumilos (feat. Higit Sa Pag-Ibig, The Musical)', artist: 'Unknown', duration: 332),
    Song(title: 'Ain’t In LA by ADELA', artist: 'ADELA', duration: 255),
    Song(title: 'Pagsubok by Ben&Ben', artist: 'Ben&Ben', duration: 281),
    Song(title: 'Tala by Sarah Geronimo', artist: 'Sarah Geronimo', duration: 301),
    Song(title: 'Buwan by Juan Karlos', artist: 'Juan Karlos', duration: 287),
    Song(title: 'Ikaw by Yeng Constantino', artist: 'Yeng Constantino', duration: 268),
    Song(title: 'Nadarang by Shanti Dope', artist: 'Shanti Dope', duration: 243),
    Song(title: 'Sunflower by Rex Orange County', artist: 'Rex Orange County', duration: 291),
    Song(title: 'Blinding Lights by The Weeknd', artist: 'The Weeknd', duration: 204),
    Song(title: 'Levitating by Dua Lipa', artist: 'Dua Lipa', duration: 203),
    Song(title: 'Peaches by Justin Bieber', artist: 'Justin Bieber', duration: 198),
    Song(title: 'Good 4 U by Olivia Rodrigo', artist: 'Olivia Rodrigo', duration: 178),
    Song(title: 'Sunflower by Post Malone', artist: 'Post Malone', duration: 158),
    Song(title: 'Watermelon Sugar by Harry Styles', artist: 'Harry Styles', duration: 174),
    Song(title: 'drivers license by Olivia Rodrigo', artist: 'Olivia Rodrigo', duration: 242),
    Song(title: 'Stay by The Kid LAROI & Justin Bieber', artist: 'The Kid LAROI & Justin Bieber', duration: 141),
    Song(title: 'Bad Habits by Ed Sheeran', artist: 'Ed Sheeran', duration: 231),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDEDED),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    color: Colors.black87,
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Playlist',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.menu_rounded),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    color: Colors.black87,
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Color(0xFFF5A3C8), Color(0xFFF0B7D4)],
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      color: const Color(0xFF3D2A2B),
                    ),
                    child: const Icon(
                      Icons.music_note,
                      color: Colors.white,
                      size: 38,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Workout Music',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '25 Track',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ListView.separated(
                  itemCount: songs.length,
                  separatorBuilder: (_, _) => const Divider(
                    height: 1,
                    thickness: 1,
                    indent: 16,
                    endIndent: 16,
                    color: Color(0xFFF0F0F0),
                  ),
                  itemBuilder: (context, index) {
                    final song = songs[index];
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NowPlayingScreen(
                              songTitle: song.title,
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 22,
                              child: Text(
                                '${index + 1}',
                                style: const TextStyle(
                                  color: Colors.black54,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEFE7FF),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.play_arrow_rounded,
                                size: 18,
                                color: Color(0xFF4D3C87),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    song.title,
                                    style: const TextStyle(
                                      color: Colors.black87,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'By ${song.artist}',
                                    style: const TextStyle(
                                      color: Colors.black54,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Text(
                              '${song.duration ~/ 60}:${(song.duration % 60).toString().padLeft(2, '0')}',
                              style: const TextStyle(
                                color: Colors.black54,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NowPlayingScreen extends StatelessWidget {
  const NowPlayingScreen({
    super.key,
    required this.songTitle,
  });

  final String songTitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2E7EA),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back_ios_new_rounded),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          color: Colors.black87,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Now Playing',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.menu_rounded),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          color: Colors.black87,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    width: 260,
                    height: 260,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFF5C9D9), Color(0xFFB8D5D2)],
                      ),
                    ),
                    child: Center(
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF7D9EA8), Color(0xFF4C4A76)],
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.music_note,
                            size: 82,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    'Playing: $songTitle',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        const Text(
                          '1:04',
                          style: TextStyle(color: Colors.black54, fontSize: 12),
                        ),
                        Expanded(
                          child: Container(
                            height: 4,
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              color: const Color(0xFF8E7FB6),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        const Text(
                          '4:58',
                          style: TextStyle(color: Colors.black54, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.skip_previous_rounded, size: 34, color: Colors.black87),
                      SizedBox(width: 26),
                      Icon(Icons.play_arrow_rounded, size: 52, color: Colors.black87),
                      SizedBox(width: 26),
                      Icon(Icons.skip_next_rounded, size: 34, color: Colors.black87),
                    ],
                  ),
                  const SizedBox(height: 36),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD9D2F1),
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),
                    ),
                    child: const Text(
                      'Stop and Go Back',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

