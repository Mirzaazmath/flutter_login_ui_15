import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login15/constants/app_strings.dart';

import '../widgets/common_door_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  @override
  void initState() {
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
    super.initState();
  }

  void _toggle() {
    if (_animationController.isAnimating) return;

    if (_animationController.value == 1) {
      _animationController.reverse();
    } else {
      _animationController.forward();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          _toggle();
        },
        child: SafeArea(
          child: Column(
            children: [
              Text(
                AppStrings.greeting,
                style: GoogleFonts.ebGaramond(
                  textStyle: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  CommonDoorWidget(
                    controller: _animationController,
                    isLoginDoor: true,
                  ),
                  CommonDoorWidget(controller: _animationController),
                  SizedBox(
                    height: 500,
                    child: Column(
                      children: [
                        SizedBox(height: 100,

                          child:AnimatedBuilder(
                              animation: _animationController,
                              builder: (context, child) {

                                return Transform.translate(
                                  offset: Offset(-_animationController.value*MediaQuery.sizeOf(context).width+50, 0),
                                  child: child,
                                );
                              },
                              child: Container(
                                width: 50,
                                height: 50,
                                color: Colors.black,
                              ),
                        ),),
                        Expanded(child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 30),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30)
                          ),

                        )),
                        SizedBox(height: 60),

                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
