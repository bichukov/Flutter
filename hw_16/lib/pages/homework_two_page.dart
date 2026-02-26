import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeworkTwoPage extends StatelessWidget {
  const HomeworkTwoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Задание 2'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Это страница задания 2',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),

            // Кнопка возврата на главную
            ElevatedButton(
              onPressed: () => context.go('/home'),
              child: const Text('Вернуться на главную'),
            ),
          ],
        ),
      ),
    );
  }
}