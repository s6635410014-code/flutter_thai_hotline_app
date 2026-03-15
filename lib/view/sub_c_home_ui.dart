import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubCHomeUI extends StatelessWidget {
  const SubCHomeUI({super.key});

  Future<void> callNumber(String number) async {
    final Uri uri = Uri.parse("tel:$number");
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {

    List data = [
      {"img":"b1.jpg","name":"Bangkok Bank","num":"1333"},
      {"img":"b2.jpg","name":"Government Savings Bank","num":"1115"},
      {"img":"b3.jpg","name":"Kasikorn Bank","num":"02 888 8888"},
      {"img":"b4.jpg","name":"Krungthai Bank","num":"02 111 1111"},
      {"img":"b5.jpg","name":"Krungsri","num":"1572"},
      {"img":"b6.jpg","name":"TMBThanachart","num":"1428"},
      {"img":"b7.jpg","name":"LH Bank","num":"1327"},
      {"img":"b8.jpg","name":"G H BANK","num":"02 645 9000"},
      {"img":"b9.jpg","name":"SCB","num":"02 777 7777"},
      {"img":"b10.jpg","name":"UOB","num":"02 285 1555"},
      {"img":"b11.jpg","name":"Tisco","num":"02 633 6000"},
      {"img":"b12.jpg","name":"ธนาคารอิสลาม","num":"02 204 2766"},
      {"img":"b13.jpg","name":"CIMB THAI","num":"02 626 7777"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: data.length,

      itemBuilder: (context,index){

        return Container(
          margin: const EdgeInsets.only(bottom:14),

          child: Card(
            elevation:8,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),

              // กรอบสีน้ำเงิน
              side: const BorderSide(
                color: Colors.blue,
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
                        color: Colors.blue,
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

                  /// ข้อมูลธนาคาร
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
                      callNumber(data[index]["num"]);
                    },

                    icon: const Icon(Icons.call,size:18),
                    label: const Text("โทร"),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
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