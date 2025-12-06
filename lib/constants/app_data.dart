import '../models/project_model.dart';
import '../models/skill_model.dart';
import '../models/experience_model.dart';
import '../models/contact_model.dart';

class AppData {
  // Personal Information
  static const String name = 'Mansil Ladani';
  static const String title = 'Flutter Developer';
  static const String bio =
      'I am a passionate Flutter developer with expertise in building cross-platform mobile applications. '
      'I love creating beautiful, user-friendly interfaces and writing clean, maintainable code.';
  static const String location = 'City, Country';
  static const String profileImageUrl = '';
  static const String profileImageAsset = 'assets/images/manc.jpeg';

  // Skills Data
  static List<SkillModel> getSkills() {
    return [
      SkillModel(
        id: '1',
        name: 'Flutter',
        proficiency: 0.9,
        category: 'Framework',
        icon: '🎯',
      ),
      SkillModel(
        id: '2',
        name: 'Dart',
        proficiency: 0.85,
        category: 'Language',
        icon: '💙',
      ),
      SkillModel(
        id: '3',
        name: 'GetX',
        proficiency: 0.8,
        category: 'State Management',
        icon: '⚡',
      ),
      SkillModel(
        id: '4',
        name: 'Firebase',
        proficiency: 0.75,
        category: 'Backend',
        icon: '🔥',
      ),
      SkillModel(
        id: '5',
        name: 'REST APIs',
        proficiency: 0.8,
        category: 'Backend',
        icon: '🌐',
      ),
      SkillModel(
        id: '6',
        name: 'Git',
        proficiency: 0.85,
        category: 'Tools',
        icon: '📦',
      ),
      SkillModel(
        id: '7',
        name: 'UI/UX Design',
        proficiency: 0.7,
        category: 'Design',
        icon: '🎨',
      ),
      SkillModel(
        id: '8',
        name: 'Problem Solving',
        proficiency: 0.9,
        category: 'Soft Skills',
        icon: '🧩',
      ),
    ];
  }

