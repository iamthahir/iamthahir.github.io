import 'package:thahir_portfolio/features/certifications/models/certificate.dart';

const String _internshipSkills =
    "Developed a solid understanding of Flutter framework fundamentals and building UI's · Utilized debugging tools to identify and fix issues in the code · Developed problem-solving skills by troubleshooting and resolving issues · Explored different state management solutions in Flutter, such as Provider, Bloc · Implemented navigation within the app using Flutter's navigation system · Designed and implemented user interfaces using Flutter's widget system · Gained experience in testing Flutter applications, including unit testing and widget testing · Emphasized the importance of writing clear and concise code documentation · Used Git for version control, collaborated with a team, and understood Git workflows · Worked on creating responsive and visually appealing designs · Integrated with RESTful APIs to fetch and display data in the Flutter application · Acquired proficiency in Dart programming language, the language used in Flutter development";

/// Certificates shown in the "Certifications" grid.
const List<Certificate> certificates = [
  Certificate(
    name: 'Software Engineer',
    organization: 'Voicene Technolory LLP',
    date: 'MAR 2023',
    skills:
        'Flutter · Darts · REST APIs · Bloc cubit · State Management · Front-end Development · Firebase · Experience in UI/UX design · Payment Gateways',
    credential:
        'https://drive.google.com/file/d/1sFkrJpM3fKKOL8IIlsHe9tq37FE3mkVD/view?usp=sharing',
  ),
  Certificate(
    name: 'Flutter Developer',
    organization: 'Appsync Designs LLP',
    date: 'OCT 2021',
    skills:
        'Knowledge of the lifecycle of a Flutter widget and how to manage it effectively · Ability to troubleshoot issues and solve problems independently · Understanding routing and navigation patterns in Flutter · Proficiency in debugging Flutter applications using tools like DevTools · Understanding of asynchronous programming with Futures and Streams · Building responsive and visually appealing user interfaces using Flutter · Fetching data from APIs using packages like http or Dio · Knowledge of common Flutter widgets and their usage · Understanding the Flutter framework and its architecture · A mindset for continuous learning and staying updated with the latest Flutter and Dart features · Basic understanding of deploying Flutter applications to app stores (Google Play Store) · Basic knowledge of local storage options in Flutter, such as shared preferences for data persistence · Experience with version control using Git for code collaboration and tracking changes · Implementing navigation between screens using Navigator · Experience with different state management approaches in Flutter, such as Provider or setState · Knowledge of layout widgets, theming, and styling · Parsing JSON responses and handling API calls asynchronously · Proficiency in Dart, including knowledge of data types, variables, functions, and control flow · widget tree',
    credential:
        'https://drive.google.com/file/d/1fs7Doo1wGufUvXGo3JqrUrT28jwLkrSt/view?usp=sharing',
  ),
  Certificate(
    name: 'Flutter Developer (Internship)',
    organization: 'Cybaze Technologies Pvt Ltd.',
    date: 'MAR 2021',
    skills: _internshipSkills,
    credential:
        'https://drive.google.com/file/d/1PaIt66FySQOS1QDquAmjzp_H4skkyLdu/view?usp=sharing',
  ),
  Certificate(
    name: 'Flutter Developer (Internship)',
    organization: 'Yellow Flock',
    date: 'MAR 2021',
    skills: _internshipSkills,
    credential:
        'https://drive.google.com/file/d/1uR8P2Wo-fs5t9qAlp7csV1UgaPROPqWV/view?usp=sharing',
  ),
];
