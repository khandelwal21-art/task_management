import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'controllers/auth_controller.dart';
import 'controllers/theme_controller.dart';
import 'controllers/task_controller.dart';
import 'controllers/expense_controller.dart';
import 'controllers/salary_controller.dart';
import 'controllers/employee_controller.dart';
import 'views/auth/login_screen.dart';
import 'views/main_screen.dart';
import 'utils/app_colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  
  // Initialize controllers
  Get.put(AuthController());
  Get.put(ThemeController());
  Get.put(TaskController());
  Get.put(ExpenseController());
  Get.put(SalaryController());
  Get.put(EmployeeController());
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    
    return Obx(() => GetMaterialApp(
      title: 'Task Management',
      theme: ThemeData(
        primaryColor: AppColors.primary,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        textTheme: GoogleFonts.poppinsTextTheme(),
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        cardColor: AppColors.surface,
      ),
      darkTheme: ThemeData.dark().copyWith(
        primaryColor: AppColors.primary,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
        scaffoldBackgroundColor: Color(0xFF121212),
        cardColor: Color(0xFF1E1E1E),
      ),
      themeMode: themeController.themeMode.value,
      home: AuthWrapper(),
      debugShowCheckedModeBanner: false,
    ));
  }
}

class AuthWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    
    return Obx(() => authController.isLoggedIn.value 
        ? MainScreen() 
        : LoginScreen());
  }
}
