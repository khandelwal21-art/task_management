import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AuthController extends GetxController {
  final _storage = GetStorage();
  final RxBool isLoggedIn = false.obs;
  final RxString currentUser = ''.obs;
  final RxString userEmail = ''.obs;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  void checkLoginStatus() {
    final user = _storage.read('current_user');
    final email = _storage.read('user_email');
    if (user != null && email != null) {
      currentUser.value = user;
      userEmail.value = email;
      isLoggedIn.value = true;
    }
  }

  Future<bool> login(String email, String password) async {
    // Simulate login validation
    if (email.isNotEmpty && password.length >= 6 && email.contains('@')) {
      final name = email.split('@')[0];
      currentUser.value = name;
      userEmail.value = email;
      isLoggedIn.value = true;
      
      await _storage.write('current_user', name);
      await _storage.write('user_email', email);
      
      return true;
    }
    return false;
  }

  Future<bool> register(String email, String password) async {
    // Simulate registration validation
    if (email.isNotEmpty && password.length >= 6 && email.contains('@')) {
      final name = email.split('@')[0];
      currentUser.value = name;
      userEmail.value = email;
      isLoggedIn.value = true;
      
      await _storage.write('current_user', name);
      await _storage.write('user_email', email);
      
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    currentUser.value = '';
    userEmail.value = '';
    isLoggedIn.value = false;
    
    await _storage.remove('current_user');
    await _storage.remove('user_email');
  }

  String getGreeting() {
    final hour = DateTime.now().hour;
    String greeting;
    
    if (hour < 12) {
      greeting = 'Good Morning';
    } else if (hour < 17) {
      greeting = 'Good Afternoon';
    } else {
      greeting = 'Good Evening';
    }
    
    return '$greeting, ${currentUser.value}!';
  }
}
