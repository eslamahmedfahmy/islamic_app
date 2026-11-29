import 'package:islam_app/shared/clipboard.dart';
import 'package:material_ui/material_ui.dart';
import 'package:islam_app/components/remembrance.dart';
import 'package:islam_app/constant/color.dart';
import 'package:islam_app/data/list/lsit_remembrances.dart/remembrance_sleep.dart';
import 'package:share_plus/share_plus.dart';

class RemembranceSleep extends StatelessWidget {
  const RemembranceSleep({super.key});
  //      أذكار النوم
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: kColorWhite,
        elevation: 0,
        title: Text(
          'أذكار النوم',
          style: TextStyle(color: kColorPurpleApp, fontFamily: 'Cairo'),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 30),
          onPressed: () => Navigator.of(context).pop(),
          // color: kColorBlack,
        ),
      ),
      body: ListView.builder(
        itemCount: remembranceSleep.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              RemembranceComponent(
                textNumber: remembranceSleep[index].textNumber,
                text2: remembranceSleep[index].text,
                repeatNumber: remembranceSleep[index].repeat,
                copy: () {
                  copyToClipboard(remembranceSleep[index].text).then(
                    (value) => !context.mounted
                        ? null
                        : ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: kColorGreen,
                              content: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'تم النسخ',
                                    style: TextStyle(
                                      fontSize: 19,
                                      color: kColorBlackIcon,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                  );
                },
                share: () {
                  SharePlus.instance.share(
                    ShareParams(text: remembranceSleep[index].text),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
