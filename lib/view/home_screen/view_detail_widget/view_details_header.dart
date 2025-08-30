import 'package:bettery_warranty/view_model/battary_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ViewDetailsHeader extends StatelessWidget {
  const ViewDetailsHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final batteryDetailsScreenProvider =
        context.watch<BatteryDetailsProvider>();
    final battery = batteryDetailsScreenProvider.batteryToShow;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10.h,
      children: [
        Text(
          battery?.name ?? "",
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                //   fontSize: 22.sp,
              ),
          maxLines: 2,
          softWrap: true,
        ),
        Row(
          spacing: 5.w,
          children: [
            Text(
              "Numéro de série : ",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Color(0XFF4A4C56),
                  ),
            ),
            Text(
              battery?.serialNumber ?? "XX-XX-XX-XX",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
              maxLines: 2,
            ),
          ],
        ),
        Row(
          spacing: 5.w,
          children: [
            Text(
              "Date d'émission : ",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Color(0XFF4A4C56),
                  ),
            ),
            Text(
              battery?.purchaseDate ?? "Invalid date",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
              maxLines: 2,
            ),
          ],
        ),
      ],
    );
  }
}
