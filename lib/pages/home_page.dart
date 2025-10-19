import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../jobCard.dart';
import 'bottom_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  var myStyle = GoogleFonts.oswald(fontSize: 25,fontWeight: FontWeight.bold);


  final List jobForYou =[
    //[company name, jobTitle, logoImagePath, hourlyRate]
    ['Uber','Software Engineer','asset/uber.png','45','Full-Time'],
    ['Google','Ui Designer','asset/google.png','25','Part-time'],
    ['Apple','AI Developer','asset/apple-logo.png','50','Full-time'],
    ['microsoft','Web Developer','asset/microsoft.png','35','Part-time'],
  ];

  final List myBottomCard = [
    //[img ,jobTitle,company name, 'hourleyRate ];
    ['asset/microsoft.png','Flutter Developer','Microsoft','33'],
    ['asset/apple-logo.png','Ui & Ux Designer','Apple','25'],
    ['asset/uber.png','AI Developer','Uber','40'],
    ['asset/google.png','Flutter Developer','Google','45'],
    ['asset/microsoft.png','Flutter Developer','Microsoft','33'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 35,),
              //icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border:Border.all(
                        color: Colors.white,
                        width:4,
                      ),
                      borderRadius: BorderRadius.circular(5),
                    ),
                      padding: EdgeInsets.all(5),
                      height: 40,
                      child: Image.asset('asset/menu(1).png'),),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Colors.white,width: 2),
                    ),
                      padding: EdgeInsets.all(7),
                      child: Icon(Icons.person)),
                ],
              ),
              const SizedBox(height: 20,),
              //discover a new path
              Text('Discover a New Path',style: myStyle,),
              const SizedBox(height: 20,),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: TextField(
                    //    textAlignVertical: TextAlignVertical.center,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          contentPadding: EdgeInsets.only(top: 10),//
                          filled: true,
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.search_rounded,size: 28,color: Colors.grey,),
                          hintText: 'Search for a job...',
                          hintStyle: TextStyle(
                            color: Colors.grey,
                            fontSize: 19,
                          )
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 5,),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      border: Border.all(color: Colors.white,width: 2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    padding: EdgeInsets.all(5),
                    height: 45,
                    child: Image.asset('asset/options.png'),
                  ),
                ],
              ),
              SizedBox(height: 18,),
              //for you
              Text('For You',style: myStyle,),
              //listview.builder(horizontally)
              Container(
                height: 150,
                child: ListView.builder(
                    itemCount: jobForYou.length,
                    scrollDirection:Axis.horizontal,
                    itemBuilder: (context, index) {
                      return job_card(
                        jobTitle: jobForYou[index][1],
                        img: jobForYou[index][2],
                        fullpart: jobForYou[index][4],
                        hourleyRate: jobForYou[index][3],
                      );
                    },),
              ),
              SizedBox(height: 12,),
              //recently added
              Text("Recently Added",style: myStyle,),
              //listView.builder(vertical)
               Expanded(
                 child: ListView.builder(
                   itemCount: myBottomCard.length,
                     itemBuilder: (context, index) {
                       return bottom_card(
                         img: myBottomCard[index][0],
                         hourleyRate: myBottomCard[index][3] ,
                         jobTitle: myBottomCard[index][1],
                         companyName: myBottomCard[index][2],
                       );
                     },),
               )

                ],

              ),
        ),
    );
  }
}


