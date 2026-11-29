import 'dart:math';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:islam_app/notifications/static_vars.dart';

// //  اضافه اشعارات داخل التطبيق
class NotificationsServices {
  /// How often the reminder repeats. It was every minute, which is far too
  /// frequent; once a day is a gentle default.
  static const RepeatInterval reminderInterval = RepeatInterval.daily;

  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  final AndroidInitializationSettings _androidInitializationSettings =
      AndroidInitializationSettings('splash');

  void initialiseNotifications() async {
    InitializationSettings initializationSettings = InitializationSettings(
      android: _androidInitializationSettings,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      settings: initializationSettings,
    );
  }

  void sendNotification(String title, String body) async {
    int rndmIndex = Random().nextInt(StaticVars().smallDo3a2.length - 1);

    AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
          '$rndmIndex.0',
          'تطبيق الإسلام',
          importance: Importance.max,
          priority: Priority.high,
        );
    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
    );
    // ده بيبعت اشعار اول ما اضغط عليه يبعت مره واحده فقط
    await _flutterLocalNotificationsPlugin.show(
      id: rndmIndex,
      title: title,
      body: StaticVars().smallDo3a2[rndmIndex],
      notificationDetails: notificationDetails,
    );
    //  بيبعت اشعارات كل وقت محداد
    await _flutterLocalNotificationsPlugin.periodicallyShow(
      id: rndmIndex,
      title: title,
      body: StaticVars().smallDo3a2[rndmIndex],
      repeatInterval: reminderInterval,
      notificationDetails: notificationDetails,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  void stoptNotifications() {
    _flutterLocalNotificationsPlugin.cancelAll();
  }
}
