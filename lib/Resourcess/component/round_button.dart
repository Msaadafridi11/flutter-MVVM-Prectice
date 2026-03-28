import 'package:flutter/material.dart';
import 'package:flutter_mvvm/Resourcess/App_colors.dart';

class RoundButton extends StatelessWidget {
  final String title;
  final bool loading;
  final VoidCallback onPress;

  const RoundButton({
    super.key,
    required this.title,
    this.loading = false,
    required this.onPress,
  });
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPress,
      child: Container(
        width: 200,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.buttonColor,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child:  Center(
            child:loading? CircularProgressIndicator(): Text(
          title,
          style: TextStyle(color: AppColors.whiteColor),
        )),
      ),
    );
  }
}
