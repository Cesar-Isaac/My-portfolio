import '../model/experince.dart';
import '../model/skills.dart';

final List<ExperienceModel> experiences = [
  const ExperienceModel(
    title: 'Flutter Developer Intern',
    company: ' IXCoders (Tamkeen)',
    date: '16/8/2024   -    20/8/2025 ',
    description:
    'Completed a hands-on Flutter development training covering key topics such as state management with GetX, RESTful API integration, local data persistence (GetStorage/ SharedPreferences /SQFlite), and building responsive UIs using modern design principles. The training also introduced a wide range of tools and best practices that empower developers to become professional, production-ready Flutter engineers. Additionally, gained experience in implementing multi-language support using the Easy Localization package to create fully localized and globally accessible applications. I have letter of recommendation from tamkeen',
  ),
];

final certificates = [
  ExperienceModel(
    title: 'Mobile Software Developer – Experience Certificate',
    company: 'IXCoders (Tamkeen)',
    date: '16/8/2024 - 20/8/2025',
    description:
    'This letter is issued by IXCoders(Tamkeen)  as a recommendation for Mr. Cesar Isaac. He demonstrated strong technical skills, professionalism, and commitment during his work as a Part-time Mobile Software Developer. We confidently recommend him for future opportunities in mobile application developmen',
    link:
    'https://drive.google.com/file/d/1foP75ibW-mPD0dxHRq1lxjxye3IfOOjb/view?usp=drivesdk',
  ),
];
final flutterTechnicalSkills = SkillModel(
  title: 'Technical Skills – Flutter',
  points: const [
    'Deeply proficient in Dart language concepts, OOP, and problem solving.',
    'Implemented local data storage using GetStorage and SQLite (sqflite) for complex data management.',
    'Used SharedPreferences for simple key–value storage.',
    'Integrated RESTful APIs using Dio with structured data models and clean architecture.',
    'Applied clear separation of concerns between models, services, and controllers.',
    'Skilled in state management using GetX and Bloc/Cubit.',
    'Leveraged GetX for navigation and dependency injection.',
    'Developed responsive UI/UX using MediaQuery, LayoutBuilder, and adaptive design techniques.',
    'Experienced in animations and localization (multi-language support).',
    'Implemented secure token storage with refresh token handling.',
    'Writes clean, maintainable, and scalable Flutter code following best practices.',
    'Proficient with Git, GitHub, Postman, VS Code, and Android Studio.',
  ],
);


