import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubAHomeUI extends StatelessWidget {
  const SubAHomeUI({super.key});

  Future<void> callNumber(String number) async {
    final Uri uri = Uri(scheme: 'tel', path: number);
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {

    List data = [
      {"img":"s1.jpg","name":"กรมทางหลวงชนบท","num":"1146"},
      {"img":"s2.jpg","name":"ตำรวจท่องเที่ยว","num":"1155"},
      {"img":"s3.jpg","name":"ตำรวจทางหลวง","num":"1193"},
      {"img":"s4.jpg","name":"ข้อมูลจราจร","num":"1197"},
      {"img":"s5.jpg","name":"ขสมก.","num":"1348"},
      {"img":"s6.jpg","name":"บขส.","num":"1490"},
      {"img":"s7.jpg","name":"เส้นทางบนทางด่วน","num":"1543"},
      {"img":"s8.jpg","name":"กรมทางหลวง","num":"1586"},
      {"img":"s9.jpg","name":"การรถไฟแห่งประเทศไทย","num":"1690"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: data.length,

      itemBuilder: (context,index){

        return Container(
          margin: const EdgeInsets.only(bottom:14),

          child: Card(
            elevation:6,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),

              /// กรอบสีเขียว
              side: const BorderSide(
                color: Colors.green,
                width: 1.5,
              ),
            ),

            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Row(
                children: [

                  /// รูปโลโก้
                  Container(
                    width:70,
                    height:70,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,

                      /// กรอบโลโก้สีเขียว
                      border: Border.all(
                        color: Colors.green,
                        width: 1.5,
                      ),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Image.asset(
                        "assets/images/${data[index]["img"]}",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  const SizedBox(width:16),

                  /// ข้อมูล
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          data[index]["name"],
                          style: const TextStyle(
                            fontSize:18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height:6),

                        Text(
                          data[index]["num"],
                          style: const TextStyle(
                            fontSize:17,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),
                        ),

                      ],
                    ),
                  ),

                  /// ปุ่มโทร
                  ElevatedButton(
                    onPressed: (){
                      callNumber(data[index]["num"]);
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      elevation:3,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),

                      padding: const EdgeInsets.symmetric(
                        horizontal:18,
                        vertical:12,
                      ),
                    ),

                    child: const Row(
                      children: [
                        Icon(Icons.call,size:18),
                        SizedBox(width:6),
                        Text("โทร"),
                      ],
                    ),
                  )

                ],
              ),
            ),
          ),
        );
      },
    );
  }
}