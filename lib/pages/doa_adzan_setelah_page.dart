import 'package:flutter/material.dart';
import '../widgets/simple_nav.dart';

class DoaAdzanSetelahPage extends StatefulWidget {
  const DoaAdzanSetelahPage({super.key});

  @override
  State<DoaAdzanSetelahPage> createState() => _DoaAdzanSetelahPageState();
}

class _DoaAdzanSetelahPageState extends State<DoaAdzanSetelahPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Doa Setelah Mendengar Adzan'),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Subuh'),
            Tab(text: 'Dzuhur'),
            Tab(text: 'Ashar'),
            Tab(text: 'Maghrib'),
            Tab(text: 'Isya'),
          ],
        ),
      ),
      bottomNavigationBar: const SimpleNav(),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDoaSetelahAdzanTab(
            'Doa Setelah Mendengar Adzan Subuh',
            'Subuh',
            '05:24 WIB',
            Colors.blue,
          ),
          _buildDoaSetelahAdzanTab(
            'Doa Setelah Mendengar Adzan Dzuhur',
            'Dzuhur',
            '12:18 WIB',
            Colors.orange,
          ),
          _buildDoaSetelahAdzanTab(
            'Doa Setelah Mendengar Adzan Ashar',
            'Ashar',
            '15:42 WIB',
            Colors.deepOrange,
          ),
          _buildDoaSetelahAdzanTab(
            'Doa Setelah Mendengar Adzan Maghrib',
            'Maghrib',
            '18:15 WIB',
            Colors.purple,
          ),
          _buildDoaSetelahAdzanTab(
            'Doa Setelah Mendengar Adzan Isya',
            'Isya',
            '19:30 WIB',
            Colors.indigo,
          ),
        ],
      ),
    );
  }

  Widget _buildDoaSetelahAdzanTab(
      String title, String waktu, String jam, MaterialColor color) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Waktu Sholat Info
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Waktu Sholat $waktu',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  jam,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Doa Content
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color, width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Doa Title
          const Text(
            'Doa Setelah Mendengar Adzan',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          // Doa Arab
          const Text(
            'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ كَمَا صَلَّيْتَ عَلَى إِبْرَاهِيمَ وَعَلَى آلِ إِبْرَاهِيمَ إِنَّكَ حَمِيدٌ مَجِيدٌ',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              height: 2,
            ),
          ),
          const SizedBox(height: 12),

          // Transliterasi
          Text(
            'Allahumma shalli \'ala Muhammadin wa \'ala ali Muhammadin kama sallaita \'ala Ibrahima wa \'ala ali Ibrahima innaka hamidun majid',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 12),

          // Arti/Terjemahan
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Ya Allah, bershalawatlah kepada Muhammad dan keluarga Muhammad, sebagaimana Engkau telah bershalawat kepada Ibrahim dan keluarga Ibrahim. Sesungguhnya Engkau adalah Maha Terpuji, Maha Agung.',
              style: TextStyle(
                fontSize: 13,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
          ),
          const SizedBox(height: 30),

          // Tips Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.amber, width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.lightbulb, color: Colors.amber, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Tips Penting',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildTipItem('Bacakan doa ini setelah adzan selesai'),
                const SizedBox(height: 8),
                _buildTipItem('Lebih utama untuk membaca doa ini dengan khusyuk'),
                const SizedBox(height: 8),
                _buildTipItem('Sempurnakanmu dengan niat yang ikhlas untuk Allah'),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildTipItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 4),
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.amber.shade700,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
