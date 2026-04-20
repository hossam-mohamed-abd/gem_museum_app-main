import 'package:flutter/material.dart';
import 'package:gem_museum_app/services/hieroglyph_service.dart';
import '../models/hieroglyph_model.dart';

class HieroglyphController extends ChangeNotifier {
  final List<HieroglyphModel> _allHieroglyphs = [];

  List<HieroglyphModel> visibleHieroglyphs = [];

  String _searchQuery = "";
  String _selectedCategory = "All";
  String get selectedCategory => _selectedCategory;
  final HieroglyphService _service = HieroglyphService();
  bool isLoading = true;

  void setData(List<HieroglyphModel> data) {
    _allHieroglyphs.clear();
    _allHieroglyphs.addAll(data);

    _applyFilters();
  }

  void discoverNewSymbols() {
    _allHieroglyphs.shuffle();

    _applyFilters();
  }

  void searchHieroglyphs(String query) {
    _searchQuery = query.toLowerCase();

    _applyFilters();
  }

  void selectCategory(String category) {
    _selectedCategory = category;

    _applyFilters();
  }

  void _applyFilters() {
    List<HieroglyphModel> filtered = _allHieroglyphs;

    if (_selectedCategory != "All") {
      filtered = filtered.where((glyph) {
        return glyph.category == _selectedCategory;
      }).toList();
    }

    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((glyph) {
        return glyph.name.toLowerCase().contains(_searchQuery) ||
            glyph.category.toLowerCase().contains(_searchQuery);
      }).toList();
    }

    final shuffled = List<HieroglyphModel>.from(filtered)..shuffle();
    visibleHieroglyphs = shuffled.take(50).toList();

    notifyListeners();
  }

  Future<void> loadHieroglyphs() async {
    isLoading = true;
    notifyListeners();

    final data = await _service.loadHieroglyphs();

    _allHieroglyphs.clear();
    _allHieroglyphs.addAll(data);

    _applyFilters();

    isLoading = false;
    notifyListeners();
  }
}
