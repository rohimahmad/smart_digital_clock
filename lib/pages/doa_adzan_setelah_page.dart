import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/simple_nav.dart';
import '../extensions/localization_extension.dart';
import '../providers/settings_provider.dart';

class DoaAdzanSetelahPage extends StatefulWidget {
  const DoaAdzanSetelahPage({super.key});

  @override
  State<DoaAdzanSetelahPage> createState() => _DoaAdzanSetelahPageState();
}

class _DoaAdzanSetelahPageState extends State<DoaAdzanSetelahPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _initStateCompleted = false;

  @override
  void initState() {
    _initStateCompleted = true; // Set FIRST
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initStateCompleted) {
      setState(() {}); // Force rebuild when locale changes
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.deepPurple,
            title: Text(context.l10n.doaAzanAfter),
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
                '${context.l10n.doaAzanAfter} Subuh',
                'Subuh',
                '05:24 WIB',
                Colors.blue,
              ),
              _buildDoaSetelahAdzanTab(
                '${context.l10n.doaAzanAfter} Dzuhur',
                'Dzuhur',
                '12:18 WIB',
                Colors.orange,
              ),
              _buildDoaSetelahAdzanTab(
                '${context.l10n.doaAzanAfter} Ashar',
                'Ashar',
                '15:42 WIB',
                Colors.deepOrange,
              ),
              _buildDoaSetelahAdzanTab(
                '${context.l10n.doaAzanAfter} Maghrib',
                'Maghrib',
                '18:15 WIB',
                Colors.purple,
              ),
              _buildDoaSetelahAdzanTab(
                '${context.l10n.doaAzanAfter} Isya',
                'Isya',
                '19:30 WIB',
                Colors.indigo,
              ),
            ],
          ),
        );
      },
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
                  '${context.l10n.prayerTime} $waktu',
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
          Text(
            context.l10n.doaAzanAfter,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          // Doa Arab
          Text(
            context.l10n.arabicText,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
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
            context.l10n.transliteration,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Allahumma shalli \'ala Muhammadin wa \'ala ali Muhammadin kama sallaita \'ala Ibrahima wa \'ala ali Ibrahima innaka hamidun majid',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 12),

          // Meaning
          Text(
            context.l10n.meaning,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              context.l10n.doaAdzanAfterMeaning,
              style: const TextStyle(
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
                Row(
                  children: [
                    const Icon(Icons.lightbulb, color: Colors.amber, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      context.l10n.tipsImportant,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildTipItem(context.l10n.reciteDuringAzanFinish),
                const SizedBox(height: 8),
                _buildTipItem(context.l10n.readWithHumility),
                const SizedBox(height: 8),
                _buildTipItem(context.l10n.sincereNeed),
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
