import 'package:flutter/material.dart';
import 'package:sample_project/utils/spacing_extension.dart';

import '../../../utils/get_size.dart';

class TotalCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String amount;
  final Color color;
  const TotalCard({
    required this.iconPath,
    required this.title,
    required this.amount,
    required this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: getWidth(context) * 0.45,
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(30),
            ),
            padding: EdgeInsets.all(12),
            child: Row(
              children: [
                Image.asset(
                  iconPath,
                  height: 70,
                ),
                (10.0).width,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      amount,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
