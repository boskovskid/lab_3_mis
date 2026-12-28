import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:material_ui/material_ui.dart';

import 'firebase_options.dart';

import 'screens/categories_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/meal_detail_screen.dart';
import 'screens/meals_screen.dart';
import 'services/favorites_service.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  // Потребно пред да се користат plugins (Firebase, shared_preferences) пред runApp
  WidgetsFlutterBinding.ensureInitialized();

  // Поврзување со Firebase (firebase_options.dart е генериран од flutterfire configure)
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  await FavoritesService.instance.load();
  runApp(const MyApp());

  // По runApp, за дијалогот за дозвола да се појави над апликацијата
  NotificationService.instance.init();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Рецепти',
      debugShowCheckedModeBanner: false,
      navigatorKey: NotificationService.navigatorKey,
      scaffoldMessengerKey: NotificationService.messengerKey,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const CategoriesScreen(),
        '/meals': (context) => const MealsScreen(),
        '/meal': (context) => const MealDetailScreen(),
        '/favorites': (context) => const FavoritesScreen(),
      },
    );
  }
}
