import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/view/abot_ui.dart';
import 'package:flutter_thai_hotline_app/view/sub_a_home_ui.dart';
import 'package:flutter_thai_hotline_app/view/sub_b_home_ui.dart';
import 'package:flutter_thai_hotline_app/view/sub_c_home_ui.dart';
import 'package:flutter_thai_hotline_app/view/sub_d_home_ui.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {

  int _index = 0;

  final pages = const [
    SubAHomeUI(),
    SubBHomeUI(),
    SubCHomeUI(),
    SubDHomeUI(),
  ];

  final titles = [
    "การเดินทาง",
    "อุบัติเหตุ",
    "ธนาคาร",
    "สาธารณูปโภค"
  ];

  final images = [
    "assets/images/ac2.jpg",
    "assets/images/Tr1.jpg",
    "assets/images/Ba3.jpg",
    "assets/images/ut4.jpg"
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      /// APPBAR
      appBar: AppBar(
        title: const Text(
          "สายด่วน THAILAND",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue[700],

        actions: [

          Padding(
            padding: const EdgeInsets.only(right: 12),

            child: GestureDetector(

              onTap: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AboutUI(),
                  ),
                );

              },

              child: Container(

                width: 34,
                height: 34,

                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                ),

                child: const Icon(
                  Icons.info_outline,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),

        ],
      ),

      /// BODY
      body: Column(
        children: [

          const SizedBox(height: 15),

          /// TITLE
          Text(
            titles[_index],
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          /// IMAGE CARD
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 15),
            height: 180,
            width: double.infinity,

            decoration: BoxDecoration(

              borderRadius: BorderRadius.circular(20),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                )
              ],
            ),

            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),

              child: Stack(
                children: [

                  /// IMAGE
                  Positioned.fill(
                    child: Image.asset(
                      images[_index],
                      fit: BoxFit.cover,
                    ),
                  ),

                  /// OVERLAY
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.5),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),

                  /// TEXT ON IMAGE
                  Positioned(
                    bottom: 15,
                    left: 15,
                    child: Text(
                      titles[_index],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          /// CONTENT PAGE
          Expanded(
            child: pages[_index],
          ),

        ],
      ),

      /// BOTTOM NAVBAR
      bottomNavigationBar: BottomNavigationBar(

        currentIndex: _index,

        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.blue[800],
        unselectedItemColor: Colors.grey,

        onTap: (value) {

          setState(() {
            _index = value;
          });

        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.directions_car),
            label: "การเดินทาง",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.warning),
            label: "อุบัติเหตุ",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance),
            label: "ธนาคาร",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.power),
            label: "สาธารณูปโภค",
          ),

        ],
      ),
    );
  }
}