import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomSwitchWidget extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final VoidCallback? onActiveTap;

  const CustomSwitchWidget({
    super.key,
    required this.value,
    required this.onChanged,
    this.onActiveTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (value && onActiveTap != null) {
          // If switch is active, call the onActiveTap callback
          onActiveTap!();
        } else {
          // If switch is inactive, just toggle it
          onChanged(!value);
        }
      },
      child: CupertinoSwitch(
        activeColor: Colors.grey,
        trackColor: Colors.grey,
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}