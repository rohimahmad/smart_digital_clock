import 'package:flutter/material.dart';

class DoaSholatPage extends StatefulWidget {
  const DoaSholatPage({super.key});

  @override
  State<DoaSholatPage> createState() => _DoaSholatPageState();
}

class _DoaSholatPageState extends State<DoaSholatPage>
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
        title: const Text('Doa Setelah Sholat'),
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
            'Doa Setelah Sholat Subuh',
            'Subuh',
            '05:24 WIB',
            Colors.blue,
            'اَسْتَغْفِرُ اللهَ (3x)',
            'Astaghfirullaah (Saya memohon ampun kepada Allah)',
            'اَللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
            'Allahumma anta as-salam wa minka as-salam tabarakta ya dza al-jalali wa al-ikram',
            'Ya Allah, Engkau adalah pemberi kedamaian dan dari Engkau datang kedamaian. Engkau Maha Mulia dan Maha Berkati, wahai Pemilik keagungan dan kemuliaan.',
          ),
          _buildDoaSholatTab(
            'Doa Setelah Sholat Dzuhur',
            'Dzuhur',
            '12:18 WIB',
            Colors.orange,
            'اَسْتَغْفِرُ اللهَ (3x)',
            'Astaghfirullaah (Saya memohon ampun kepada Allah)',
            'اَللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
            'Allahumma anta as-salam wa minka as-salam tabarakta ya dza al-jalali wa al-ikram',
            'Ya Allah, Engkau adalah pemberi kedamaian dan dari Engkau datang kedamaian. Engkau Maha Mulia dan Maha Berkati, wahai Pemilik keagungan dan kemuliaan.',
          ),
          _buildDoaSholatTab(
            'Doa Setelah Sholat Ashar',
            'Ashar',
            '15:42 WIB',
            Colors.red,
            'اَسْتَغْفِرُ اللهَ (3x)',
            'Astaghfirullaah (Saya memohon ampun kepada Allah)',
            'اَللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
            'Allahumma anta as-salam wa minka as-salam tabarakta ya dza al-jalali wa al-ikram',
            'Ya Allah, Engkau adalah pemberi kedamaian dan dari Engkau datang kedamaian. Engkau Maha Mulia dan Maha Berkati, wahai Pemilik keagungan dan kemuliaan.',
          ),
          _buildDoaSholatTab(
            'Doa Setelah Sholat Maghrib',
            'Maghrib',
            '18:15 WIB',
            Colors.purple,
            'اَسْتَغْفِرُ اللهَ (3x)',
            'Astaghfirullaah (Saya memohon ampun kepada Allah)',
            'اَللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
            'Allahumma anta as-salam wa minka as-salam tabarakta ya dza al-jalali wa al-ikram',
            'Ya Allah, Engkau adalah pemberi kedamaian dan dari Engkau datang kedamaian. Engkau Maha Mulia dan Maha Berkati, wahai Pemilik keagungan dan kemuliaan.',
          ),
          _buildDoaSholatTab(
            'Doa Setelah Sholat Isya',
            'Isya',
            '19:30 WIB',
            Colors.indigo,
            'اَسْتَغْفِرُ اللهَ (3x)',
            'Astaghfirullaah (Saya memohon ampun kepada Allah)',
            'اَللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
            'Allahumma anta as-salam wa minka as-salam tabarakta ya dza al-jalali wa al-ikram',
            'Ya Allah, Engkau adalah pemberi kedamaian dan dari Engkau datang kedamaian. Engkau Maha Mulia dan Maha Berkati, wahai Pemilik keagungan dan kemuliaan.',
          ),
        ],
      ),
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
    String translation2,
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
                  'Waktu Sholat $sholat',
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
            'Bacaan Doa Setelah Sholat $sholat',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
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
            transliteration1,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 30),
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
            transliteration2,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            translation2,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade700,
              height: 1.6,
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
                  'Tips:',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 12),
                _buildTipItem('Bacakan doa dengan khusyu dan penuh perasaan', color),
                _buildTipItem('Ulangi doa istighfar sebanyak 3 kali', color),
                _buildTipItem('Doa hendaknya diucapkan dengan suara yang jelas', color),
                _buildTipItem('Niatkan doa untuk kebaikan dan ampunan Allah', color),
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
