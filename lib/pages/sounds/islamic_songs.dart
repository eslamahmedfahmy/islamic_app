import 'package:islam_app/pages/sounds/audio_list_page.dart';
import 'package:material_ui/material_ui.dart';

class IslamicSongs extends StatelessWidget {
  const IslamicSongs({super.key});

  static const paths = [
    'voices/voice.mp3',
    'voices/voice1.mp3',
    'voices/voice2.mp3',
    'voices/voice3.mp3',
    'voices/voice4.mp3',
    'voices/voice5.mp3',
    'voices/voice6.mp3',
    'voices/voice7.mp3',
    'voices/voice8.mp3',
    'voices/voice9.mp3',
    'voices/voice10.mp3',
    'voices/voice11.mp3',
    'voices/voice12.mp3',
    'voices/voice13.mp3',
    'voices/voice14.mp3',
    'voices/voice15.mp3',
    'voices/voice16.mp3',
    'voices/voice17.mp3',
    'voices/voice18.mp3',
  ];

  static const names = [
    'أروى لكم عن قصة للمصطفى',
    'هل لك سر عند الله',
    'أتدري من يزيل الهم',
    'كفى يا نفس ما كان',
    'أنا إبن الأزهر الحاني',
    'اذا ما قال لي ربي اما استحييت تعصيني',
    'إن الحياة قليلة لذاتها',
    'قمر سيدنا النبي',
    'رقت عيناي شوقاً ',
    'سلاما يا عمر الفاروق',
    'يا من عصيت الله يوما غافلا',
    'في ساحة للعلم كنا نلتقي',
    'أحب الوفاء بشتى الصور',
    'سوف نبقى هنا',
    'سأقبل يا خالقي  من جديد',
    'قف بالخضوع',
    'هي جنة طابت وطاب نعيمها',
    'يا حامل القرآن',
    'حياتي كلها لله',
  ];

  @override
  Widget build(BuildContext context) {
    return const AudioListPage(
      title: 'اناشيد اسلامية',
      storagePaths: paths,
      names: names,
      localPrefix: 'voice',
    );
  }
}
