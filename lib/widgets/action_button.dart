import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const ActionButton({
    Key? key,
    required this.icon,
    required this.label,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return InkWell(
      onTap: onPressed, 
      borderRadius: BorderRadius.circular(8), 
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          mainAxisSize: MainAxisSize.min, 
          children: [
            
            Icon(
              icon,
              color: Theme.of(context).primaryColor, 
            ),
            
            const SizedBox(width: 8.0),

            Text(
              label,
              style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}