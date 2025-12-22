import 'package:flutter/material.dart';

class CustomeFoodCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final int kcal;
  final String time;

  const CustomeFoodCard({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.kcal,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xff0633361a),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 1,
            offset: const Offset(0, 1),
            spreadRadius: 0.1,
          ),
        ],
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              //clip this iamge
              ClipRRect(
                borderRadius: BorderRadius.circular(15), // زاوية القص
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover, // يملأ الحاوية مع القص
                  width: double.infinity,
                  height: 150, //
                ),
              ),

              Image.asset("assets/images/Love.png"),
            ],
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xff0A2533),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [
                  const Icon(Icons.local_fire_department),
                  Text("$kcal Kcal"),
                ],
              ),
              Row(children: [const Icon(Icons.access_time), Text(time)]),
            ],
          ),
        ],
      ),
    );
  }
}