  // Projects Data
  static List<ProjectModel> getProjects() {
    return [
      ProjectModel(
        id: '1',
        title: 'Car Service Hub',
        description:
            'Comprehensive car service booking app with real-time tracking, service history, and mechanic ratings.',
        imageUrl:
            'https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=400',
        githubUrl: 'https://github.com/yourusername/car-service-app',
        liveUrl:
            'https://play.google.com/store/apps/details?id=com.example.carservice',
        technologies: ['Flutter', 'Firebase', 'GetX', 'Google Maps', 'Stripe'],
        category: 'Mobile App',
        screenshots: [
          'https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=400',
          'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=400',
          'https://images.unsplash.com/photo-1502877338535-766e1452684a?w=400',
          'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=400',
          'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
          'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=400',
          'https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=400',
          'https://images.unsplash.com/photo-1502877338535-766e1452684a?w=400',
          'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
          'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=400',
        ],
        detailedDescription:
            'Car Service Hub is a complete mobile solution for car owners to book, track, and manage vehicle services. '
            'Features include real-time service tracking, appointment scheduling, service history management, '
            'mechanic ratings and reviews, in-app payment processing, and push notifications for service updates.',
        features: [
          'Book service appointments with preferred mechanics',
          'Real-time service tracking and status updates',
          'Complete service history and records',
          'Mechanic ratings and reviews system',
          'Secure in-app payment integration',
          'Push notifications for service reminders',
          'Vehicle profile management',
        ],
      ),
      ProjectModel(
        id: '2',
        title: 'E-Commerce Pro',
        description:
            'Full-featured e-commerce mobile application with user authentication, product catalog, shopping cart, and payment integration.',
        imageUrl:
            'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=400',
        githubUrl: 'https://github.com/yourusername/ecommerce-app',
        liveUrl:
            'https://play.google.com/store/apps/details?id=com.example.ecommerce',
        technologies: ['Flutter', 'Firebase', 'GetX', 'Stripe', 'REST API'],
        category: 'Mobile App',
        screenshots: [
          'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=400',
          'https://images.unsplash.com/photo-1472851294608-062f824d29cc?w=400',
          'https://images.unsplash.com/photo-1556742111-a301076d9d18?w=400',
          'https://images.unsplash.com/photo-1472851294608-062f824d29cc?w=400',
          'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=400',
          'https://images.unsplash.com/photo-1472851294608-062f824d29cc?w=400',
          'https://images.unsplash.com/photo-1556742111-a301076d9d18?w=400',
          'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=400',
          'https://images.unsplash.com/photo-1472851294608-062f824d29cc?w=400',
          'https://images.unsplash.com/photo-1556742111-a301076d9d18?w=400',
        ],
        detailedDescription:
            'E-Commerce Pro is a comprehensive shopping platform with advanced features including product search and filtering, '
            'wishlist functionality, cart management, multiple payment options, order tracking, and customer reviews. '
            'Built with modern UI/UX principles for optimal user experience.',
        features: [
          'Advanced product search and filtering',
          'Wishlist and favorites management',
          'Shopping cart with quantity management',
          'Multiple payment gateway integration',
          'Order tracking and history',
          'Product reviews and ratings',
          'User profile and preferences',
          'Push notifications for offers and orders',
        ],
      ),
      ProjectModel(
        id: '3',
        title: 'Dating Connect',
        description:
            'Modern dating app with smart matching algorithm, chat functionality, and profile verification.',
        imageUrl:
            'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=400',
        githubUrl: 'https://github.com/yourusername/dating-app',
        liveUrl:
            'https://play.google.com/store/apps/details?id=com.example.dating',
        technologies: [
          'Flutter',
          'Firebase',
          'GetX',
          'Socket.io',
          'Cloudinary',
        ],
        category: 'Mobile App',
        screenshots: [
          'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=400',
          'https://images.unsplash.com/photo-1577563908411-5077b6dc7624?w=400',
          'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=400',
          'https://images.unsplash.com/photo-1577563908411-5077b6dc7624?w=400',
          'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=400',
          'https://images.unsplash.com/photo-1577563908411-5077b6dc7624?w=400',
          'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=400',
          'https://images.unsplash.com/photo-1577563908411-5077b6dc7624?w=400',
          'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=400',
          'https://images.unsplash.com/photo-1577563908411-5077b6dc7624?w=400',
        ],
        detailedDescription:
            'Dating Connect is a feature-rich dating application that helps people find meaningful connections. '
            'The app includes intelligent matching algorithms, real-time chat, video calls, profile verification, '
            'and advanced privacy controls to ensure a safe and enjoyable experience.',
        features: [
          'Smart matching algorithm based on preferences',
          'Real-time chat and messaging',
          'Video and voice call integration',
          'Profile verification system',
          'Advanced privacy and security controls',
          'Location-based matching',
          'Interest-based discovery',
          'Block and report functionality',
        ],
      ),
      ProjectModel(
        id: '4',
        title: 'LearnX - 10th Standard',
        description:
            'Comprehensive learning app for 10th standard students with interactive lessons, quizzes, and progress tracking.',
        imageUrl:
            'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=400',
        githubUrl: 'https://github.com/yourusername/learning-app',
        liveUrl:
            'https://play.google.com/store/apps/details?id=com.example.learnx',
        technologies: [
          'Flutter',
          'Firebase',
          'GetX',
          'Video Player',
          'PDF Viewer',
        ],
        category: 'Mobile App',
        screenshots: [
          'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=400',
          'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=400',
          'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=400',
          'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=400',
          'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=400',
          'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=400',
          'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=400',
          'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=400',
          'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=400',
          'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=400',
        ],
        detailedDescription:
            'LearnX is an educational platform specifically designed for 10th standard students. '
            'It offers comprehensive study materials, interactive video lessons, practice quizzes, '
            'mock tests, progress tracking, and personalized learning paths to help students excel in their board exams.',
        features: [
          'Interactive video lessons for all subjects',
          'Chapter-wise practice quizzes',
          'Mock test series for board exams',
          'Progress tracking and analytics',
          'Downloadable study materials and PDFs',
          'Doubts and queries section',
          'Reminder notifications for study schedules',
          'Offline mode for downloaded content',
        ],
      ),
      ProjectModel(
        id: '5',
        title: 'HealthCare Plus',
        description:
            'Complete healthcare app with doctor appointments, telemedicine, health records, and medication reminders.',
        imageUrl:
            'https://images.unsplash.com/photo-1576091160399-112ba8d25d1f?w=400',
        githubUrl: 'https://github.com/yourusername/healthcare-app',
        liveUrl:
            'https://play.google.com/store/apps/details?id=com.example.healthcare',
        technologies: ['Flutter', 'Firebase', 'GetX', 'WebRTC', 'Health APIs'],
        category: 'Mobile App',
        screenshots: [
          'https://images.unsplash.com/photo-1576091160399-112ba8d25d1f?w=400',
          'https://images.unsplash.com/photo-1577896851231-70ef18881754?w=400',
          'https://images.unsplash.com/photo-1576091160399-112ba8d25d1f?w=400',
          'https://images.unsplash.com/photo-1577896851231-70ef18881754?w=400',
          'https://images.unsplash.com/photo-1576091160399-112ba8d25d1f?w=400',
          'https://images.unsplash.com/photo-1577896851231-70ef18881754?w=400',
          'https://images.unsplash.com/photo-1576091160399-112ba8d25d1f?w=400',
          'https://images.unsplash.com/photo-1577896851231-70ef18881754?w=400',
          'https://images.unsplash.com/photo-1576091160399-112ba8d25d1f?w=400',
          'https://images.unsplash.com/photo-1577896851231-70ef18881754?w=400',
        ],
        detailedDescription:
            'HealthCare Plus is a comprehensive healthcare management application that connects patients with healthcare providers. '
            'Features include online doctor consultations, appointment booking, digital health records, medication reminders, '
            'lab test booking, and health tracking to help users manage their health effectively.',
        features: [
          'Book appointments with doctors and specialists',
          'Video consultations and telemedicine',
          'Digital health records and prescriptions',
          'Medication reminders and tracking',
          'Lab test booking and results',
          'Health metrics tracking (BP, Sugar, etc.)',
          'Emergency contact and SOS features',
          'Health tips and articles',
        ],
      ),
    ];
  }

