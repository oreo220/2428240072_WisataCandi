
import 'package:flutter/material.dart';
import 'package:wisata_candi/data/candi_data.dart';
import 'package:wisata_candi/widgets/item_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // TODO: 1. Buat appBar berjudul Wisata Candi
      appBar: AppBar(
        title: const Text('Wisata Candi'),
      ),

      // TODO: 2. Buat body dengan GridView.builder
      body: GridView.builder(
        itemCount: candiList.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),

        // TODO: 3. Kembalikan ItemCard dari itemBuilder
        itemBuilder: (context, index) {
          final candi = candiList[index];

          return ItemCard(candi: candi);
        },
      ),
    );
  }
}
