import 'package:flutter/material.dart';

import '../../../constant/path_constant.dart';

class MonthPicker extends StatelessWidget {
  const MonthPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTapDown: (details) async {
          await showMenu(
            context: context,
            position: RelativeRect.fromLTRB(
              details.globalPosition.dx,
              details.globalPosition.dy,
              details.globalPosition.dx,
              details.globalPosition.dy,
            ),
            surfaceTintColor: Colors.white,
            items: [
              PopupMenuItem<String>(
                value: "TextConstants.report",
                onTap: () {},
                child: const Text("January"),
              ),
            ],
            elevation: 8.0,
          );
        },
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(
                color: Colors.blue.withValues(alpha: 0.4),
              ),
              borderRadius: BorderRadius.circular(20)),
          padding: EdgeInsets.fromLTRB(
            2,
            5,
            20,
            5,
          ),
          child: Row(
            children: [
              Image.asset(
                PathConstant.arrowDown,
                height: 24,
              ),
              Text(
                "January",
                style: TextStyle(
                  fontSize: 16,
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
