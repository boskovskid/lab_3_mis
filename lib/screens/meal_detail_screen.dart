import 'package:material_ui/material_ui.dart';

import '../models/meal_detail.dart';
import '../services/api_service.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_detail_view.dart';

class MealDetailScreen extends StatefulWidget {
  const MealDetailScreen({super.key});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final ApiService _api = ApiService();
  late Future<MealDetail?> _future;
  bool _initialized = false;
  String? _mealId;

  bool get _isRandom => _mealId == null;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _mealId = ModalRoute.of(context)?.settings.arguments as String?;
      _future = _load();
    }
  }

  Future<MealDetail?> _load() {
    return _isRandom ? _api.getRandomMeal() : _api.getMealDetail(_mealId!);
  }

  void _reload() {
    setState(() => _future = _load());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isRandom ? 'Рецепт на денот' : 'Рецепт'),
        actions: [
          if (_isRandom)
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Друг рандом рецепт',
              onPressed: _reload,
            ),
        ],
      ),
      body: FutureBuilder<MealDetail?>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return ErrorView(
              message: 'Не можам да го вчитам рецептот.\nПровери ја интернет конекцијата.',
              onRetry: _reload,
            );
          }
          final meal = snapshot.data;
          if (meal == null) {
            return const Center(child: Text('Рецептот не е пронајден.'));
          }
          return MealDetailView(meal: meal);
        },
      ),
    );
  }
}
