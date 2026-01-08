import 'package:flutter/material.dart';
import '../../../core/constance/colors.dart';

class NavBarItemComponent extends StatelessWidget {
  final String text;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const NavBarItemComponent({
    super.key,
    required this.text,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? myWhite : myGold,
              size: 28,
            ),
            Text(
              text,
              style: TextStyle(
                color: isSelected ? myWhite : myGold,
                fontSize: 10,
              ),
            )
          ],
        ),
      ),
    );
  }
}
