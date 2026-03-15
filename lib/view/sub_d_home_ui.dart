import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubDHomeUI extends StatelessWidget {
  const SubDHomeUI({super.key});

  Future<void> callNumber(String number) async {
    final Uri uri = Uri.parse("tel:$number");
    await launchUrl(uri);
  }

  Widget card(IconData icon, String name, String number) {

    return Container(
      margin: const EdgeInsets.symmetric(horizontal:14,vertical:8),

      child: Card(
        elevation:8,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),

          // กรอบ Card สีเหลือง
          side: BorderSide(
            color: Colors.yellow.shade700,
            width: 1.5,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Row(
            children: [

              /// Icon
              Container(
                width:60,
                height:60,

                decoration: BoxDecoration(
                  color: Colors.yellow.shade100,
                  shape: BoxShape.circle,

                  // กรอบ Icon
                  border: Border.all(
                    color: Colors.yellow.shade700,
                    width: 1.5,
                  ),
                ),

                child: Icon(
                  icon,
                  size:34,
                  color: Colors.yellow[900],
                ),
              ),

              const SizedBox(width:16),

              /// ข้อมูล
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      name,
                      style: const TextStyle(
                        fontSize:18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height:6),

                    Text(
                      number,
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
                  callNumber(number);
                },

                icon: const Icon(Icons.call,size:18),
                label: const Text("โทร"),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow[400],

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
  }

  @override
  Widget build(BuildContext context) {

    return ListView(
      children: [

        card(Icons.flash_on,"ไฟฟ้านครหลวง","1130"),
        card(Icons.flash_on,"ไฟฟ้าส่วนภูมิภาค","1129"),
        card(Icons.bolt,"ไฟฟ้าฝ่ายผลิต","1416"),
        card(Icons.water_drop,"การประปานครหลวง","1125"),
        card(Icons.water,"การประปาส่วนภูมิภาค","1662"),
        card(Icons.phone_android,"True","1242"),
        card(Icons.phone_android,"Dtac","1678"),
        card(Icons.phone_android,"AIS","1175"),

      ],
    );
  }
}