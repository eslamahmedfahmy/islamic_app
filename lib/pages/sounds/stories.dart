import 'package:islam_app/pages/sounds/audio_list_page.dart';
import 'package:material_ui/material_ui.dart';

class Stories extends StatelessWidget {
  const Stories({super.key});

  static const paths = [
    'stories/stories.mp3',
    'stories/stories1.mp3',
    'stories/stories2.mp3',
    'stories/stories3.mp3',
    'stories/stories4.mp3',
    'stories/stories5.mp3',
    'stories/stories6.mp3',
    'stories/stories7.mp3',
    'stories/stories8.mp3',
    'stories/stories9.mp3',
    'stories/stories10.mp3',
    'stories/stories11.mp3',
    'stories/stories12.mp3',
    'stories/stories13.mp3',
    'stories/stories14.mp3',
    'stories/stories15.mp3',
    'stories/stories16.mp3',
    'stories/stories17.mp3',
    'stories/stories18.mp3',
  ];

  static const names = [
    'محمد رسول الله',
    'الصديق أبو بكر رضي الله عنه',
    'الفاروق عمر رضي الله عنه',
    'سعد بن أبى وقاص رضي الله عنه',
    'طلحة بن عبيد الله رضي الله عنه',
    'ذو النورين عثمان رضي الله عنه',
    'علي بن أبي طالب رضي الله عنه',
    'مصعب بن عمير رضي الله عنه',
    'أبو عبيدة رضي الله عنه',
    'ابن مسعود رضي الله عنه',
    'بلال بن رباح رضي الله عنه',
    'سلمان الفارسي رضي الله عنه',
    'عبدالله بن عباس رضي الله عنه',
    'سعد بن معاذ رضي الله عنه',
    'عطاء بن أبي رباح رضي الله عنه',
    'عروة بن الزبير  رضي الله عنه',
    'حمزة بن عبدالمطلب رضي الله عنه',
    'جعفر بن أبي طالب رضي الله عنه',
    'أبو هريرة رضي الله عنه',
  ];

  @override
  Widget build(BuildContext context) {
    return const AudioListPage(
      title: 'قصص الصحابة',
      storagePaths: paths,
      names: names,
      localPrefix: 'stories',
    );
  }
}
