import 'dart:async';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Tema cyberpunk: gelap + aksen neon
    const neonPink = Color(0xFFFF2D95);
    const neonBlue = Color(0xFF00E5FF);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CyberKomik - Penampil Komik',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B0F1A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF071022),
          elevation: 2,
          titleTextStyle: TextStyle(
            color: neonBlue,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: neonPink),
        ),
        colorScheme: const ColorScheme.dark().copyWith(
          primary: neonBlue,
          secondary: neonPink,
        ),
        textTheme: ThemeData.dark().textTheme.apply(
          bodyColor: Colors.white70,
          displayColor: Colors.white70,
        ),
      ),
      home: const ComicHomePage(),
    );
  }
}

class ComicHomePage extends StatefulWidget {
  const ComicHomePage({super.key});

  @override
  State<ComicHomePage> createState() => _ComicHomePageState();
}

class _ComicHomePageState extends State<ComicHomePage> {
  final List<String> _comicPages = const [
    'https://tse3.mm.bing.net/th/id/OIP.4ao1__Y6jld7Q41uKujXhwHaEK?rs=1&pid=ImgDetMain&o=7&rm=3',
    'https://static1.srcdn.com/wordpress/wp-content/uploads/2023/11/one-piece-key-art-for-the-upcoming-arc-v0-8bpzk90ddl2c1.jpg',
    'https://static1.cbrimages.com/wordpress/wp-content/uploads/2020/04/Featured-Image-One-Piece-Stampede-Cropped.jpg',
    'https://areajugones.sport.es/wp-content/uploads/2019/09/OnePiecePoster.jpg',
  ];

  int _current = 0;
  final CarouselSliderController _carouselController =
      CarouselSliderController();
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      final next = (_current + 1) % _comicPages.length;
      _carouselController.animateToPage(
        next,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const neonPink = Color(0xFFFF2D95);
    const neonBlue = Color(0xFF00E5FF);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Komik Keren'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Added to favorites (belum diimplementasikan)'),
                  backgroundColor: neonPink,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            icon: const Icon(Icons.favorite),
            tooltip: 'Favorite',
          ),
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (c) => AlertDialog(
                  backgroundColor: const Color(0xFF071022),
                  title: const Row(
                    children: [
                      Icon(Icons.info_outline),
                      SizedBox(width: 8),
                      Text('Tentang'),
                    ],
                  ),
                  content: const Text(
                    'Komik GG.\n'
                    'Fitur: carousel otomatis, card info, indikator, dan styling container.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(c),
                      child: const Text('Tutup'),
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.info_outline),
            tooltip: 'Info',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
          child: Column(
            children: [
              // Judul halaman / header
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      neonBlue.withOpacity(0.14),
                      neonPink.withOpacity(0.08),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: neonBlue.withOpacity(0.18)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.menu_book_rounded, size: 36),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'One Piece',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Episode 01 · "Romance Dawn — Petualangan Luffy Dimulai"',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // simple badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: neonPink.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: neonPink.withOpacity(0.3)),
                      ),
                      child: const Text(
                        'FREE',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF071022),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.6),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                      border: Border.all(color: neonBlue.withOpacity(0.06)),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: CarouselSlider.builder(
                            carouselController: _carouselController,
                            itemCount: _comicPages.length,
                            itemBuilder: (context, index, realIdx) {
                              final url = _comicPages[index];
                              final active = index == _current;
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin: EdgeInsets.symmetric(
                                  vertical: active ? 8 : 18,
                                  horizontal: active ? 6 : 12,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  image: DecorationImage(
                                    image: NetworkImage(url),
                                    fit: BoxFit.cover,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(
                                        active ? 0.45 : 0.25,
                                      ),
                                      blurRadius: 14,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                // overlay neon caption
                                child: Align(
                                  alignment: Alignment.topLeft,
                                  child: Container(
                                    margin: const EdgeInsets.all(10),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.35),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      'Halaman ${index + 1}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                            options: CarouselOptions(
                              height: double.infinity,
                              viewportFraction: 1.0,
                              enlargeCenterPage: false,
                              autoPlay: true,
                              autoPlayInterval: const Duration(seconds: 4),
                              autoPlayAnimationDuration: const Duration(
                                milliseconds: 600,
                              ),
                              onPageChanged: (idx, reason) {
                                setState(() => _current = idx);
                              },
                            ),
                          ),
                        ),

                        // indikator dots custom
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: _comicPages.asMap().entries.map((e) {
                              final idx = e.key;
                              final active = idx == _current;
                              return GestureDetector(
                                onTap: () =>
                                    _carouselController.animateToPage(idx),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                  ),
                                  width: active ? 20 : 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: active
                                        ? neonPink
                                        : Colors.grey.shade600,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Card + ListTile (memenuhi tugas: Card & ListTile)
              Card(
                color: const Color(0xFF071022),
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: EdgeInsets.zero,
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      gradient: LinearGradient(
                        colors: [
                          neonBlue.withOpacity(0.9),
                          neonPink.withOpacity(0.9),
                        ],
                      ),
                    ),
                    child: const Icon(Icons.flash_on, color: Colors.black),
                  ),
                  title: const Text(
                    'Deskripsi Episode',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text(
                    'One Piece — Episode 01: "". '
                    'Sebuah kisah Petualangan Bajak Laut.\n'
                    'tekan tombol.',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.share),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Share feature belum diimplementasikan',
                          ),
                          backgroundColor: neonBlue,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 6),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _carouselController.animateToPage(0),
        tooltip: 'Kembali ke halaman 1',
        child: const Icon(Icons.first_page),
      ),
    );
  }
}
