import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'firebase_options.dart';

export 'app.dart';
export 'screens/add_pet_screen.dart';
export 'screens/chatbot_screen.dart';
export 'screens/create_session_screen.dart';
export 'screens/edit_pet_screen.dart';
export 'screens/health_screen.dart';
export 'screens/home_screen.dart';
export 'screens/pet_profile_screen.dart';
export 'screens/scan_review_screen.dart';
export 'screens/scan_pet_screen.dart';
export 'screens/sign_in_screen.dart';
export 'screens/take_pet_photo_screen.dart';
export 'screens/urgent_care_screen.dart';
export 'screens/vet_booking_confirmation_screen.dart';
export 'screens/sign_up_screen.dart';
export 'screens/symptom_chat_screen.dart';
export 'screens/symptom_assessment_result_screen.dart';
export 'screens/visible_condition_scan_review_screen.dart';
export 'screens/visible_condition_scan_screen.dart';
export 'screens/vets_screen.dart';
export 'screens/welcome_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const PetCareApp());
}
