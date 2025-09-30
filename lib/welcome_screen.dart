import 'package:first_app/auth_screen.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.6,
            color: const Color(0xFFFFA451),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset("assets/images/image1.png"),
              ],
            ),
          ),

          Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 56,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Магазин мила",
                  style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFF27214D),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Забираю мило прямо у вас дома перед носом",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF5D577E),
                  ),
                ),
                const SizedBox(height: 56),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: const Color(0xFFFFA451),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    final route = MaterialPageRoute(
                        builder: (_) => AuthScreen()
                    );
                    Navigator.of(context).push(route);
                  },
                  child: const Text('Продовжити'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
