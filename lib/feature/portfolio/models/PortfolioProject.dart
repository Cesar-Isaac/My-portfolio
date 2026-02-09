// models/PortfolioProject.dart
class PortfolioProject {
  final String title;
  final String subtitle;
  final String description;
  final String imagePath;
  final String downloadUrl;
  final String githubUrl;

  const PortfolioProject({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imagePath,
    required this.githubUrl,
    required this.downloadUrl,
  });
}
