import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:material_ui/material_ui.dart';

import '../firebase_options.dart';

// Се извршува кога ќе пристигне порака додека апликацијата е во позадина
// или затворена. Мора да биде top-level функција (надвор од класа).
// Самата нотификација Android ја прикажува автоматски.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  debugPrint('Порака во позадина: ${message.notification?.title}');
}

// Firebase Cloud Messaging (FCM): push нотификации за „рецепт на денот“.
// Секојдневната нотификација се закажува од Firebase конзолата
// (Messaging → New campaign → Recurring, секој ден во 12:00).
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  // Сите уреди се претплатени на овој topic, па кампањата може да го таргетира
  static const String dailyRecipeTopic = 'daily_recipe';

  // Клучеви за навигација и SnackBar од надвор од виџет (без context)
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<void> init() async {
    try {
      // 1. Дозвола за нотификации (на Android 13+ се појавува дијалог)
      final settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      debugPrint('Дозвола за нотификации: ${settings.authorizationStatus}');

      // 2. FCM token: уникатен за овој уред. Со него од конзолата се
      //    праќа тест порака („Send test message“).
      final token = await _messaging.getToken();
      debugPrint('FCM token: $token');

      // 3. Претплата на topic за секојдневниот рецепт
      await _messaging.subscribeToTopic(dailyRecipeTopic);

      // 4. Апликацијата е ОТВОРЕНА: Android не ја прикажува нотификацијата,
      //    па ја прикажуваме ние како SnackBar
      FirebaseMessaging.onMessage.listen(_showInAppMessage);

      // 5. Клик на нотификација додека апликацијата е во ПОЗАДИНА
      FirebaseMessaging.onMessageOpenedApp.listen((_) => _openRandomRecipe());

      // 6. Клик на нотификација додека апликацијата била ЗАТВОРЕНА
      final initialMessage = await _messaging.getInitialMessage();
      if (initialMessage != null) {
        _openRandomRecipe();
      }
    } catch (e) {
      debugPrint('Грешка при поставување на нотификации: $e');
    }
  }

  void _showInAppMessage(RemoteMessage message) {
    final title = message.notification?.title ?? 'Рецепт на денот';
    final body = message.notification?.body ?? 'Погледни го денешниот рандом рецепт!';
    messengerKey.currentState?.showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 8),
        content: Text('🔔 $title\n$body'),
        action: SnackBarAction(label: 'Види', onPressed: _openRandomRecipe),
      ),
    );
  }

  // Го отвора деталниот екран без id = рандом рецепт
  void _openRandomRecipe() {
    final navigator = navigatorKey.currentState;
    if (navigator == null) {
      // апликацијата уште не е исцртана: пробај по првиот frame
      WidgetsBinding.instance.addPostFrameCallback((_) => _openRandomRecipe());
      return;
    }
    navigator.pushNamed('/meal');
  }
}
