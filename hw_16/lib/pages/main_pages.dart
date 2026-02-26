import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainPages extends StatelessWidget {
  const MainPages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Главная'),
        backgroundColor: Colors.lime[600],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Добро пожаловать!',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => context.go('/home/homework1'),
              child: const Text('Перейти к заданию 1'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () => context.go('/home/homework2'),
              child: const Text('Перейти к заданию 2'),
            ),
          ],
        ),
      ),
    );
  }
}