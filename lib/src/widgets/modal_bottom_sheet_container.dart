import 'package:flutter/material.dart';

class WModalBottomSheetContainer extends StatelessWidget {
  const WModalBottomSheetContainer(
      {super.key, required this.child, required this.title, required this.height, this.clickTitle});

  final Widget child;
  final String title;
  final double? height;

  final Function()? clickTitle;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: height == 1,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xFF252525) // bgModal dark
              : Colors.white, // bgModal light
          borderRadius: height == 1
              ? null
              : BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
        ),
        height: height != null ? MediaQuery.of(context).size.height * height! : null,
        padding: EdgeInsets.only(top: 10),
        child: Column(
          mainAxisSize: height == null ? MainAxisSize.min : MainAxisSize.max,
          children: [
            if (height != 1)
              Container(
                width: 72,
                height: 7,
                decoration: ShapeDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFFE4E4E6) // gray200 dark
                      : const Color(0xFFE4E4E6), // gray200 light
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9999),
                  ),
                ),
              ),
            Container(
              padding: EdgeInsets.only(
                left: 14,
                right: 14,
                top: 18,
                bottom: 10,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onLongPress: clickTitle,
                    child: Text(
                      title,
                      style: TextStyle(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xFFFFFFFF) // colorText dark (gray200)
                            : const Color(0xFF252429), // colorText light (gray700)
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xFF3B3A40) // buttonCircleBg dark (gray700)
                            : const Color(0xFFF5F5F7), // buttonCircleBg light (gray100)
                        borderRadius: BorderRadius.circular(100),
                      ),
                      width: 36,
                      height: 36,
                      child: Icon(
                        Icons.close,
                        size: 24,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white // buttonCircleIcon dark (white)
                            : const Color(0xFF3B3A40), // buttonCircleIcon light (gray700)
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (height == null) child,
            if (height != null) Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
