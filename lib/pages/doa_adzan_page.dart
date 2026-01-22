import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../extensions/localization_extension.dart';
import '../providers/settings_provider.dart';

class DoaAdzanPage extends StatefulWidget {
  const DoaAdzanPage({super.key});

  @override
  State<DoaAdzanPage> createState() => _DoaAdzanPageState();
}

class _DoaAdzanPageState extends State<DoaAdzanPage>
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
            title: Text(context.l10n.doaAzanGeneral),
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
              _buildDoaAdzanTab(
                '${context.l10n.doaWhenHearingAdzan} Subuh',
                'Subuh',
                '05:24 WIB',
                Colors.blue,
                'اللَّهُمَّ رَبَّ هَذِهِ الدَّعْوَةِ التَّامَّةِ وَالصَّلَاةِ الْقَائِمَةِ آتِ مُحَمَّدًا الْوَسِيلَةَ وَالْفَضِيلَةَ وَابْعَثْهُ مَقَامًا مَحْمُودًا الَّذِي وَعَدْتَهُ',
                'Allahumma rabba hadzihi ad-da\'wati at-tammah wa as-solati al-qa\'imah ati Muhammadan al-wasilah wa al-fadilah wa b\'atshu maqaman mahmudan alladzii wa\'attahu',
              ),
              _buildDoaAdzanTab(
                '${context.l10n.doaWhenHearingAdzan} Dzuhur',
                'Dzuhur',
                '12:18 WIB',
                Colors.orange,
                'اللَّهُمَّ رَبَّ هَذِهِ الدَّعْوَةِ التَّامَّةِ وَالصَّلَاةِ الْقَائِمَةِ آتِ مُحَمَّدًا الْوَسِيلَةَ وَالْفَضِيلَةَ وَابْعَثْهُ مَقَامًا مَحْمُودًا الَّذِي وَعَدْتَهُ',
                'Allahumma rabba hadzihi ad-da\'wati at-tammah wa as-solati al-qa\'imah ati Muhammadan al-wasilah wa al-fadilah wa b\'atshu maqaman mahmudan alladzii wa\'attahu',
              ),
              _buildDoaAdzanTab(
                '${context.l10n.doaWhenHearingAdzan} Ashar',
                'Ashar',
                '15:42 WIB',
                Colors.red,
                'اللَّهُمَّ رَبَّ هَذِهِ الدَّعْوَةِ التَّامَّةِ وَالصَّلَاةِ الْقَائِمَةِ آتِ مُحَمَّدًا الْوَسِيلَةَ وَالْفَضِيلَةَ وَابْعَثْهُ مَقَامًا مَحْمُودًا الَّذِي وَعَدْتَهُ',
                'Allahumma rabba hadzihi ad-da\'wati at-tammah wa as-solati al-qa\'imah ati Muhammadan al-wasilah wa al-fadilah wa b\'atshu maqaman mahmudan alladzii wa\'attahu',
              ),
              _buildDoaAdzanTab(
                '${context.l10n.doaWhenHearingAdzan} Maghrib',
                'Maghrib',
                '18:15 WIB',
                Colors.purple,
                'اللَّهُمَّ رَبَّ هَذِهِ الدَّعْوَةِ التَّامَّةِ وَالصَّلَاةِ الْقَائِمَةِ آتِ مُحَمَّدًا الْوَسِيلَةَ وَالْفَضِيلَةَ وَابْعَثْهُ مَقَامًا مَحْمُودًا الَّذِي وَعَدْتَهُ',
                'Allahumma rabba hadzihi ad-da\'wati at-tammah wa as-solati al-qa\'imah ati Muhammadan al-wasilah wa al-fadilah wa b\'atshu maqaman mahmudan alladzii wa\'attahu',
              ),
              _buildDoaAdzanTab(
                '${context.l10n.doaWhenHearingAdzan} Isya',
                'Isya',
                '19:30 WIB',
                Colors.indigo,
                'اللَّهُمَّ رَبَّ هَذِهِ الدَّعْوَةِ التَّامَّةِ وَالصَّلَاةِ الْقَائِمَةِ آتِ مُحَمَّدًا الْوَسِيلَةَ وَالْفَضِيلَةَ وَابْعَثْهُ مَقَامًا مَحْمُودًا الَّذِي وَعَدْتَهُ',
                'Allahumma rabba hadzihi ad-da\'wati at-tammah wa as-solati al-qa\'imah ati Muhammadan al-wasilah wa al-fadilah wa b\'atshu maqaman mahmudan alladzii wa\'attahu',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDoaAdzanTab(
    String title,
    String sholat,
    String time,
    Color color,
    String arabicText,
    String transliteration,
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
            context.l10n.doaWhenHearingAdzan,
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
            arabicText,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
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
            transliteration,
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
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              context.l10n.doaAdzanMeaning,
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
                  context.l10n.tipsLabel,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 12),
                _buildTipItem(context.l10n.concentrateWhileReciting),
                _buildTipItem(context.l10n.repeatAfterAdzan),
                _buildTipItem(context.l10n.readInArabicAndTranslation),
                _buildTipItem('Niatkan doa untuk kebaikan dan mendapat syafaat dari Nabi Muhammad'),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildTipItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(right: 12, top: 4),
            child: Icon(Icons.check_circle, color: Colors.deepPurple, size: 20),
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
