import 'package:get/get_navigation/src/routes/get_route.dart';

import '../../screens/add_pet/view/add_pet_screen.dart';
import '../../screens/login/view/login_screen.dart';
import '../../screens/pet_list/view/pet_list_screen.dart';
import '../../screens/register/view/register_screen.dart';
import 'app_routes.dart';

class AppScreens {
  static final pages = [
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.register, page: () => const RegisterScreen()),
    GetPage(name: AppRoutes.pets, page: () => const PetListScreen()),
    GetPage(name: AppRoutes.addPet, page: () => const AddPetScreen()),
  ];
}