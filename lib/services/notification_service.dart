// Fallback minimal implementations to allow this file to compile when
// the `firebase_messaging` package is not available.
// If you add the package to pubspec, replace these with
// `import 'package:firebase_messaging/firebase_messaging.dart';`.

import 'dart:async';

class RemoteNotification {
  final String? title;
  RemoteNotification({this.title});
}

class RemoteMessage {
  final RemoteNotification? notification;
  RemoteMessage({this.notification});
}

class FirebaseMessaging {
  FirebaseMessaging._internal();
  static final FirebaseMessaging _instance = FirebaseMessaging._internal();
  static FirebaseMessaging get instance => _instance;

  static final StreamController<RemoteMessage> _onMessageController =
      StreamController<RemoteMessage>.broadcast();

  static Stream<RemoteMessage> get onMessage => _onMessageController.stream;

  // No-op permission request in fallback
  Future<void> requestPermission() async {}

  // For testing/fallback: allow adding messages to the stream
  static void addTestMessage(RemoteMessage message) {
    if (!_onMessageController.isClosed) _onMessageController.add(message);
  }
}

class NotificationService {
  static Future init() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    await messaging.requestPermission();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print(message.notification?.title);
    });
  }
}
