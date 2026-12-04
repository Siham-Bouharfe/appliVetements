import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
// Widget partage pour garder le meme logo sur les differents ecrans.
class BrandMark extends StatelessWidget {
  const BrandMark({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: compact ? 34 : 42,
          height: compact ? 34 : 42,
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(compact ? 12 : 15),
          ),
          child: Icon(
            Icons.checkroom_rounded,
            size: compact ? 19 : 23,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 11),
        Text(
          'ATELIER',
          style: TextStyle(
            color: AppColors.ink,
            fontSize: compact ? 14 : 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 2.3,
          ),
        ),
      ],
    );
  }
}
