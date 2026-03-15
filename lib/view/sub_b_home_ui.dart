import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubBHomeUI extends StatelessWidget {
  const SubBHomeUI({super.key});

  Future<void> callNumber(String number) async {
    final Uri uri = Uri.parse("tel:$number");
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {

     List data = [
      {"img":"q1.jpg","name":"เหตุด่วนเหตุร้าย","num":"191"},
      {"img":"q2.jpg","name":"แจ้งไฟไหม้","num":"199"},
      {"img":"q3.jpg","name":"คนหาย","num":"1192"},
      {"img":"q4.jpg","name":"อุบัติเหตุทางน้ำ","num":"1196"},
      {"img":"q5.jpg","name":"แจ้งคนหาย","num":"1300"},
      {"img":"q6.jpg","name":"ศูนย์ปลอดภัยคมนาคม","num":"1356"},
      {"img":"q7.jpg","name":"หน่วยแพทย์กู้ชีพ","num":"1554"},
      {"img":"q8.jpg","name":"ศูนย์เอราวัณ","num":"1646"},
      {"img":"q9.jpg","name":"แพทย์ฉุกเฉิน","num":"1669"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: data.length,
      itemBuilder: (context, index) {

        return Container(
          margin: const EdgeInsets.only(bottom:14),

          child: Card(
            elevation:6,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),

              // กรอบสีแดง
              side: const BorderSide(
                color: Colors.red,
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

                      border: Border.all(
                        color: Colors.red,
                        width: 1.5,
                      ),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(10),

                      child: Image.asset(
                        "assets/images/${data[index]["img"]!}",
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
                          data[index]["name"]!,
                          style: const TextStyle(
                            fontSize:18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height:6),

                        Text(
                          data[index]["num"]!,
                          style: const TextStyle(
                            fontSize:16,
                            color: Colors.grey,
                          ),
                        ),

                      ],
                    ),
                  ),

                  /// ปุ่มโทร
                  ElevatedButton.icon(
                    onPressed: (){
                      callNumber(data[index]["num"]!);
                    },

                    icon: const Icon(Icons.call,size:18),

                    label: const Text("โทร"),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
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