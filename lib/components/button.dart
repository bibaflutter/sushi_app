import 'package:material_ui/material_ui.dart';
import 'package:sushi_app/themes/colors.dart';

class MyButton extends StatelessWidget {
  const MyButton({
    super.key, 
    required this.title, 
    required this.onPressed,
  });

  final String title;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: secondaryColor,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // text
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 10),
      
            //icon
            Icon(
              Icons.arrow_forward,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}