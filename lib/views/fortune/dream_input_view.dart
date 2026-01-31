import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../providers/fortune_provider.dart';

class DreamInputView extends StatefulWidget {
  const DreamInputView({super.key});

  @override
  State<DreamInputView> createState() => _DreamInputViewState();
}

class _DreamInputViewState extends State<DreamInputView> {
  final _dreamController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _dreamController.dispose();
    super.dispose();
  }

  void _continue() {
    if (_formKey.currentState!.validate()) {
      context.read<FortuneProvider>().setDreamText(_dreamController.text);
      context.pushNamed('fortune-result', extra: FortuneType.dream);
    }
  }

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
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back, color: AppColors.accentGold),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Rüyanı Anlat',
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Gördüğün rüyayı detaylıca anlat. Ne kadar detay verirsen, yorumum o kadar derin olur...',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppColors.accentGoldLight.withOpacity(0.7),
                              ),
                        ),
                        const SizedBox(height: 40),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.cardBackground.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.accentGold.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: TextFormField(
                            controller: _dreamController,
                            maxLines: 15,
                            style: const TextStyle(
                              color: AppColors.textLight,
                              fontSize: 16,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Örn: Uçsuz bucaksız bir denizdeydim. Gökyüzü mor ve turuncu tonlarındaydı...',
                              hintStyle: TextStyle(
                                color: AppColors.textLight.withOpacity(0.4),
                                fontSize: 15,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.all(20),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Lütfen rüyanı anlat';
                              }
                              if (value.length < 20) {
                                return 'Rüyanı biraz daha detaylı anlat';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Icon(
                              Icons.lightbulb_outline,
                              size: 16,
                              color: AppColors.accentGold.withOpacity(0.7),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'İpucu: Rüyandaki duyguları, renkleri, kişileri ve olayları detaylıca anlat',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.accentGold.withOpacity(0.7),
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _continue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentGold,
                      foregroundColor: AppColors.primaryDark,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      'Rüyamı Yorumla',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.primaryDark,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
