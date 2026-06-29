import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_strings.dart';

class CommonDoorWidget extends StatelessWidget {
  final AnimationController controller;
  final bool isLoginDoor;
  const CommonDoorWidget({
    super.key,
    required this.controller,
    this.isLoginDoor = false,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isLoginDoor ? Alignment.centerLeft : Alignment.centerRight,
      child: AnimatedBuilder(
        animation: controller,
        builder: (_, child) {
          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(
                isLoginDoor
                    ? controller.value * 2
                    : (controller.value - 1) * (3.14 / 2),
              ),
            alignment: isLoginDoor
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: Container(
              padding: EdgeInsets.all(30),
              width: MediaQuery.sizeOf(context).width / 2,
              height: 500,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: isLoginDoor
                    ? BorderRadius.only(
                        topRight: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      )
                    : BorderRadius.only(
                        topLeft: Radius.circular(30),
                        bottomLeft: Radius.circular(30),
                      ),
              ),
              alignment: isLoginDoor ? Alignment.topLeft : Alignment.topRight,
              child: Text(
                isLoginDoor ? AppStrings.login : AppStrings.register,
                style: GoogleFonts.ebGaramond(
                  textStyle: Theme.of(context).textTheme.headlineSmall,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
