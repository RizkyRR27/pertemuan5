import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

// Fungsi utama untuk menjalankan aplikasi
void main() {
  runApp(const MyApp());
}

// Widget utama aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Lirik Lagu',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Halaman awal aplikasi adalah HomeScreen
      home: const HomeScreen(),
    );
  }
}

// Widget untuk halaman pertama (tampilan judul dan tombol)
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Teks judul lagu
            const Text(
              'Aku cinta kau dan dia \n maliq & d\'essentials',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, fontFamily: 'Arial'),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            // Tombol untuk pindah ke halaman lirik
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: const Text('klik disini'),
              onPressed: () {
                // Aksi ketika tombol ditekan: Pindah ke halaman lirik
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LyricsScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Widget untuk halaman kedua (tampilan lirik dan pemutar musik)
class LyricsScreen extends StatefulWidget {
  const LyricsScreen({super.key});

  @override
  State<LyricsScreen> createState() => _LyricsScreenState();
}

class _LyricsScreenState extends State<LyricsScreen> {
  // Membuat instance dari AudioPlayer
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    // Memulai musik saat halaman ini pertama kali dibuka
    // Pastikan Anda sudah meletakkan file lagu di dalam folder assets/audio/
    // dan nama filenya adalah song.mp3
    _playMusic();
  }

  void _playMusic() async {
    try {
      // Mengatur mode rilis agar resource dilepaskan saat audio selesai
      await _audioPlayer.setReleaseMode(ReleaseMode.loop);
      // Memainkan audio dari aset lokal
      await _audioPlayer.play(AssetSource('assets/audio/ackdd.mp3'));
      setState(() {
        _isPlaying = true;
      });
    } catch (e) {
      // Menampilkan error di konsol jika musik gagal diputar
      // Ini akan sangat membantu untuk mengetahui apa masalahnya
      if (kDebugMode) {
        print('Error playing music: $e');
      }
    } // masih belom bisa
  }

  @override
  void dispose() {
    // Menghentikan dan membersihkan resource audio player saat halaman ditutup
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const String songLyrics = """
Hancur hatiku mengenang dikau
Menjadi keping-keping setelah kau pergi
Tinggalkan kasih sayang yang pernah singgah antara kita
Masihkah ada sayang itu

Memang salahku yang tak pernah bisa
Meninggalkan dirinya 'tuk bersama kamu
Walau 'tuk terus bersama 'kan ada hati yang 'kan terluka
Dan ku tahu kau tak mau

Reff:
Sekali lagi maafkanlah
Karena ku cinta kau dan dia
Maafkanlah ku tak bisa
Tinggalkan dirinya

Mungkin tak mungkin 'tuk terus bersama
Jalani semua cinta yang tlah dijalani
Tapi bila itu yang
Kau pikir yang terbaik untukmu
Bahagiaku untuk dirimu

Simpan sisa sisa cerita cinta berdua
Walau tak tersisa cerita cinta berdua

Still love her in my mind
Still love her forever
...
""";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lirik dan Musik'),
        // Tombol untuk mengontrol musik (opsional)
        actions: [
          IconButton(
            icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
            onPressed: () {
              if (_isPlaying) {
                _audioPlayer.pause();
                setState(() {
                  _isPlaying = false;
                });
              } else {
                _audioPlayer.resume();
                setState(() {
                  _isPlaying = true;
                });
              }
            },
            tooltip: _isPlaying ? 'Pause' : 'Play',
          ),
          IconButton(
            icon: const Icon(Icons.stop),
            onPressed: () {
              _audioPlayer.stop();
              setState(() {
                _isPlaying = false;
              });
            },
            tooltip: 'Stop',
          ),
        ],
      ),
      body: SingleChildScrollView( // skrol bisa di skrol kalau pajang
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text(
            songLyrics,
            style: const TextStyle(fontSize: 18, height: 1.5, fontFamily: 'Times New Roman'),
            textAlign: TextAlign.end,
          ),
        ),
      ),
    );
  }
}
