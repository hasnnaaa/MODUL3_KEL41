import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/theme_provider.dart';
import 'package:provider/provider.dart';

// Class untuk data anggota
class TeamMember {
  final String name;
  final String nim;
  final String githubUsername;

  // Constructor yang sudah diperbaiki
  const TeamMember({
    required this.name,
    required this.nim,
    required this.githubUsername,
  });

  // URL foto profil otomatis dari username GitHub
  String get photoUrl => 'https://avatars.githubusercontent.com/$githubUsername';
  // URL profil GitHub otomatis
  String get githubUrl => 'https://github.com/$githubUsername';
}

// Halaman utama Profile
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, this.onHomeTap});
  final VoidCallback? onHomeTap;

  // Data 4 anggota kelompokmu.
  // GANTI BAGIAN 'githubUsername' DENGAN USERNAME GITHUB YANG BENAR.
  final List<TeamMember> teamMembers = const [
    TeamMember(
      name: 'Laurentcia Dormauli Harianja',
      nim: '21120123140156',
      githubUsername: 'Laurentcia', // GANTI INI
    ),
    TeamMember(
      name: 'Hasnaa Amalia Qurratuaini',
      nim: '21120123140155',
      githubUsername: 'hasnnaaa', // GANTI INI
    ),
    TeamMember(
      name: 'Fawnia Belvandrya Naira Aqla',
      nim: '21120123140173',
      githubUsername: 'fawniabelva', // GANTI INI
    ),
    TeamMember(
      name: 'Naila Azizah Berliani',
      nim: '21120123120005',
      githubUsername: 'nailazza', // GANTI INI
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Gunakan Consumer untuk mendapatkan state dari ThemeProvider
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Our Team'),
            actions: [
              IconButton(icon: const Icon(Icons.home), onPressed: onHomeTap),
            ],
          ),
          body: Column( // Bungkus ListView dengan Column
            children: [
              // ListView untuk daftar anggota
              Expanded(
                child: ListView.builder(
                  itemCount: teamMembers.length,
                  itemBuilder: (context, index) {
                    return TeamMemberCard(member: teamMembers[index]);
                  },
                ),
              ),
              // Tambahkan Divider untuk pemisah
              const Divider(),
              // ListTile untuk Toggle Dark Mode
              ListTile(
                leading: const Icon(Icons.brightness_6_outlined),
                title: const Text('Dark Mode'),
                trailing: Switch(
                  value: themeProvider.themeMode == ThemeMode.dark,
                  onChanged: (value) {
                    themeProvider.toggleTheme(value);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Widget untuk Card anggota (BAGIAN INI YANG DIUBAH)
class TeamMemberCard extends StatelessWidget {
  const TeamMemberCard({super.key, required this.member});
  final TeamMember member;

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(24.0), // Padding dibuat lebih besar
        // Menggunakan Column untuk menata widget ke bawah
        child: Column(
          // crossAxisAlignment.center untuk membuat semua item rata tengah
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. Avatar
            CircleAvatar(
              radius: 50, // Avatar diperbesar sedikit
              backgroundImage: NetworkImage(member.photoUrl),
            ),
            const SizedBox(height: 16),

            // 2. Nama (dibuat besar)
            Text(
              member.name,
              textAlign: TextAlign.center, // Rata tengah untuk nama yang panjang
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20, // Font diperbesar
              ),
            ),
            const SizedBox(height: 4),

            // 3. NIM
            Text(
              member.nim,
              style: const TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 12),

            // 4. Tombol GitHub (dengan ikon dan teks)
            OutlinedButton.icon(
              icon: const Icon(Icons.code_rounded),
              label: const Text('GitHub'),
              onPressed: () => _launchURL(member.githubUrl),
            ),
          ],
        ),
      ),
    );
  }
}