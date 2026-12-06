import 'package: flutter/material.dart';

void main() => runApp (const MaterialApp (
  debugShowCheckedModeBanner: false,
  home: ProfileScreenCard()
  )
);

class ProfileScreenCard extends StatelessWidget {

  const ProfileScreenCard({super.key});
}


//build the profileCard 

@override 

Widget build(BuildContext context) {
  return scaffold (
    backgroundColor: const Color ()
    body: Center (
      child: Card(
        Shape: RoundRectangleBorder(borderRadius: borderRadius.circular(16)),
        child: Padding (
          paddng: const EdgeInsets.all(24),
          child: Column (
            mainAxisSize: MainAxisSize.min,
            children : [
              const CircleAvatar (
                radius: 32,
                child: Text("AY" ,
                style: TextStyle(fontsize: 18, fontweight: fontweight.bold),
                ),
                const sizedBox(height: 12),
                const ElevetedButton(
                  onPressed: () {},
                  style: ElevetedButton.styleFrom(
                    backgroundColor: const Color(),
                    foregroundColors: Color.white
                  ),
                  child: const Text("follow"),
                ),
              ),
            ],
            
          ),
        ),

      ),
    ),
  ),
}