import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const RichTextScreen(),
    );
  }
}

//////////////////////////////////////////////////
/// SCREEN 1 - RICH TEXT
//////////////////////////////////////////////////

class RichTextScreen extends StatelessWidget {
  const RichTextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("RichText",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,

      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const MyRichText(),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const GradientButtonScreen(),
                  ),
                );
              },
              child: const Text("Go to Gradient Buttons"),
            )
          ],
        ),
      ),
    );
  }
}

class MyRichText extends StatelessWidget {
  const MyRichText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(color: Colors.black, fontSize: 16),
        children: [
          const TextSpan(
            text: "Hello ",
            style: TextStyle(color: Colors.teal),
          ),
          const TextSpan(
            text: "World\n",
            style: TextStyle(
              color: Colors.blue,
              fontSize: 22,
            ),
          ),

          const TextSpan(
            text: "Hello ",
            style: TextStyle(
              color: Colors.teal,
              fontWeight: FontWeight.bold,),
          ),
          const TextSpan(
            text: "World 👋\n\n",
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),

          const TextSpan(text: "Contact me via: "),
          const WidgetSpan(
            child: Icon(Icons.email, size: 18, color: Colors.blue),
          ),

          TextSpan(
            text: " Email\n\n",
            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                debugPrint("Email clicked");
              },
          ),

          const TextSpan(text: "Call Me: ",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: "+1234987654321\n\n",
            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                debugPrint("Call clicked");
              },
          ),

          const TextSpan(text: "Read My Blog ",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: "HERE",
            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                debugPrint("Open blog");
              },
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////
/// SCREEN 2 - GRADIENT BUTTONS
//////////////////////////////////////////////////

class GradientButtonScreen extends StatelessWidget {
  const GradientButtonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Gradient Buttons",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            gradientButton("Click me 1", [Colors.green, Colors.lightGreen]),
            gradientButton("Click me 2", [Colors.red, Colors.orange]),
            gradientButton("Click me 3", [Colors.blue, Colors.cyan]),
            gradientButton("Click me 4", [Colors.black, Colors.grey]),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Back"),
            )
          ],
        ),
      ),
    );
  }

  Widget gradientButton(String text, List<Color> colors) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            debugPrint("$text clicked");
          },
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}