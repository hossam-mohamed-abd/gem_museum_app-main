class TourModel {
  final String id;
  final String title;
  final String description;
  final String longDescription;
  final String image;
  final String location;

  /// artifacts المرتبطة بالجولة
  final List<String> artifactIds;

  const TourModel({
    required this.id,
    required this.title,
    required this.description,
    required this.longDescription,
    required this.image,
    required this.location,
    required this.artifactIds,
  });
}