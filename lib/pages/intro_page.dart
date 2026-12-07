import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sushi_app/components/button.dart';
import 'package:sushi_app/themes/colors.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 25),
            //shop name
            Text(
              'SUSHI MAN',
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 28,
                color: Colors.white,
              ),
            ),
        
            const SizedBox(height: 25),

            //icon
            Padding(
              padding: const EdgeInsets.all(50),
              child: Image.asset('assets/images/classic.png'),
            ),
            const SizedBox(height: 25),
            //title
            Text(
              'THE TASTE OF JAPANESE FOOD',
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 44,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            //sub title
            Text(
              'Feel the taste of the most popular Japanese food from anywhere and everytime',
              style: GoogleFonts.dmSerifDisplay(
                color: Colors.grey[300],
                height: 2,
              ),
            ),
            const SizedBox(height: 25),

            //get started button
            MyButton(
              title: 'Get Started', 
              onPressed: () {
                // go to menu page
                Navigator.of(context).pushNamed('/menu_page');
              },
            )
          ],
        ),
      ),
    );
  }
}