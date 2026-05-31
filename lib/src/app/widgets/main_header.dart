import 'package:flutter/material.dart';

class MainHeader extends StatefulWidget
{
  final double height;
  const MainHeader({super.key, required this.height});
  
  void titleEasterEgg(BuildContext context)
  {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Easter Egg!"),
      ),
    );
  }

  @override
  State<MainHeader> createState() => _MainHeaderState();
}

class _MainHeaderState extends State<MainHeader> {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(125, 255, 16, 240),
            Color.fromARGB(175, 255, 16, 240),
            Color.fromARGB(255, 255, 16, 240),
            Color.fromARGB(175, 255, 16, 240),
            Color.fromARGB(125, 255, 16, 240),
          ],
        ),
      ),
      height: widget.height,
      child: Stack(
        children: [
          TextButton(
            onPressed: () => widget.titleEasterEgg(context),
            child: Text(
              "Null Sampler",
              style: TextStyle(
                fontFamily: "Arial",
                fontSize: 40,
                fontWeight: FontWeight.w600
              )
            ),
          )
        ],
      ),
    );
  }
}