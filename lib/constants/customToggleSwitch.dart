import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomToggleButton extends StatefulWidget {
  final bool isOn;
  final ValueChanged<bool> onToggle;

  const CustomToggleButton({required this.isOn, required this.onToggle, Key? key}) : super(key: key);

  @override
  _CustomToggleButtonState createState() => _CustomToggleButtonState();
}

class _CustomToggleButtonState extends State<CustomToggleButton> {
  late bool toggled;

  @override
  void initState() {
    super.initState();
    toggled = widget.isOn;
  }

  void toggle() {
    setState(() {
      toggled = !toggled;
      widget.onToggle(toggled);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: toggle,
      child: Container(
        width: 40,
        height: 22,
        decoration: BoxDecoration(
          color: Colors.black, // Background always black
          borderRadius: BorderRadius.circular(12),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          alignment: toggled ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.all(2),
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: toggled ? Colors.white : Colors.yellow, // Circle color changes
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
