import 'package:flutter/material.dart';
import '../models/name_model.dart';
import '../data/names_repository.dart';
import '../data/user_prefs.dart';

class AppProvider extends ChangeNotifier {
  List<AllahName> _allNames      = [];
  List<AllahName> _filteredNames = [];
  Set<int>        _favorites     = {};
  bool            _isLoading     = true;
  String?         _error;
  NameCategory    _selectedCategory = NameCategory.all;
  String          _searchQuery      = '';
  ScholarKey      _selectedScholar  = ScholarKey.shaarawi;
  bool            _isDarkMode       = false;
  double          _fontScale        = 1.0;
  bool            _dailyNotif       = true;
  AllahName?      _nameOfDay;

  List<AllahName> get allNames        => _allNames;
  List<AllahName> get filteredNames   => _filteredNames;
  Set<int>        get favorites       => _favorites;
  List<AllahName> get favoriteNames   => _allNames.where((n) => _favorites.contains(n.id)).toList();
  bool            get isLoading       => _isLoading;
  String?         get error           => _error;
  NameCategory    get selectedCategory  => _selectedCategory;
  String          get searchQuery       => _searchQuery;
  ScholarKey      get selectedScholar   => _selectedScholar;
  bool            get isDarkMode        => _isDarkMode;
  double          get fontScale         => _fontScale;
  bool            get dailyNotif        => _dailyNotif;
  AllahName?      get nameOfDay         => _nameOfDay;

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    try {
      final results = await Future.wait([
        NamesRepository.loadAll(),
        UserPrefs.getFavorites(),
        UserPrefs.getSelectedScholar(),
        UserPrefs.getDarkMode(),
        UserPrefs.getFontScale(),
        UserPrefs.getDailyNotification(),
      ]);
      _allNames        = results[0] as List<AllahName>;
      _favorites       = results[1] as Set<int>;
      _selectedScholar = results[2] as ScholarKey;
      _isDarkMode      = results[3] as bool;
      _fontScale       = results[4] as double;
      _dailyNotif      = results[5] as bool;
      _nameOfDay       = NamesRepository.nameOfDay(_allNames);
      _applyFilters();
      _error           = null;
    } catch (e) {
      _error = 'خطأ في تحميل البيانات: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setCategory(NameCategory category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    var result = NamesRepository.filterByCategory(_allNames, _selectedCategory);
    result = NamesRepository.search(result, _searchQuery);
    _filteredNames = result;
  }

  Future<void> toggleFavorite(int nameId) async {
    await UserPrefs.toggleFavorite(nameId);
    if (_favorites.contains(nameId)) {
      _favorites.remove(nameId);
    } else {
      _favorites.add(nameId);
    }
    notifyListeners();
  }

  bool isFavorite(int nameId) => _favorites.contains(nameId);

  Future<void> setSelectedScholar(ScholarKey scholar) async {
    _selectedScholar = scholar;
    await UserPrefs.setSelectedScholar(scholar);
    notifyListeners();
  }

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    await UserPrefs.setDarkMode(_isDarkMode);
    notifyListeners();
  }

  Future<void> setFontScale(double scale) async {
    _fontScale = scale;
    await UserPrefs.setFontScale(scale);
    notifyListeners();
  }

  Future<void> setDailyNotif(bool value) async {
    _dailyNotif = value;
    await UserPrefs.setDailyNotification(value);
    notifyListeners();
  }

  Future<int> getRepeatCount(int nameId) => UserPrefs.getRepeatCount(nameId);
}
