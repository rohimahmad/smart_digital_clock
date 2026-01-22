import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/simple_nav.dart';
import '../extensions/localization_extension.dart';
import '../providers/settings_provider.dart';

class TasbeehPage extends StatefulWidget {
  const TasbeehPage({super.key});

  @override
  State<TasbeehPage> createState() => _TasbeehPageState();
}

class _TasbeehPageState extends State<TasbeehPage> {
  int counter1 = 0; // Subhanallah
  int counter2 = 0; // Alhamdulillah
  int counter3 = 0; // Allahu Akbar
  int counter4 = 0; // La ilaha illallah
  
  final int targetCount = 33;
  bool _initStateCompleted = false;

  @override
  void initState() {
    _initStateCompleted = true; // Set FIRST
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initStateCompleted) {
      setState(() {}); // Force rebuild when locale changes
    }
  }

  void _incrementCounter(int index) {
    setState(() {
      if (index == 1 && counter1 < 999) {
        counter1++;
      } else if (index == 2 && counter2 < 999) counter2++;
      else if (index == 3 && counter3 < 999) counter3++;
      else if (index == 4 && counter4 < 999) counter4++;
      
      // Check if target reached
      if ((index == 1 && counter1 == targetCount) ||
          (index == 2 && counter2 == targetCount) ||
          (index == 3 && counter3 == targetCount) ||
          (index == 4 && counter4 == targetCount)) {
        _showTargetReachedDialog(index);
      }
    });
  }

  void _showTargetReachedDialog(int index) {
    String tasbeehName = '';
    if (index == 1) {
      tasbeehName = 'Subhanallah';
    } else if (index == 2) tasbeehName = 'Alhamdulillah';
    else if (index == 3) tasbeehName = 'Allahu Akbar';
    else if (index == 4) tasbeehName = 'La ilaha illallah';

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              const Icon(Icons.celebration, color: Colors.amber, size: 28),
              const SizedBox(width: 8),
              Text(context.l10n.targetReached),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.congratulations,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple.shade400,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Anda telah menyelesaikan\n$targetCount kali $tasbeehName',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(context.l10n.continueButton),
            ),
            FilledButton.tonal(
              onPressed: () {
                Navigator.pop(context);
                _resetCounter(index);
              },
              child: Text(context.l10n.resetCounterButton),
            ),
          ],
        );
      },
    );
  }

  void _resetCounter(int index) {
    setState(() {
      if (index == 1) {
        counter1 = 0;
      } else if (index == 2) counter2 = 0;
      else if (index == 3) counter3 = 0;
      else if (index == 4) counter4 = 0;
    });
  }

  void _resetAll() {
    setState(() {
      counter1 = 0;
      counter2 = 0;
      counter3 = 0;
      counter4 = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.deepPurple,
            elevation: 0,
            title: Text(
              context.l10n.tasbeeh,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh, color: Colors.white),
                onPressed: _resetAll,
                tooltip: context.l10n.resetAll,
              ),
            ],
          ),
          bottomNavigationBar: const SimpleNav(),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.deepPurple.shade400,
                        Colors.deepPurple.shade700,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        context.l10n.tasbeehCounter,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        context.l10n.countDzikrYourself,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                _buildTasbeehCard(
                  'سُبْحَانَ اللهِ',
                  'Subhanallah',
                  'Mahasuci Allah',
                  counter1,
                  Colors.blue,
                  1,
                ),
                const SizedBox(height: 16),
                _buildTasbeehCard(
                  'الْحَمْدُ لِلَّهِ',
                  'Alhamdulillah',
                  'Segala puji bagi Allah',
                  counter2,
                  Colors.green,
                  2,
                ),
                const SizedBox(height: 16),
                _buildTasbeehCard(
                  'اللهُ أَكْبَرُ',
                  'Allahu Akbar',
                  'Allah Maha Besar',
                  counter3,
                  Colors.orange,
                  3,
                ),
                const SizedBox(height: 16),
                _buildTasbeehCard(
                  'لَا إِلَهَ إِلَّا اللهُ',
                  'La ilaha illallah',
                  'Tidak ada tuhan selain Allah',
                  counter4,
                  Colors.red,
                  4,
                ),
                const SizedBox(height: 30),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.amber, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.lightbulb, color: Colors.amber, size: 24),
                          const SizedBox(width: 8),
                          Text(
                            context.l10n.tasbeehTips,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.amber,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildTipItem(context.l10n.recite33Times),
                      _buildTipItem(context.l10n.standard33Target),
                      _buildTipItem(context.l10n.afterEachPrayer),
                      _buildTipItem(context.l10n.focusOnMeaning),
                      _buildTipItem(context.l10n.pressButtonThenCount),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTasbeehCard(
    String arabicText,
    String transliteration,
    String translation,
    int count,
    Color color,
    int index,
  ) {
    bool isComplete = count >= targetCount;
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            arabicText,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
              height: 1.8,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            transliteration,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            translation,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => _incrementCounter(index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          count.toString(),
                          style: const TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'dari $targetCount',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onLongPress: () => _resetCounter(index),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.refresh,
                    color: Colors.grey.shade700,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
          if (isComplete)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.green, width: 2),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle, color: Colors.green, size: 20),
                          const SizedBox(width: 8),
                          const Text(
                            'Target Tercapai!',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => _resetCounter(index),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: color, width: 2),
                      ),
                      child: Icon(
                        Icons.refresh,
                        color: color,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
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
            padding: EdgeInsets.only(right: 12, top: 2),
            child: Icon(Icons.check_circle, color: Colors.amber, size: 18),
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
