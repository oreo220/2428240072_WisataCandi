
import 'package:flutter/material.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/screens/detail_screen.dart';

class ItemCard extends StatelessWidget {
  final Candi candi;

  const ItemCard({
    super.key,
    required this.candi,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(modelCandi: candi),
          ),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        margin: const EdgeInsets.all(4),
        elevation: 1,
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar candi
            SizedBox(
              width: double.infinity,
              height: 300,
              child: Image.asset(
                candi.imageAsset,
                fit: BoxFit.cover,
              ),
            ),

            // Nama candi
            Padding(
              padding: const EdgeInsets.only(
                left: 16,
                top: 8,
                right: 8,
              ),
              child: Text(
                candi.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Tipe candi
            Padding(
              padding: const EdgeInsets.only(
                left: 16,
                bottom: 8,
                right: 8,
              ),
              child: Text(
                candi.type,
                style: const TextStyle(
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
