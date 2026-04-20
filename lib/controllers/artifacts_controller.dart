import 'package:flutter/material.dart';
import '../models/artifact_model.dart';
import '../services/museum_service.dart';

class ArtifactsController extends ChangeNotifier {
  final MuseumService _service = MuseumService();

  List<ArtifactModel> artifacts = [];

  bool isLoading = false;

  Future<void> loadArtifacts() async {
    isLoading = true;
    notifyListeners();

    artifacts = await _service.fetchArtifacts();

    isLoading = false;
    notifyListeners();
  }
}
