import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../models/artifact_model.dart';
import '../services/museum_service.dart';

class HomeController extends ChangeNotifier {
  /// MENU STATE
  bool _menuOpen = false;

  bool get menuOpen => _menuOpen;

  void toggleMenu() {
    _menuOpen = !_menuOpen;
    notifyListeners();
  }

  /// NAVIGATION
  void navigate(BuildContext context, String route) {
    if (ModalRoute.of(context)?.settings.name == route) return;

    Navigator.pushNamedAndRemoveUntil(context, route, (route) => false);
  }

  /// API SERVICE
  final MuseumService _service = MuseumService();

  /// HOME DATA
  List<EventModel> events = [];
  List<ArtifactModel> artifacts = [];

  bool isLoading = false;

  /// LOAD HOME DATA
  Future<void> loadHomeData({bool forceRefresh = false}) async {
    /// منع طلبات متعددة
    if (isLoading) return;

    /// caching
    if (!forceRefresh && events.isNotEmpty && artifacts.isNotEmpty) {
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      final data = await _service.fetchHomeData();

      events = List<EventModel>.from(data["events"] ?? []);
      artifacts = List<ArtifactModel>.from(data["artifacts"] ?? []);
    } catch (e) {
      debugPrint("Home load error: $e");
    }

    isLoading = false;
    notifyListeners();
  }
}
