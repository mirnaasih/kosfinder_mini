import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KosFinder Mini',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const KosFinderPage(),
    );
  }
}

class Kos {
  const Kos({
    required this.id,
    required this.nama,
    required this.hargaPerBulan,
    required this.lokasi,
  });

  final String id;
  final String nama;
  final String hargaPerBulan;
  final String lokasi;
}

const List<Kos> daftarKos = [
  Kos(
    id: 'melati',
    nama: 'Kos Melati',
    hargaPerBulan: 'Rp 850.000',
    lokasi: 'Jl. Kenanga, Bandung',
  ),
  Kos(
    id: 'anggrek',
    nama: 'Kos Anggrek',
    hargaPerBulan: 'Rp 1.200.000',
    lokasi: 'Jl. Mawar, Yogyakarta',
  ),
  Kos(
    id: 'mawar',
    nama: 'Kos Mawar Indah',
    hargaPerBulan: 'Rp 950.000',
    lokasi: 'Jl. Cempaka, Jakarta',
  ),
  Kos(
    id: 'cemara',
    nama: 'Kos Cemara',
    hargaPerBulan: 'Rp 1.500.000',
    lokasi: 'Jl. Dipatiukur, Bandung',
  ),
  Kos(
    id: 'flamboyan',
    nama: 'Kos Flamboyan',
    hargaPerBulan: 'Rp 750.000',
    lokasi: 'Jl. Kaliurang, Yogyakarta',
  ),
  Kos(
    id: 'dahlia',
    nama: 'Kos Dahlia',
    hargaPerBulan: 'Rp 1.100.000',
    lokasi: 'Jl. Tebet Barat, Jakarta',
  ),
];

class KosFinderPage extends StatefulWidget {
  const KosFinderPage({super.key});

  @override
  State<KosFinderPage> createState() => _KosFinderPageState();
}

class _KosFinderPageState extends State<KosFinderPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  final Set<String> _favoriteIds = {};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Kos> get _kosYangCocok {
    final query = _searchQuery.trim().toLowerCase();
    return daftarKos
        .where((kos) => kos.nama.toLowerCase().contains(query))
        .toList();
  }

  void _toggleFavorite(String id) {
    setState(() {
      if (_favoriteIds.contains(id)) {
        _favoriteIds.remove(id);
      } else {
        _favoriteIds.add(id);
      }
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final kosYangCocok = _kosYangCocok;

    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchController,
              autocorrect: false,
              textCapitalization: TextCapitalization.none,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => FocusScope.of(context).unfocus(),
              decoration: InputDecoration(
                hintText: 'Cari nama kos',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Hapus pencarian',
                        onPressed: _clearSearch,
                        icon: const Icon(Icons.clear),
                      ),
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          Expanded(
            child: kosYangCocok.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Kos tidak ditemukan.'),
                        const SizedBox(height: 8),
                        TextButton.icon(
                          onPressed: _clearSearch,
                          icon: const Icon(Icons.clear),
                          label: const Text('Hapus pencarian'),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                    itemCount: kosYangCocok.length,
                    itemBuilder: (context, index) {
                      final kos = kosYangCocok[index];
                      final isFavorite = _favoriteIds.contains(kos.id);

                      return KosCard(
                        kos: kos,
                        isFavorite: isFavorite,
                        onFavoritePressed: () => _toggleFavorite(kos.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class KosCard extends StatelessWidget {
  const KosCard({
    super.key,
    required this.kos,
    required this.isFavorite,
    required this.onFavoritePressed,
  });

  final Kos kos;
  final bool isFavorite;
  final VoidCallback onFavoritePressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    kos.nama,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${kos.hargaPerBulan} / bulan',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 18,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          kos.lokasi,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: isFavorite ? 'Hapus dari favorit' : 'Tambah ke favorit',
              onPressed: onFavoritePressed,
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? colors.error : colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
