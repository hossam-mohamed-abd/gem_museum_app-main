import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/hieroglyph_model.dart';

class HieroglyphService {
  Future<List<HieroglyphModel>> loadHieroglyphs() async {
    final String jsonString = await rootBundle.loadString(
      'assets/data/hieroglyphs_dataset_700.json',
    );
    final List<dynamic> jsonData = json.decode(jsonString);
    return jsonData
        .map((item) => HieroglyphModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
