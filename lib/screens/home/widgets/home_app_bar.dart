import 'package:flutter/material.dart';
import 'package:sample_project/screens/home/widgets/month_picker.dart';

import '../../../constant/path_constant.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.blue,
              width: 2,
            ),
          ),
          padding: EdgeInsets.all(3),
          child: CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(
                "https://images.pexels.com/photos/1204678/pexels-photo-1204678.png?auto=compress&cs=tinysrgb&w=1200"),
          ),
        ),
        MonthPicker(),
        Padding(
          padding: const EdgeInsets.only(
            right: 12.0,
          ),
          child: Image.asset(
            PathConstant.notification,
            height: 34,
          ),
        ),
      ],
    );
  }
}
