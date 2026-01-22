import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../extensions/localization_extension.dart';
import '../providers/settings_provider.dart';

class DoaSholatPage extends StatefulWidget {
  const DoaSholatPage({super.key});

  @override
  State<DoaSholatPage> createState() => _DoaSholatPageState();
}

class _DoaSholatPageState extends State<DoaSholatPage>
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
            title: Text(context.l10n.doaSholat),
            centerTitle: true,
            elevation: 0,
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
          body: TabBarView(
            controller: _tabController,
            children: [
              _buildDoaSholatTab(
                '${context.l10n.doaSholat} Subuh',
                'Subuh',
                '05:24 WIB',
                Colors.blue,
                'اَسْتَغْفِرُ اللهَ (3x)',
                'Astaghfirullaah (Saya memohon ampun kepada Allah)',
                'اَللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
                'Allahumma anta as-salam wa minka as-salam tabarakta ya dza al-jalali wa al-ikram',
              ),
              _buildDoaSholatTab(
                '${context.l10n.doaSholat} Dzuhur',
                'Dzuhur',
                '12:18 WIB',
                Colors.orange,
                'اَسْتَغْفِرُ اللهَ (3x)',
                'Astaghfirullaah (Saya memohon ampun kepada Allah)',
                'اَللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
                'Allahumma anta as-salam wa minka as-salam tabarakta ya dza al-jalali wa al-ikram',
              ),
              _buildDoaSholatTab(
                '${context.l10n.doaSholat} Ashar',
                'Ashar',
                '15:42 WIB',
                Colors.red,
                'اَسْتَغْفِرُ اللهَ (3x)',
                'Astaghfirullaah (Saya memohon ampun kepada Allah)',
                'اَللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
                'Allahumma anta as-salam wa minka as-salam tabarakta ya dza al-jalali wa al-ikram',
              ),
              _buildDoaSholatTab(
                '${context.l10n.doaSholat} Maghrib',
                'Maghrib',
                '18:15 WIB',
                Colors.purple,
                'اَسْتَغْفِرُ اللهَ (3x)',
                'Astaghfirullaah (Saya memohon ampun kepada Allah)',
                'اَللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
                'Allahumma anta as-salam wa minka as-salam tabarakta ya dza al-jalali wa al-ikram',
              ),
              _buildDoaSholatTab(
                '${context.l10n.doaSholat} Isya',
                'Isya',
                '19:30 WIB',
                Colors.indigo,
                'اَسْتَغْفِرُ اللهَ (3x)',
                'Astaghfirullaah (Saya memohon ampun kepada Allah)',
                'اَللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
                'Allahumma anta as-salam wa minka as-salam tabarakta ya dza al-jalali wa al-ikram',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDoaSholatTab(
    String title,
    String sholat,
    String time,
    Color color,
    String arabicText1,
    String transliteration1,
    String arabicText2,
    String transliteration2,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${context.l10n.prayerTime} $sholat',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  time,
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
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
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
          Text(
            '${context.l10n.doa} ${context.l10n.meaning}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            context.l10n.arabicText,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            arabicText1,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              height: 1.8,
            ),
          ),
          const SizedBox(height: 12),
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
            transliteration1,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 12),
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
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              context.l10n.astaghfirullahMeaning,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade700,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Text(
            context.l10n.arabicText,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            arabicText2,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              height: 2,
            ),
          ),
          const SizedBox(height: 12),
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
            transliteration2,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 12),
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
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              context.l10n.doaSholatMeaning,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade700,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${context.l10n.tipsLabel}:',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 12),
                _buildTipItem(context.l10n.concentrateWhilePraying, color),
                _buildTipItem(context.l10n.repeatAfterPrayer, color),
                _buildTipItem(context.l10n.understandTheMeaning, color),
                _buildTipItem(context.l10n.raiseHandWhilePraying, color),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildTipItem(String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 12, top: 4),
            child: Icon(Icons.check_circle, color: color, size: 20),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
