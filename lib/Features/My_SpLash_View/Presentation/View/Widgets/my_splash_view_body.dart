import 'package:bookly_mvvm/Core/UtiLs/my_custom_app_router.dart';
import 'package:bookly_mvvm/Core/UtiLs/my_custom_assets_data.dart';
import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MySpLashViewBody extends StatefulWidget {
  const MySpLashViewBody({super.key});

  @override
  State<MySpLashViewBody> createState() => _MySpLashViewBodyState();
}

class _MySpLashViewBodyState extends State<MySpLashViewBody>
    with SingleTickerProviderStateMixin {
  late AnimationController animationControLLer;
  late Animation<Offset> textSLidingAnimation;
  @override
  void initState() {
    super.initState();
    myCustomTextSLidingAnimationMethod();
    myCustomNavigationToHomeViewMethod();
  }

  @override
  void dispose() {
    super.dispose();
    animationControLLer.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.asset(MyCustomAssetsData.kSchoLarImage, height: 100, width: 100),
        Image.asset(MyCustomAssetsData.kLogoImage),
        const SizedBox(height: 10),
        SlideTransition(
          position: textSLidingAnimation,
          child: const MyCustomTextWidget(
            text: "Read Free Books",
            textSize: 20,
            textALign: TextAlign.center,
            textFontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  void myCustomTextSLidingAnimationMethod() {
    animationControLLer = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    textSLidingAnimation = Tween<Offset>(
      begin: const Offset(0, 10),
      end: Offset.zero,
    ).animate(animationControLLer);
    animationControLLer.forward();
  }

  void myCustomNavigationToHomeViewMethod() {
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      GoRouter.of(context).push(MyCustomAPPRouter.kHomeView);
    });
  }
}
