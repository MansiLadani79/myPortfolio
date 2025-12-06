import 'package:get/get.dart';
import '../models/project_model.dart';
import '../models/skill_model.dart';
import '../models/experience_model.dart';
import '../models/contact_model.dart';
import '../constants/app_data.dart';

class PortfolioController extends GetxController {
  // Observable lists
  final RxList<SkillModel> skills = <SkillModel>[].obs;
  final RxList<ProjectModel> projects = <ProjectModel>[].obs;
  final RxList<ExperienceModel> experiences = <ExperienceModel>[].obs;
  final RxList<ContactModel> contacts = <ContactModel>[].obs;

  // Loading states
  final RxBool isLoading = false.obs;

  // Selected project for detail view
  final Rx<ProjectModel?> selectedProject = Rx<ProjectModel?>(null);

  @override
  void onInit() {
    super.onInit();
    loadPortfolioData();
  }

  // Load all portfolio data
  void loadPortfolioData() {
    isLoading.value = true;
    
    // Simulate API call delay
    Future.delayed(const Duration(milliseconds: 500), () {
      skills.value = AppData.getSkills();
      projects.value = AppData.getProjects();
      experiences.value = AppData.getExperiences();
      contacts.value = AppData.getContacts();
      isLoading.value = false;
    });
  }

  // Get skills by category
  List<SkillModel> getSkillsByCategory(String category) {
    return skills.where((skill) => skill.category == category).toList();
  }

  // Get projects by category
  List<ProjectModel> getProjectsByCategory(String category) {
    return projects.where((project) => project.category == category).toList();
  }

  // Select project
  void selectProject(ProjectModel project) {
    selectedProject.value = project;
  }

  // Clear selected project
  void clearSelectedProject() {
    selectedProject.value = null;
  }

  // Refresh data
  void refreshData() {
    loadPortfolioData();
  }
}

