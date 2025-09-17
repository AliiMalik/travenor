import 'package:flutter/material.dart';
import 'package:travel_app/models/destination_model.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 15,
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 50,
                      width: 140,
                      decoration: BoxDecoration(
                        color: Color(0xfff7f7f9),
                        // color: Colors.blue,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Image.asset(
                              'assets/images/Group_30.png',
                            ),
                            Text(
                              "UserName",
                              style: TextStyle(fontWeight: FontWeight.w500),
                            )
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Color(0xfff7f7f9),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Icon(
                        Icons.notifications_outlined,
                        size: 30,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                child: Text.rich(
                    textAlign: TextAlign.start,
                    TextSpan(
                        text: "Explore the",
                        style: TextStyle(
                          fontSize: 40,
                        ),
                        children: [
                          TextSpan(
                              text: "\nBeautiful",
                              style: TextStyle(fontWeight: FontWeight.bold),
                              children: [
                                TextSpan(
                                    text: " world!",
                                    style: TextStyle(color: Color(0xffff7029)))
                              ])
                        ])),
              ),
              Container(
                height: 300,
                margin: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    DestinationModel dests = DestinationModel.destinations[8];
                    return Column(
                      // mainAxisAlignment: MainAxisAlignment.,
                      children: [
                        Container(
                          height: 200,
                          width: 150,
                          margin: EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(blurRadius: 6, color: Colors.black)
                            ],
                            color: Colors.black87,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.asset(
                                'assets/images/cholistan_desert.png',
                                fit: BoxFit.cover,
                              )),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(dests.name),
                            Text(dests.rating),
                          ],
                        ),
                      ],
                    );
                  },
                  itemCount: DestinationModel.destinations.length,
                  scrollDirection: Axis.horizontal,
                ),
              )
            ],
          ),
        ));
  }
}
