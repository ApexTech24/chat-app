import 'package:chatapp/ViewModels/auth_viewmodel.dart';
import 'package:chatapp/ViewModels/chat_viewmodel.dart';
import 'package:chatapp/ViewModels/chat_list_viewmodel.dart';
import 'package:chatapp/Views/auth/login_page.dart';
import 'package:chatapp/Views/chat/chat_list_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/di/locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  setupLocator();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => ChatListViewModel()),
        ChangeNotifierProvider(create: (_) => ChatViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Chat App',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: RootPage(),
      ),
    );
  }
}

class RootPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AuthViewModel>(context);
    if (vm.user != null) {
      return ChatListPage(currentUserId: vm.user!.uid);
    } else {
      return LoginPage();
    }
  }
}