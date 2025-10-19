import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class job_card extends StatelessWidget {
  final String img;
  final String jobTitle;
  final String hourleyRate;
  final String fullpart;
  const job_card({
    super.key,
    required this.img,
    required this.jobTitle,
    required this.hourleyRate,
    required this.fullpart,
  });

  @override
  Widget build(BuildContext context) {

     var jobTitleStyle = GoogleFonts.ubuntu(fontSize: 20,fontWeight: FontWeight.bold);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: 250,
        height: 150,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                      height:50,
                      child: Image.asset(img)),
                  Container(
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      padding: EdgeInsets.all(4),
                      child: Text(fullpart,style: TextStyle(
                        color: Colors.white,
                      ),)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Text(jobTitle,style: jobTitleStyle,),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Text('\$${hourleyRate}/hr',style: TextStyle(
                fontSize: 15,
                color: Colors.grey[600],
              ),),
            ),

          ],
        ),
      ),
    );
  }
}
