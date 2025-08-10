import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task/core/constants/app_assets.dart';
import 'package:task/core/util/extensions/on_tap.dart';

class FavIconWidget extends StatefulWidget {
  final bool isFav;
  const FavIconWidget({super.key, required this.isFav});

  @override
  State<FavIconWidget> createState() => _FavIconWidgetState();
}

class _FavIconWidgetState extends State<FavIconWidget> {
  late bool isFav;

  @override
  void initState() {
    super.initState();
    isFav = widget.isFav;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30.h,
      width: 30.w,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 241, 241, 241),
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(
        isFav ? AppAssets.favSelected : AppAssets.favNotSelected,
        height: 13.h,
        width: 13.w,
      ),
    ).onTap(
      function: () {
        setState(() {
          isFav = !isFav;
        });
      },
    );
  }
}
