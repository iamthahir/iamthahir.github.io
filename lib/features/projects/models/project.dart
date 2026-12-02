/// A portfolio project.
class Project {
  const Project({
    required this.name,
    required this.description,
    required this.image,
    required this.link,
  });

  final String name;
  final String description;

  /// Screenshot asset path.
  final String image;

  /// Source / details URL.
  final String link;
}
