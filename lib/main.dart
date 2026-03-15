import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ResponsiveWorkshopPage(),
    );
  }
}

class ResponsiveWorkshopPage extends StatefulWidget {
  const ResponsiveWorkshopPage({super.key});

  @override
  State<ResponsiveWorkshopPage> createState() => _ResponsiveWorkshopPageState();
}

class _ResponsiveWorkshopPageState extends State<ResponsiveWorkshopPage> {

  int hoveredIndex = -1;

  void showActivatedSnackBar() {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        const SnackBar(
          content: Text('Activated 🎉'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {

    final width = MediaQuery.of(context).size.width;

    int columns;

    if (width < 600) {
      columns = 1; // mobile
    } else if (width < 900) {
      columns = 2; // tablet
    } else {
      columns = 4; // web
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7EEF7),

      appBar: AppBar(
        title: const Text("Mouse & Touch Workshop"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: GridView.builder(
            itemCount: 8,

            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: 1.5,
            ),

            itemBuilder: (context, index) {

              bool hovering = hoveredIndex == index;

              Color buttonColor =
                  (kIsWeb && hovering) ? Colors.grey : const Color(0xFF1E88E5);

              final button = AnimatedContainer(
                duration: const Duration(milliseconds: 120),

                decoration: BoxDecoration(
                  color: buttonColor,
                  borderRadius: BorderRadius.circular(12),

                  boxShadow: [
                    BoxShadow(
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                      color: Colors.black.withOpacity(0.15),
                    ),
                  ],
                ),

                alignment: Alignment.center,

                child: Text(
                  'Button ${index + 1}\nHover / Tap',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );

              if (!kIsWeb) {
                return GestureDetector(
                  onTap: showActivatedSnackBar,
                  child: button,
                );
              }

              return MouseRegion(
                onEnter: (_) => setState(() => hoveredIndex = index),
                onExit: (_) => setState(() => hoveredIndex = -1),
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: showActivatedSnackBar,
                  child: button,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}