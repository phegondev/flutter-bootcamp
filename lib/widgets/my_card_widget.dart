import 'package:flutter/material.dart';

class MyCardWidget extends StatelessWidget {
  // PROPERTIES

  final Color color;

  final double elevation;

  final String title;
  final String subtitle;
  final IconData icon;

  //CONSTRUCTOR
  const MyCardWidget({
    super.key,
    required this.color,
    required this.elevation,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      //means the card is raised 4 logical pixels above the background.
      elevation: elevation,
      color: color.withValues(alpha: 0.05),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(
          color: color.withValues(alpha: 0.5),
          width: 1.5,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(8.0),

        child: ListTile(
          leading: Icon(
            icon,
            color: color,
            size: 36,
          ),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          subtitle: Padding(
            padding: EdgeInsets.only(top: 4.0),
            child: Text(
              subtitle,
            ),
          ),
        ),
      ),
    );
  }
}
