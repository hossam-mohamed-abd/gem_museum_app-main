import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../services/museum_service.dart';
import 'home_controller.dart';

class EventsController extends ChangeNotifier {

  final MuseumService _service = MuseumService();

  List<EventModel> events = [];

  bool isLoading = false;

  Future<void> loadEvents(HomeController homeController) async {

    /// لو HomeController عنده بيانات بالفعل
    if (homeController.events.isNotEmpty) {
      events = homeController.events;
      notifyListeners();
      return;
    }

    isLoading = true;
    notifyListeners();

    events = await _service.fetchEvents();

    isLoading = false;
    notifyListeners();
  }
}