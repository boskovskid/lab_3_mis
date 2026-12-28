import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../models/meal_category.dart';
import '../services/api_service.dart';
import '../widgets/error_view.dart';
import '../widgets/favorites_app_bar_button.dart';
import '../widgets/meal_card.dart';
import '../widgets/random_meal_button.dart';
import '../widgets/search_field.dart';

class MealsScreen extends StatefulWidget {
  const MealsScreen({super.key});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final ApiService _api = ApiService();
  late MealCategory _category;
  bool _initialized = false;

  List<Meal> _allMeals = [];
  List<Meal> _shownMeals = [];
  bool _isLoading = true;
  bool _isSearching = false;
  String? _error;
  String _query = '';
  Timer? _debounce;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _category = ModalRoute.of(context)!.settings.arguments as MealCategory;
      _loadMeals();
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _loadMeals() async {
    try {
      final meals = await _api.getMealsByCategory(_category.name);
      if (!mounted) return;
      setState(() {
        _allMeals = meals;
        _shownMeals = meals;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Не можам да ги вчитам јадењата.\nПровери ја интернет конекцијата.';
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _retry() {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    _loadMeals();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _query = value.trim();
    if (_query.isEmpty) {
      setState(() {
        _shownMeals = _allMeals;
        _isSearching = false;
      });
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 400), () => _search(_query));
  }

  Future<void> _search(String query) async {
    setState(() => _isSearching = true);
    try {
      final results = await _api.searchMealsInCategory(query, _category.name);
      if (!mounted || query != _query) return;
      setState(() => _shownMeals = results);
    } catch (e) {
      if (!mounted || query != _query) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Пребарувањето не успеа. Обиди се повторно.')),
      );
    } finally {
      if (mounted && query == _query) setState(() => _isSearching = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_category.name),
        actions: const [FavoritesAppBarButton(), RandomMealButton()],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: SearchField(
              hint: 'Пребарај во ${_category.name}...',
              onChanged: _onSearchChanged,
            ),
          ),
          if (_isSearching) const LinearProgressIndicator(),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return ErrorView(message: _error!, onRetry: _retry);
    }
    if (_shownMeals.isEmpty) {
      return Center(
        child: Text(
          _query.isEmpty
              ? 'Нема јадења во оваа категорија'
              : 'Нема јадења за „$_query“ во ${_category.name}',
          textAlign: TextAlign.center,
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.8,
      ),
      itemCount: _shownMeals.length,
      itemBuilder: (context, index) {
        return MealCard(meal: _shownMeals[index]);
      },
    );
  }
}
