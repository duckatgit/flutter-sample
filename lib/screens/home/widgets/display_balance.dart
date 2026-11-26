import 'package:flutter/material.dart';
import 'package:sample_project/constant/path_constant.dart';

import '../../../constant/text_constant.dart';

class DisplayBalance extends StatelessWidget {
  const DisplayBalance({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          TextConstant.accountBalance,
          style: TextStyle(
            color: Colors.grey,
          ),
        ),
        Text(
          "\$8976",
          style: TextStyle(
            fontSize: 46,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
