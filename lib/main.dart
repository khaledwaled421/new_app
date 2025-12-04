import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'models/user.dart';
 // تأكد من أن هذا السطر تم حذفه أو تصحيحه
import 'providers/user_provider.dart';
import 'screens/user_list_screen.dart';

void main() async {
  // 1. Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Initialize Hive
  await Hive.initFlutter();

  // 3. Register the generated adapter
  // تأكد من أنك تستورد UserAdapter عبر 'models/user.dart' فقط
  Hive.registerAdapter(UserAdapter());

  // 4. Run the app wrapped in the ChangeNotifierProvider
  runApp(
    ChangeNotifierProvider(
      create: (context) {
        final provider = UserProvider();
        // استدعاء loadUsers مباشرة عند إنشاء المزود
        provider.loadUsers(); 
        return provider;
      },
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User Management App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // يتم عرض الشاشة الرئيسية مباشرة، وستقوم UserProvider بتحميل البيانات
      home: const UserListScreen(),
    );
  }
}
