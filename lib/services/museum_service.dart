import 'dart:math';
import 'package:dio/dio.dart';
import '../core/network/dio_client.dart';
import '../models/event_model.dart';
import '../models/artifact_model.dart';

class MuseumService {
  final Dio _dio = DioClient.dio;

  final Map<String, dynamic> _cache = {};

  Future<List<dynamic>> _fetchObjects(String query, int limit) async {
    try {
      final search = await _dio.get(
        "/search",
        queryParameters: {"hasImages": true, "q": query},
      );

      final List ids = List.from(search.data["objectIDs"] ?? []);

      if (ids.isEmpty) return [];

      ids.shuffle(Random());

      /// ناخد ids أكثر شوية علشان الصور المكسورة
      final selectedIds = ids.take(limit * 2).toList();

      final futures = selectedIds.map((id) async {
        final idStr = id.toString();

        if (_cache.containsKey(idStr)) {
          return _cache[idStr];
        }

        try {
          final res = await _dio.get("/objects/$id");

          final data = res.data;

          final image = data["primaryImageSmall"];

          if (image == null || image.isEmpty) return null;

          _cache[idStr] = data;

          return data;
        } catch (_) {
          return null;
        }
      }).toList();

      final results = await Future.wait(futures);

      return results.whereType<Map<String, dynamic>>().take(limit).toList();
    } catch (_) {
      return [];
    }
  }

  /// EVENTS
  Future<List<EventModel>> fetchEvents() async {
    final objects = await _fetchObjects("pharaoh", 17);

    return objects.map((data) {
      final culture = data["culture"] ?? "Egyptian";
      final period = data["objectDate"] ?? "Ancient Era";

      return EventModel(
        id: data["objectID"].toString(),
        title: data["title"] ?? "Ancient Artifact",
        date: period,
        image: data["primaryImageSmall"],
        culture: culture,
        description:
            "A remarkable artifact from the $culture civilization dating back to the $period.",
      );
    }).toList();
  }

  /// ARTIFACTS
  Future<List<ArtifactModel>> fetchArtifacts() async {
    final objects = await _fetchObjects("egyptian", 17);

    return objects.map((data) {
      final culture = data["culture"] ?? "Egyptian";
      final period = data["objectDate"] ?? "Ancient Era";

      return ArtifactModel(
        id: data["objectID"].toString(),
        title: data["title"] ?? "Ancient Artifact",
        period: period,
        image: data["primaryImageSmall"],
        culture: culture,
        description:
            "An artifact from the $culture civilization dating back to the $period.",
      );
    }).toList();
  }

  /// HOME (parallel loading)
  Future<Map<String, dynamic>> fetchHomeData() async {
    final results = await Future.wait([fetchEvents(), fetchArtifacts()]);

    return {"events": results[0], "artifacts": results[1]};
  }
}
