/// A certificate or experience letter.
class Certificate {
  const Certificate({
    required this.name,
    required this.organization,
    required this.date,
    required this.skills,
    required this.credential,
  });

  final String name;
  final String organization;
  final String date;
  final String skills;

  /// URL of the credential document.
  final String credential;
}
