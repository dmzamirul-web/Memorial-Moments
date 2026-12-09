import 'package:material_ui/material_ui.dart';

class CustomTextfrom extends StatelessWidget {
  const CustomTextfrom(this.hinttext, this.Icons, {super.key});
final String hinttext;
final IconData Icons;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
        TextFormField(
          decoration: InputDecoration(
              prefixIcon: Icon(Icons),
              hintText: hinttext,
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(width: 2)
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius:BorderRadius.circular(16),
                borderSide: BorderSide(color: Colors.orange,width: 2),

              )
          ),
        )

    );
  }
}
