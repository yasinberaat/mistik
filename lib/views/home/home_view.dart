import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.backgroundDark,
              AppColors.primaryDarker,
              AppColors.primaryDark,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Mistik Aura',
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Fal Yorumcusu',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          color: AppColors.accentGoldLight,
                        ),
                  ),
                  const SizedBox(height: 80),
                  _buildCoffeeFortunButton(context),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildSmallFortuneButton(
                        context,
                        icon: Icons.back_hand,
                        label: 'El Falı',
                        onTap: () {
                          context.pushNamed('user-questions', extra: FortuneType.palm);
                        },
                      ),
                      const SizedBox(width: 20),
                      _buildSmallFortuneButton(
                        context,
                        icon: Icons.nightlight_round,
                        label: 'Rüya Yorumcusu',
                        onTap: () {
                          context.pushNamed('user-questions', extra: FortuneType.dream);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCoffeeFortunButton(BuildContext context) {
    return Container(
      width: 280,
      height: 280,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryDark,
            AppColors.primaryDarker,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentGold.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            context.pushNamed('user-questions', extra: FortuneType.coffee);
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.coffee,
                    size: 80,
                    color: AppColors.accentGold,
                  ),
                  Positioned(
                    right: 20,
                    bottom: 0,
                    child: Icon(
                      Icons.local_cafe,
                      size: 40,
                      color: AppColors.accentGoldLight,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'Kahve Falı',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: AppColors.accentGold,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Geleceğini Keşfet',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.accentGoldLight.withOpacity(0.7),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSmallFortuneButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.cardBackground,
            AppColors.primaryDark,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentGold.withOpacity(0.2),
            blurRadius: 15,
            spreadRadius: 1,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 50,
                color: AppColors.accentGold,
              ),
              const SizedBox(height: 12),
              Text(
                label,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.accentGold,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
