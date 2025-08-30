import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Mycheckbox extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const Mycheckbox({super.key, required this.value, required this.onChanged});

  @override
  State<Mycheckbox> createState() => _MycheckboxState();
}

class _MycheckboxState extends State<Mycheckbox> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          widget.onChanged(!widget.value);
        });
      },
      child: Container(
        height: 20.h,
        width: 20.w,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(5), // Rounded edges
          border: Border.all(
            color: widget.value ? Color(0xffE11E1B) : Color(0xffD2D2D5),
            width: 2,
          ),
        ),
        child: widget.value
            ? Icon(
                Icons.check,
                size: 18,
                color: Color(0xffE11E1B),
              )
            : null,
      ),
    );
  }
}
