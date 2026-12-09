import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/counter_button.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  // The counter starts from zero
  int counter = 0;

  // Increase the counter by one
  void increment() {
    setState(() {
      counter++;
    });
  }

  // Decrease the counter without going below zero
  void decrement() {
    if (counter > 0) {
      setState(() {
        counter--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // App header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.coralLight,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.calculate_rounded,
                      color: AppColors.coral,
                      size: 26,
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Simple Counter',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        'Keep it counting.',
                        style: TextStyle(
                          color: AppColors.textLight,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const Spacer(),

              // Counter display
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 48,
                  horizontal: 24,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    const Text(
                      'CURRENT COUNT',
                      style: TextStyle(
                        color: AppColors.textLight,
                        fontSize: 12,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 20),

                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      transitionBuilder: (child, animation) {
                        return ScaleTransition(
                          scale: animation,
                          child: child,
                        );
                      },
                      child: Text(
                        '$counter',
                        key: ValueKey<int>(counter),
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 100,
                          fontWeight: FontWeight.bold,
                          height: 1,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.coralLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        counter == 0
                            ? 'Ready to start'
                            : '$counter ${counter == 1 ? 'step' : 'steps'} counted',
                        style: const TextStyle(
                          color: AppColors.coral,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Increment and decrement buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CounterButton(
                    icon: Icons.remove_rounded,
                    onPressed: decrement,
                  ),

                  const SizedBox(width: 24),

                  CounterButton(
                    icon: Icons.add_rounded,
                    onPressed: increment,
                    isPrimary: true,
                  ),
                ],
              ),

              const SizedBox(height: 18),

              const Text(
                'Tap + to increase or − to decrease',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textLight,
                  fontSize: 13,
                ),
              ),

              const Spacer(),

              // Footer
              const Text(
                'A little progress every day.',
                style: TextStyle(
                  color: AppColors.textLight,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