  // Experience Data
  static List<ExperienceModel> getExperiences() {
    return [
      ExperienceModel(
        id: '1',
        company: 'AppApe Technologies',
        position: 'Jr Flutter Developer',
        description: 'Developing mobile app development projects',
        startDate: '2025-04',
        endDate: null,
        isCurrent: true,
        responsibilities: [
          'Developed and maintained multiple Flutter applications',
          'Integrated REST APIs and third-party services',
          'Implemented best practices and code reviews',
          'Learning Machine Learning and AI in Flutter project ',
        ],
      ),
      ExperienceModel(
        id: '2',
        company: 'Initiotechmedia',
        position: 'Flutter Developer Intern',
        description:
            'Developing mobile app development projects and learning Flutter',
        startDate: '2025-01',
        endDate: '20211-03',
        isCurrent: false,
        responsibilities: [
          'Developed 3+ mobile apps and learning Flutter concepts',
          'Integrated Firebase for authentication and database',
          'Learning convert figma to flutter',
        ],
      ),
    ];
  }

  // Contact Data
  static List<ContactModel> getContacts() {
    return [
      ContactModel(
        id: '1',
        type: 'email',
        value: 'mansiflutter79@gmail.com',
        icon: '📧',
        url: 'mailto:mansiflutter79@gmail.com',
      ),
      ContactModel(
        id: '2',
        type: 'linkedin',
        value: 'www.linkedin.com/in/mansiladani',
        icon: '💼',
        url: 'https://www.linkedin.com/in/mansiladani/',
      ),
      // ContactModel(
      //   id: '3',
      //   type: 'github',
      //   value: 'github.com/yourusername',
      //   icon: '🐙',
      //   url: 'https://github.com/yourusername',
      // ),
      // ContactModel(
      //   id: '4',
      //   type: 'whatsapp',
      //   value: '+91 9823000000',
      //   icon: '🐦',
      //   url: 'https://wa.me/+919823000000',
      // ),
    ];
  }
}
