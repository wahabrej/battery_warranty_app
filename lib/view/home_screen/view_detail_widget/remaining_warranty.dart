import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view_model/battary_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../utils/animated_progressbar.dart';

class RemainingWarranty extends StatelessWidget {
  const RemainingWarranty({super.key});

  @override
  Widget build(BuildContext context) {
    final batteryDetailsProvider = context.watch<BatteryDetailsProvider>();
    final battery = batteryDetailsProvider.batteryToShow;

    return Column(
      spacing: 10.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Garantie restante",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
        ),

        Text(
          "${battery?.warrantyLeft?.month ?? 0} mois ${battery?.warrantyLeft?.day ?? 0} jours"
          // "${}"
          // homeScreenProvider.battery["remainingWarranty"].toString()
          ,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: 14.sp,
                color: Colors.red,
              ),
        ),

        AnimatedProgressBar(
          barWidth: 335,
          completedValue: battery?.warrantyLeft?.percentage?.toDouble() ?? 0.0,
          totalValue: 100,
        ),

        // Utils.completeBar(barWidth: 335, completedValue: 10.9, totalValue: 12)
      ],
    );
  }
}
