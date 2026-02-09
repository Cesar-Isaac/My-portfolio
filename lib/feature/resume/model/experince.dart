class ExperienceModel {
  final String title;
  final String company;
  final String date;
  final String description;
  final String? link;

  const ExperienceModel({
    required this.title,
    required this.company,
    required this.date,
    required this.description,
    this.link,
  });
}
