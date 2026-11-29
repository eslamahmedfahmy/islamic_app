import 'package:islam_app/data/list/lsit_remembrances.dart/lsit_remembrances_morning.dart';
import 'package:islam_app/pages/remembrance/remembrances_page.dart';
import 'package:material_ui/material_ui.dart';

// أذكار الصباح
class RemembrancesMorning extends StatelessWidget {
  const RemembrancesMorning({super.key});

  static const _counts = [
    1,
    3,
    1,
    1,
    1,
    4,
    1,
    3,
    3,
    7,
    1,
    1,
    3,
    3,
    3,
    100,
    3,
    100,
    1,
    1,
    1,
    10,
    100,
  ];

  @override
  Widget build(BuildContext context) {
    return RemembrancesPage(
      title: 'أذكار الصباح',
      items: textRemembrancesMorning,
      initialCounts: _counts,
      audioStoragePath: 'remembrances/remembrances.mp3',
      audioFileName: 'remembrances.mp3',
      downloadingMessage: ' يتم تحميل أذكار الصباح صوت',
    );
  }
}
