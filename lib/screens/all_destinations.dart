import 'package:flutter/material.dart';
import 'package:travel_app/models/destination_model.dart';
import 'package:travel_app/screens/deatils_page.dart';

class AllDestinations extends StatefulWidget {
  const AllDestinations({super.key});

  @override
  State<AllDestinations> createState() => _AllDestinationsState();
}

class _AllDestinationsState extends State<AllDestinations> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Back button row
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(width: 20),
                Container(
                  alignment: Alignment.center,
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xfff7f7f9),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(100),
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Title
            Center(
              child: Text.rich(
                TextSpan(
                  text: "All",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: 30,
                    // fontFamily: "Geometr415", // enable only if declared
                  ),
                  children: [
                    TextSpan(
                      text: " Destinations",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xffff7029),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Destination list
            Expanded(
              child: ListView.builder(
                itemCount: DestinationModel.destinations.length,
                itemBuilder: (context, index) {
                  final dests = DestinationModel.destinations[index];

                  return Card(
                    color: Colors.white,
                    elevation: 3.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    margin: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    clipBehavior:
                        Clip.antiAlias, // ensures ripple + image are clipped
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  Details(destinationDetail: dests),
                            ));
                      },
                      child: Column(
                        children: [
                          Container(
                            height: 270,
                            width: double.infinity,
                            margin: const EdgeInsets.all(16),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(21),
                              child: Image.asset(
                                dests.image,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          // Name + Rating
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                dests.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 20),
                              const Icon(Icons.star, color: Colors.amber),
                              Text(dests.rating),
                            ],
                          ),

                          const SizedBox(height: 5),

                          // Location
                          SizedBox(
                            height: 21,
                            width: 230,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.pin_drop_outlined,
                                  color: Color(0xff959ba3),
                                  size: 16,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  dests.location,
                                  style: const TextStyle(
                                    color: Color(0xff959ba2),
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
