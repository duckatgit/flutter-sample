import 'package:flutter/material.dart';
import 'package:sample_project/components/line_chart.dart';
import 'package:sample_project/constant/path_constant.dart';
import 'package:sample_project/constant/text_constant.dart';
import 'package:sample_project/screens/home/home_notifier.dart';
import 'package:provider/provider.dart';
import 'package:sample_project/screens/home/widgets/display_balance.dart';
import 'package:sample_project/screens/home/widgets/home_app_bar.dart';
import 'package:sample_project/screens/home/widgets/interval_card.dart';
import 'package:sample_project/screens/home/widgets/total_card.dart';
import 'package:sample_project/utils/get_size.dart';
import 'package:sample_project/utils/spacing_extension.dart';

import '../../model/chart_point.dart';

class HomeScreen extends StatelessWidget {
  static const id = '/home';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeNotifier>(
      builder: (context, notifier, child) {
        return Scaffold(
          body: SafeArea(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 12,
              ),
              child: Column(
                children: [
                  HomeAppBar(),
                  (20.0).height,
                  DisplayBalance(),
                  (20.0).height,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TotalCard(
                        iconPath: PathConstant.incomeIcon,
                        title: TextConstant.income,
                        amount: "\$4000",
                        color: Colors.green,
                      ),
                      TotalCard(
                        iconPath: PathConstant.expenseIcon,
                        title: TextConstant.expense,
                        amount: "\$1200",
                        color: Colors.red,
                      ),
                    ],
                  ),
                  (30.0).height,
                  SizedBox(
                    height: getHeight(context) * 0.23,
                    child: LineChartWidget(
                      points: [
                        ChartPoint(x: 0, y: 1),
                        ChartPoint(x: 1, y: 3),
                        ChartPoint(x: 2, y: 2),
                        ChartPoint(x: 3, y: 5),
                        ChartPoint(x: 4, y: 3),
                        ChartPoint(x: 5, y: 4),
                      ],
                    ),
                  ),
                  (20.0).height,
                  Row(
                    children: [
                      IntervalCard(
                        title: TextConstant.today,
                        isSelected: true,
                      ),
                      IntervalCard(
                        title: TextConstant.week,
                        isSelected: false,
                      ),
                      IntervalCard(
                        title: TextConstant.month,
                        isSelected: false,
                      ),
                      IntervalCard(
                        title: TextConstant.year,
                        isSelected: false,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
