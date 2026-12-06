import "package:flutter/material.dart";

void main() => runApp( const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: AddToCart()
  )
);

class AddToCart extends StatelessWidget{
  const AddToCart({super.key})
}


//build the widget

@override

Widget build(BuildContext context){
  return scaffold(
    backgroundColor: const color(),
    body: Center(
      child: Card(
      Shape: RoundRectangleBorder(BorderRadius: BorderRadius.circula(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          MainAxisSize:MainAixsSize.min,
          CrossAxisAlignment:CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(),
                borderRadius: BorderRadius.circular(16),

              ),
              Alignment:Alignment.center,
              child: const Text("image"),
            ),
            const SizedBox(height: 12),
            const Text(
              "HeadPhone" , 
               style: TextStyle(fontsize: 12, fontweight: fontweight.bold),
               ),

               const Text(
                "\79" , TextStyle(fontsize: 12 , fontweight: fontweight.bold),
               ),

               const SizedBox(height: 16),
               SizedBox(
                width: double.infinity,
                child:ElevetedButton (
                  onPressed: () {},
                  style: ElevetedButton.styleFrom(
                    backgroundcolor: const Color(),
                    foregroundcolor: color.white
                  ),
                  child: const Text("Add To Cart"),
                ),
               ),
          ],
        ),

       ),

      ),

    ),

  ),
}