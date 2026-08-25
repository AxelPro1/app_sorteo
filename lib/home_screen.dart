import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'app_colors.dart';
import 'live_timer_card.dart';
import 'registro_sorteo_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;

  late AnimationController _pulseController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    _initializeVideo();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _glowAnimation = Tween<double>(begin: 6.0, end: 18.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  Future<void> _initializeVideo() async {
    final controller = VideoPlayerController.asset('assets/video/vid.mp4');
    _videoController = controller;

    try {
      await controller.initialize();
      await controller.setLooping(true);
      await controller.setVolume(0.0);
      await controller.play();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() => _isVideoInitialized = true);
    } catch (_) {
      await controller.dispose();
      if (identical(_videoController, controller)) {
        _videoController = null;
      }
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SizedBox.expand(
            child: _isVideoInitialized && _videoController != null
                ? FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _videoController!.value.size.width,
                      height: _videoController!.value.size.height,
                      child: VideoPlayer(_videoController!),
                    ),
                  )
                : Container(color: AppColors.background),
          ),

          Container(
            color: Colors.black.withValues(alpha: 0.75),
          ),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _buildHeroSection(context),
                    const SizedBox(height: 32),
                    _buildInstructionsCard(),
                    const SizedBox(height: 24),
                    _buildPrizeCard(),
                    const SizedBox(height: 24),
                    _buildTimerCard(),
                    const SizedBox(height: 32),
                    _buildTermsAndConditions(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Column(
      children: [
        AnimatedBuilder(
          animation: _pulseController,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: SizedBox(
                width: 180,
                height: 148,
                child: const Icon(
                  Icons.card_giftcard_rounded,
                  color: AppColors.goldAccent,
                  size: 112,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        const Text(
          'GRAN SORTEO',
          style: TextStyle(
            color: AppColors.goldAccent,
            letterSpacing: 3,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        
        AnimatedBuilder(
          animation: _pulseController,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.goldAccent.withValues(alpha: 0.5),
                      blurRadius: _glowAnimation.value,
                      spreadRadius: _glowAnimation.value / 4,
                    ),
                  ],
                ),
                child: const Text(
                  'Bs. 10.000',
                  style: TextStyle(
                    color: AppColors.goldAccent,
                    fontSize: 50,
                    fontWeight: FontWeight.w900,
                    fontFamily: 'Cinzel',
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 8),
        const Text(
          'Un solo ganador · Un solo ticket',
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
        const SizedBox(height: 28),
        
        AnimatedBuilder(
          animation: _pulseController,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.pinkAccent.withValues(alpha: 0.8),
                      blurRadius: _glowAnimation.value,
                      spreadRadius: _glowAnimation.value / 3,
                    ),
                  ],
                ),
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RegistroSorteoPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.local_activity, color: Colors.white, size: 18),
                  label: const Text('¡PARTICIPA AHORA!'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.pinkAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 8,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildInstructionsCard() {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.cardBackground.withValues(alpha: 0.9),
            border: Border.all(color: AppColors.goldAccent, width: 1.5),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.goldAccent.withValues(alpha: 0.3),
                blurRadius: _glowAnimation.value,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.help_outline, color: AppColors.goldAccent, size: 20),
                  SizedBox(width: 8),
                  Text(
                    '¿CÓMO PARTICIPAR?',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildStepItem(Icons.payment, 'Realiza tu pago', 'Cancela el ticket por el método habilitado'),
              _buildStepItem(Icons.image_outlined, 'Envía el comprobante', 'Sube la foto o captura del pago'),
              _buildStepItem(Icons.confirmation_number_outlined, 'Recibe tu ticket', 'Se te asignará tu número de sorteo'),
              _buildStepItem(Icons.edit_document, 'Ingresa tus datos', 'Completa el formulario personal'),
              _buildStepItem(Icons.celebration, '¡Espera el sorteo!', 'El ganador será anunciado en vivo', isLast: true),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStepItem(IconData icon, String title, String subtitle, {bool isLast = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 20.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.pinkAccent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.pinkAccent, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrizeCard() {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.cardBackground.withValues(alpha: 0.9),
            border: Border.all(color: AppColors.goldAccent, width: 1.5),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.goldAccent.withValues(alpha: 0.4),
                blurRadius: _glowAnimation.value,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'PREMIO ÚNICO',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Bs. 10.000',
                    style: TextStyle(
                      color: AppColors.goldAccent,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      fontFamily: 'Cinzel',
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Un solo ganador garantizado',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.goldAccent.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.goldAccent.withValues(alpha: 0.3),
                      blurRadius: _glowAnimation.value / 2,
                    )
                  ],
                ),
                child: const Icon(
                  Icons.monetization_on_rounded,
                  color: AppColors.goldAccent,
                  size: 36,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTimerCard() {
    return const LiveTimerCard();
  }

  Widget _buildTermsAndConditions() {
    return const Text(
      'Al participar aceptas los términos y condiciones oficiales del sorteo.',
      textAlign: TextAlign.center,
      style: TextStyle(color: AppColors.textSecondary, fontSize: 11),
    );
  }
}