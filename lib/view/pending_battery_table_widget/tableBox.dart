import 'package:bettery_warranty/view_model/home_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../model/registered_battery_model.dart';

class PendingBatteryTable extends StatelessWidget {
  final List<Batteries> dataList;

  const PendingBatteryTable({super.key, required this.dataList});

  DataColumn dataColumn(
      {required int index,
      required BuildContext context,
      required String name}) {
    return DataColumn(
        label: Container(
      // width: index == 1
      //     ? 28
      //     : index == 2 || index == 3
      //         ? 107
      //         : 73,
      padding: EdgeInsets.all(6),
      child: Text(
        name,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 12.sp,
              color: Color(0xFF4A4C56),
              fontWeight: FontWeight.w400,
            ),
        maxLines: 2,
        softWrap: true,
      ),
    ));
  }

  DataCell dataCell(
      {required BuildContext context,
      required int index,
      required String text,
      bool isStatus = false,
      Color? color}) {
    if (isStatus) {
      return DataCell(Padding(
        padding: EdgeInsets.all(8.r),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 6.w,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(shape: BoxShape.circle, color: color),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                text ?? "",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: color, fontSize: 12.sp, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ));
    } else {
      return DataCell(
        Padding(
          padding: EdgeInsets.all(8.r),
          child: Text(
            text ?? "",
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontSize: 12.sp, fontWeight: FontWeight.w600),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: Color(0xffE9E9EA),
        ),
      ),
      child: DataTable(
        // decoration: BoxDecoration(
        //     border: Border.all(
        //       color: Color(0xFF1D1F2C).withOpacity(0.5),
        //     ),
        //     borderRadius: BorderRadius.circular(8)),
        columns: [
          dataColumn(index: 1, context: context, name: "#"),
          dataColumn(index: 2, context: context, name: "Nom de la batterie"),
          dataColumn(index: 3, context: context, name: "Numéro de série."),
          dataColumn(index: 4, context: context, name: "Statut"),
        ],
        rows: dataList.asMap().entries.map((entry) {
          int index = entry.key + 1; // 1-based index
          var item = entry.value;
          return DataRow(
            cells: [
              dataCell(index: 1, context: context, text: index.toString()),
              dataCell(index: 2, context: context, text: item.name ?? ""),
              dataCell(
                  index: 3, context: context, text: item.serialNumber ?? ""),
              dataCell(
                  index: 4,
                  context: context,
                  text: item.status ?? "",
                  isStatus: true,
                  color: Color(0xFFF9700E)),
            ],
          );
        }).toList(),
        columnSpacing: 0,
        // dataRowMaxHeight: 56.0,
        border: TableBorder(
          // horizontalInside: BorderSide(
          //     color: Color(0xFF1D1F2C).withOpacity(0.5), width: 0.5),
          verticalInside: BorderSide(
            color: Color(0xffE9E9EA),
            width: 1,
          ),
        ),
      ),
    );
  }
}
