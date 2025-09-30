import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthScreen(),
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final controller = TextEditingController();

  // Оголошуємо border як змінну
  OutlineInputBorder get border => OutlineInputBorder(
    borderSide: const BorderSide(
      width: 0,
      color: Colors.transparent,
    ),
    borderRadius: BorderRadius.circular(10),
  );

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
                // Додайте правильний шлях до вашого зображення
                Image.asset("assets/images/image2.png"),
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
                TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    border: border,
                    enabledBorder: border,
                    focusedBorder: border,
                    filled: true,
                    fillColor: const Color(0xFFF3F1F1),
                    hintText: "Введіть імя...",
                    suffixIcon: IconButton(
                      onPressed: controller.text.isEmpty ? null : () {
                      // Додайте логіку для кнопки
                    },)
                  ),
                  onChanged: (value) {
                    setState(() {});
                  },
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
                  onPressed: controller.text.isEmpty ? null : () {
                    // Додайте логіку для кнопки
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

  // Не забудьте видалити контролер при видаленні віджета
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}