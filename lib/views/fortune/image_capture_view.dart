import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../providers/fortune_provider.dart';

class ImageCaptureView extends StatefulWidget {
  final FortuneType fortuneType;

  const ImageCaptureView({
    super.key,
    required this.fortuneType,
  });

  @override
  State<ImageCaptureView> createState() => _ImageCaptureViewState();
}

class _ImageCaptureViewState extends State<ImageCaptureView> {
  Uint8List? _imageData;

  String get _title {
    switch (widget.fortuneType) {
      case FortuneType.coffee:
        return 'Fincan Fotoğrafı';
      case FortuneType.palm:
        return 'El Fotoğrafı';
      default:
        return 'Fotoğraf';
    }
  }

  String get _description {
    switch (widget.fortuneType) {
      case FortuneType.coffee:
        return 'Kahve fincanının fotoğrafını çek veya galeriden seç';
      case FortuneType.palm:
        return 'Elinin fotoğrafını çek veya galeriden seç';
      default:
        return 'Fotoğraf çek veya galeriden seç';
    }
  }

  Future<void> _pickFromCamera() async {
    final provider = context.read<FortuneProvider>();
    await provider.pickImageFromCamera();
    setState(() {
      _imageData = provider.imageData;
    });
  }

  Future<void> _pickFromGallery() async {
    final provider = context.read<FortuneProvider>();
    await provider.pickImageFromGallery();
    setState(() {
      _imageData = provider.imageData;
    });
  }

  void _continue() {
    if (_imageData != null) {
      context.pushNamed('fortune-result', extra: widget.fortuneType);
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
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: AppColors.accentGold),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      _title,
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _description,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.accentGoldLight.withOpacity(0.7),
                          ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: _imageData != null
                      ? _buildImagePreview()
                      : _buildImageOptions(),
                ),
              ),
              if (_imageData != null)
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      SizedBox(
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
                            'Falıma Bak',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.primaryDark,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _imageData = null;
                          });
                        },
                        child: Text(
                          'Farklı Fotoğraf Seç',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.accentGold,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImagePreview() {
    return Container(
      margin: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentGold.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.memory(
          _imageData!,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildImageOptions() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildOptionButton(
            icon: Icons.camera_alt,
            label: 'Kamera ile Çek',
            onTap: _pickFromCamera,
          ),
          const SizedBox(height: 20),
          _buildOptionButton(
            icon: Icons.photo_library,
            label: 'Galeriden Seç',
            onTap: _pickFromGallery,
          ),
        ],
      ),
    );
  }

  Widget _buildOptionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.cardBackground,
              AppColors.primaryDark,
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.accentGold.withOpacity(0.2),
              blurRadius: 15,
              spreadRadius: 1,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.accentGold.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 32,
                color: AppColors.accentGold,
              ),
            ),
            const SizedBox(width: 20),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.accentGold,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
