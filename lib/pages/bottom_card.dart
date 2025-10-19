import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class bottom_card extends StatelessWidget {
  final String img;
  final String jobTitle;
  final String companyName;
  final String hourleyRate;
  const bottom_card({
    super.key,
    required this.img,
    required this.jobTitle,
    required this.companyName,
    required this.hourleyRate,
  });

  @override
  Widget build(BuildContext context) {

    var jobTitleStyle = GoogleFonts.ubuntu(fontSize: 20,fontWeight: FontWeight.bold);


    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 80,
          color: Colors.grey[200],
          padding: EdgeInsets.all(10),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.all(10),
                child: Image.asset(img),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10,top: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(jobTitle,style: jobTitleStyle),
                    Text(companyName,style: TextStyle(
                      color: Colors.grey[600],
                    ),),
                  ],
                ),
              ),
              Spacer(),
              Container(
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.white,width: 2),
                  ),
                  padding: EdgeInsets.all(5),
                  child: Text('\$${hourleyRate}hr',style: TextStyle(
                    color: Colors.white,
                  ),)),
            ],
          ),
        ),
      ),
    );
  }
}

