import 'package:islam_app/pages/sounds/audio_list_page.dart';
import 'package:material_ui/material_ui.dart';

class VoiceRoquia extends StatelessWidget {
  const VoiceRoquia({super.key});

  static const paths = ['roquia/roquia.mp3', 'roquia/roquia1.mp3'];

  static const names = [
    'الرُّقية الشرعية من القرآن الكريم',
    'الرُّقية الشرعية من السنة النبوية',
  ];

  @override
  Widget build(BuildContext context) {
    return const AudioListPage(
      title: 'الرقية الشرعية صوت',
      storagePaths: paths,
      names: names,
      localPrefix: 'roquia',
    );
  }
}
