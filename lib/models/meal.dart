// Кратка верзија на јадење, за листата/grid-от (filter.php и search.php)
class Meal {
  final String id;
  final String name;
  final String thumbnail;

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
  });

  Meal.fromJson(Map<String, dynamic> data)
      : id = data['idMeal'],
        name = data['strMeal'],
        thumbnail = data['strMealThumb'];

  // Со истите клучеви како API-то, за да може пак да се прочита со fromJson
  Map<String, dynamic> toJson() => {
        'idMeal': id,
        'strMeal': name,
        'strMealThumb': thumbnail,
      };
}
