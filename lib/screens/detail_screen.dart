
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wisata_candi/models/candi.dart';

class DetailScreen extends StatefulWidget {
  final Candi modelCandi;

  const DetailScreen({
    super.key,
    required this.modelCandi,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool isFavorite = false;
  bool isSignedIn = false;

  @override
  void initState() {
    super.initState();
    _checkSignInStatus();
    _loadFavoriteStatus();
  }

  // Mengecek status login
  Future<void> _checkSignInStatus() async {
    final prefs = await SharedPreferences.getInstance();

    final bool signedIn = prefs.getBool('isSignedIn') ?? false;

    if (!mounted) return;

    setState(() {
      isSignedIn = signedIn;
    });
  }

  // Memuat status favorit
  Future<void> _loadFavoriteStatus() async {
    final prefs = await SharedPreferences.getInstance();

    final bool favorite =
        prefs.getBool('favorite_${widget.modelCandi.name}') ?? false;

    if (!mounted) return;

    setState(() {
      isFavorite = favorite;
    });
  }

  // Mengubah status favorit
  Future<void> _toggleFavorite() async {
    final prefs = await SharedPreferences.getInstance();

    if (!isSignedIn) {
      if (!mounted) return;

      Navigator.pushNamed(context, '/signin');
      return;
    }

    final bool favoriteStatus = !isFavorite;

    await prefs.setBool(
      'favorite_${widget.modelCandi.name}',
      favoriteStatus,
    );

    if (!mounted) return;

    setState(() {
      isFavorite = favoriteStatus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // DETAIL HEADER
          Stack(
            children: [
              // Gambar utama
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    widget.modelCandi.imageAsset,
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Tombol Back kustom
              Padding(
                padding: const EdgeInsets.all(24),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.withValues(alpha: 0.8),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // DETAIL INFO
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Info Atas
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.modelCandi.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: _toggleFavorite,
                      icon: Icon(
                        isSignedIn && isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: isSignedIn && isFavorite
                            ? Colors.red
                            : null,
                      ),
                    ),
                  ],
                ),

                // Info Tengah
                const SizedBox(height: 16),

                // Lokasi
                Row(
                  children: [
                    const Icon(Icons.place, color: Colors.red),
                    const SizedBox(width: 8),
                    const SizedBox(
                      width: 70,
                      child: Text(
                        'Lokasi',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(': ${widget.modelCandi.location}'),
                  ],
                ),

                // Dibangun
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_month,
                      color: Colors.blue,
                    ),
                    const SizedBox(width: 8),
                    const SizedBox(
                      width: 70,
                      child: Text(
                        'Dibangun',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(': ${widget.modelCandi.built}'),
                  ],
                ),

                // Tipe
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.home_outlined,
                      color: Colors.green,
                    ),
                    const SizedBox(width: 8),
                    const SizedBox(
                      width: 70,
                      child: Text(
                        'Tipe',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(': ${widget.modelCandi.type}'),
                  ],
                ),

                // Info Bawah
              ],
            ),
          ),

          // DETAIL GALLERY
        ],
      ),
    );
  }
}
