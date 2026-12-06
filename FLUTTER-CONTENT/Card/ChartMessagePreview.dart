import "package:flutter/material.dart";

void main() {
  runApp( const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ChartMessagePreview (),
  ));
}

class ChartMessagePreview extends StatelessWidget {
  const ChartMessagePreview({super.key});


@override
Widget build(BuildContext context){
  return scaffold(
    backgroundcolor: const Color(),
    child: Center(
      child: padding(
        padding: const EdgeInset.all(24),
      ),
      child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFD6E4FF),
                child: Text(
                  'SA',
                  style: TextStyle(color: Color(0xFF1D4ED8), fontWeight: FontWeight.bold),
                ),
              ),
              title: const Text(
                'Sara Ahmed',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('See you at the lab tomorrow'),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,

    ),
  ),
      ),
    ),
  ),
  
}
}