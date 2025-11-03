import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/shared/widgets/corewidget.dart';
import '../../../../core/storage/storage_helper.dart';
import '../../../mainscreen/presentation/views/mainscreen.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  static const String routeName = '/';

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with TickerProviderStateMixin {
  bool _hasNavigated = false;

  late final AnimationController _topTextController;
  late final AnimationController _bottomTextController;
  late final Animation<Offset> _topSlide;
  late final Animation<Offset> _bottomSlide;

  final String _appVersion = "1.0.0";

  @override
  void initState() {
    super.initState();
    _initAnimation();
    _playAnimationAndNavigate();
  }

  @override
  void dispose() {
    _topTextController.dispose();
    _bottomTextController.dispose();
    super.dispose();
  }

  init() async {
    await Future.delayed(const Duration(seconds: 3));
    var isLogged = StorageHelper.read('logIn');
    if (isLogged == true) {
      if (mounted) {
        context.go(MainScreen.routeName);
      }
    } else {
     debugPrint('User not logged in');
    }
  }

  @override
  Widget build(BuildContext context) {
    return CoreWidget(
      loadingStatus: false,
      child: Stack(
        children: [
          Center(child: _buildSplashContent()),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                "v$_appVersion",
                style: const TextStyle(color: Colors.black54),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSplashContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/images/logo.png', width: 128),
        const SizedBox(height: 24),
        SlideTransition(
          position: _topSlide,
          child: const Text(
            'Your Health.',
            style: TextStyle(
              fontSize: 36,
              letterSpacing: 1,
              fontWeight: FontWeight.w400,
              color: Color(0xFF1A1A1A),
              fontFamily: 'PTSans',
            ),
          ),
        ),
        const SizedBox(height: 8),
        SlideTransition(
          position: _bottomSlide,
          child: const Text(
            'Our Priority.',
            style: TextStyle(
              fontSize: 36,
              letterSpacing: 1,
              fontWeight: FontWeight.w400,
              color: Color(0xFF623193),
              fontFamily: 'PTSans',
            ),
          ),
        ),
      ],
    );
  }

  void _initAnimation() {
    _topTextController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _bottomTextController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _topSlide = Tween<Offset>(
      begin: const Offset(1.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _topTextController, curve: Curves.easeOut));

    _bottomSlide = Tween<Offset>(
      begin: const Offset(-1.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _bottomTextController, curve: Curves.easeOut));
  }

  Future<void> _playAnimationAndNavigate() async {
    if (_hasNavigated) return;
    _hasNavigated = true;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _topTextController.forward();
      await Future.delayed(const Duration(milliseconds: 300));
      await _bottomTextController.forward();
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        context.go(MainScreen.routeName);
      }
    });
  }
}
