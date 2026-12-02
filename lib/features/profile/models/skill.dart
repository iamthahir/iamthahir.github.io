/// A skill with a proficiency level shown as a progress bar.
class Skill {
  const Skill({
    required this.title,
    required this.percentage,
    required this.icon,
  });

  final String title;

  /// Proficiency between 0.0 and 1.0.
  final double percentage;

  /// Image asset path.
  final String icon;
}
