class DestinationModel {
  final String image;
  final String name;
  final String rating;
  final String location;
  final String description;
  final String price;
  final String dates;
  final String id;

  DestinationModel(
      {required this.name,
      required this.rating,
      required this.location,
      required this.image,
      required this.description,
      required this.price,
      required this.dates,
      required this.id});

  static List<DestinationModel> destinations = [
    DestinationModel(
        id: "1",
        name: "Murree",
        rating: "4.5",
        location: "Pir Panjal Range, Punjab",
        image: 'assets/images/murree.png',
        price: "25,000 PKR",
        dates: "15th Oct - 18th Oct",
        description:
            "Murree is a beautiful hill station located in the Pir Panjal Range. Known for its scenic beauty, cool climate, and colonial architecture, it offers breathtaking views of snow-capped mountains and lush green valleys. Perfect for family vacations and nature lovers seeking a peaceful retreat from city life."),
    DestinationModel(
        id: "2",
        name: "Catholic Church",
        rating: "4.7",
        location: 'Khanspur, KPK',
        image: 'assets/images/virgin_catholic_church.png',
        price: "30,000 PKR",
        dates: "22nd Sep - 25th Sep",
        description:
            "This historic Catholic Church in Khanspur stands as a testament to the region's diverse religious heritage. The beautiful architecture and serene atmosphere make it a popular destination for both pilgrims and tourists interested in historical and cultural sites."),
    DestinationModel(
        id: "3",
        name: 'Passu Cones',
        rating: "5.0",
        location: 'Gojal Valley, Gilgit',
        image: 'assets/images/passu_cones.png',
        price: "85,000 PKR",
        dates: "10th Nov - 16th Nov",
        description:
            "The iconic Passu Cones are dramatic pyramid-shaped peaks that rise majestically from the Hunza Valley. These geological wonders offer spectacular views and are a photographer's paradise. The unique formation and surrounding glacial landscape make it one of Pakistan's most recognizable landmarks."),
    DestinationModel(
        id: "4",
        name: 'Fairy Meadows',
        rating: "4.9",
        location: 'Gilgit Baltistan',
        image: 'assets/images/fairy_meadows.png',
        price: "95,000 PKR",
        dates: "5th Dec - 12th Dec",
        description:
            "Fairy Meadows is a grassland near the base of Nanga Parbat, the ninth highest mountain in the world. This enchanting destination offers unparalleled views of the killer mountain and serves as a base camp for mountaineers. The pristine meadows and crystal-clear streams create a magical atmosphere."),
    DestinationModel(
        id: "5",
        name: 'Saif-Ul-Malook',
        rating: "4.6",
        location: 'Naran, Kaghan Valley',
        image: 'assets/images/saif_ul_malook.png',
        price: "45,000 PKR",
        dates: "28th Sep - 2nd Oct",
        description:
            "Lake Saif-ul-Malook is a legendary alpine lake surrounded by snow-capped peaks in the Kaghan Valley. According to local folklore, it's associated with a fairy tale of love. The crystal-clear waters reflect the surrounding mountains, creating a mesmerizing view that attracts thousands of visitors annually."),
    DestinationModel(
        id: "6",
        name: 'Sheosar Lake',
        rating: "4.4",
        location: 'Deosai National Park',
        image: 'assets/images/sheosar.png',
        price: "70,000 PKR",
        dates: "18th Oct - 24th Oct",
        description:
            "Sheosar Lake is the highest lake in Deosai National Park, known as the 'Land of Giants'. This pristine alpine lake is surrounded by vast plains and offers a unique ecosystem. The area is famous for its brown bears, wildflowers, and stunning sunset views over the Himalayan ranges."),
    DestinationModel(
        id: "7",
        name: 'Mohenjo Daro',
        rating: "4.2",
        location: 'IVC, Sindh',
        image: 'assets/images/mohenjo_daro.png',
        price: "20,000 PKR",
        dates: "12th Sep - 14th Sep",
        description:
            "Mohenjo Daro is an archaeological site of the Indus Valley Civilization, dating back to 2500 BCE. This UNESCO World Heritage Site showcases one of the world's earliest urban settlements with advanced drainage systems, planned cities, and sophisticated architecture that continues to amaze historians and visitors alike."),
    DestinationModel(
        id: "8",
        name: 'Kalash Valley',
        rating: "4.4",
        location: 'Chitral, KPK',
        image: 'assets/images/kalash_valley.png',
        price: "60,000 PKR",
        dates: "25th Nov - 30th Nov",
        description:
            "Kalash Valley is home to the unique Kalash people who have preserved their ancient culture and traditions for centuries. The valley offers stunning natural beauty with terraced fields, wooden houses, and vibrant festivals. It's a cultural treasure where visitors can experience a way of life unchanged by time."),
    DestinationModel(
        id: "9",
        name: 'Cholistan Desert',
        rating: "4.8",
        location: 'Bhawalpur, Punjab',
        image: 'assets/images/cholistan_desert.png',
        price: "35,000 PKR",
        dates: "8th Oct - 11th Oct",
        description:
            "The Cholistan Desert, also known as Rohi, is a vast desert region famous for its golden sand dunes and the historic Derawar Fort. This desert offers camel safaris, cultural experiences with local communities, and stunning sunsets. The annual Cholistan Desert Rally adds adventure to this mystical landscape."),
    DestinationModel(
        id: "10",
        name: 'Rohtas Fort',
        rating: "3.8",
        location: 'Jhelum, Punjab',
        image: 'assets/images/rohtas_fort.png',
        price: "22,000 PKR",
        dates: "3rd Sep - 5th Sep",
        description:
            "Rohtas Fort is a 16th-century fortress built by Sher Shah Suri. This UNESCO World Heritage Site represents the pinnacle of Muslim military architecture in the Indian subcontinent. The massive walls, intricate gateways, and strategic location make it a fascinating destination for history enthusiasts."),
    DestinationModel(
        id: "11",
        name: 'Multan',
        rating: "4.5",
        location: 'Punjab',
        image: 'assets/images/multan.png',
        price: "28,000 PKR",
        dates: "20th Sep - 23rd Sep",
        description:
            "Multan, known as the 'City of Saints', is one of Pakistan's oldest cities with a rich history spanning over 5,000 years. Famous for its Sufi shrines, beautiful blue pottery, and historical monuments, Multan offers a deep dive into Pakistan's spiritual and cultural heritage."),
    DestinationModel(
        id: "12",
        name: 'Ratti Gali Lake',
        rating: "4.7",
        location: 'Neelum Valley, Kashmir',
        image: 'assets/images/ratti_gali_lake.png',
        price: "75,000 PKR",
        dates: "14th Nov - 20th Nov",
        description:
            "Ratti Gali Lake is a glacial lake located in the Neelum Valley of Kashmir. Surrounded by snow-capped peaks and alpine meadows, this pristine lake offers breathtaking views and excellent trekking opportunities. The turquoise waters and dramatic mountain backdrop create an unforgettable experience for adventure seekers."),
    DestinationModel(
        id: "13",
        name: "Hunza Valley",
        rating: "4.9",
        location: "Gilgit-Baltistan",
        image: 'assets/images/hunza_valley.png',
        price: "80,000 PKR",
        dates: "15th Apr - 22nd Apr",
        description:
            "Hunza Valley is a mountainous paradise known for its breathtaking landscapes, ancient Baltit Fort, and the famous Passu Cones. The valley offers stunning views of Rakaposhi and Ultar Sar peaks, with friendly locals and rich cultural heritage."),
    DestinationModel(
        id: "14",
        name: "Skardu",
        rating: "4.8",
        location: "Gilgit-Baltistan",
        image: 'assets/images/skardu.png',
        price: "90,000 PKR",
        dates: "10th Jul - 17th Jul",
        description:
            "Gateway to the world's highest peaks including K2, Skardu is surrounded by dramatic mountains and serves as base for trekking expeditions. Visit Shangrila Resort and the stunning Satpara Lake."),
    DestinationModel(
        id: "15",
        name: "Naran",
        rating: "4.6",
        location: "Kaghan Valley, KPK",
        image: 'assets/images/naran.png',
        price: "40,000 PKR",
        dates: "20th May - 25th May",
        description:
            "Naran is a popular tourist town in Kaghan Valley, serving as the gateway to Lake Saif-ul-Mulook and other scenic spots. Enjoy river rafting, hiking, and cool mountain air."),
    DestinationModel(
        id: "16",
        name: "Swat Valley",
        rating: "4.7",
        location: "Khyber Pakhtunkhwa",
        image: 'assets/images/swat_valley.png',
        price: "55,000 PKR",
        dates: "5th Jun - 12th Jun",
        description:
            "Known as the 'Switzerland of Pakistan', Swat Valley offers lush green valleys, gushing rivers, and ancient Buddhist sites. Visit Malam Jabba ski resort and Marghazar White Palace."),
    DestinationModel(
        id: "17",
        name: "Neelum Valley",
        rating: "4.8",
        location: "Azad Kashmir",
        image: 'assets/images/neelum_valley.png',
        price: "65,000 PKR",
        dates: "1st Sep - 8th Sep",
        description:
            "A picturesque valley with crystal-clear rivers, lush forests, and traditional Kashmiri villages. Explore Keran, Sharda, and other scenic spots along the Neelum River."),
    DestinationModel(
        id: "18",
        name: "Islamabad",
        rating: "4.3",
        location: "Capital Territory",
        image: 'assets/images/islamabad.png',
        price: "30,000 PKR",
        dates: "10th Mar - 15th Mar",
        description:
            "Pakistan's modern capital city nestled against the Margalla Hills. Visit Faisal Mosque, Daman-e-Koh, Lok Virsa Museum, and enjoy the city's well-planned infrastructure."),
    DestinationModel(
        id: "19",
        name: "Lahore",
        rating: "4.7",
        location: "Punjab",
        image: 'assets/images/lahore.png',
        price: "35,000 PKR",
        dates: "20th Oct - 25th Oct",
        description:
            "The cultural heart of Pakistan with Mughal architecture, vibrant food streets, and historical sites like Badshahi Mosque, Lahore Fort, and Shalimar Gardens."),
    DestinationModel(
        id: "20",
        name: "Karachi",
        rating: "4.2",
        location: "Sindh",
        image: 'assets/images/karachi.png',
        price: "40,000 PKR",
        dates: "15th Nov - 20th Nov",
        description:
            "Pakistan's largest city and economic hub offering beaches, historical sites, and diverse cuisine. Visit Clifton Beach, Quaid's Mausoleum, and Mohatta Palace."),
    DestinationModel(
        id: "21",
        name: "Ziarat",
        rating: "4.4",
        location: "Balochistan",
        image: 'assets/images/ziarat.png',
        price: "50,000 PKR",
        dates: "5th Jul - 10th Jul",
        description:
            "Famous for its juniper forest (one of the world's largest) and Quaid-e-Azam's residency. Enjoy cool climate and scenic beauty in this hill station."),
    DestinationModel(
        id: "22",
        name: "Gwadar",
        rating: "4.3",
        location: "Balochistan",
        image: 'assets/images/gwadar.png',
        price: "60,000 PKR",
        dates: "25th Jan - 30th Jan",
        description:
            "A port city on the Arabian Sea known for its beautiful beaches, fishing culture, and strategic importance. Visit Hammerhead and Princess of Hope rock formations."),
    DestinationModel(
        id: "23",
        name: "Muzaffarabad",
        rating: "4.5",
        location: "Azad Kashmir",
        image: 'assets/images/muzaffarabad.png',
        price: "45,000 PKR",
        dates: "12th Aug - 18th Aug",
        description:
            "Capital of Azad Kashmir surrounded by mountains and rivers. Visit Red Fort, Pir Chinasi, and enjoy the scenic beauty of Jhelum and Neelum rivers confluence."),
    DestinationModel(
        id: "24",
        name: "Karakoram H",
        rating: "4.8",
        location: "Gilgit-Baltistan to China",
        image: 'assets/images/karakoram_highway.png',
        price: "85,000 PKR",
        dates: "1st Jun - 8th Jun",
        description:
            "The world's highest paved international road offering breathtaking views of mountains, glaciers, and valleys. An engineering marvel through the Karakoram Range."),
    DestinationModel(
        id: "25",
        name: "Deosai Plains",
        rating: "4.7",
        location: "Gilgit-Baltistan",
        image: 'assets/images/deosai_plains.png',
        price: "75,000 PKR",
        dates: "20th Jul - 27th Jul",
        description:
            "The second highest plateau in the world at 4,114 meters, known as the 'Land of Giants'. Home to brown bears and stunning summer flowers."),
    DestinationModel(
        id: "26",
        name: "Attabad Lake",
        rating: "4.6",
        location: "Hunza Valley",
        image: 'assets/images/attabad_lake.png',
        price: "70,000 PKR",
        dates: "15th May - 20th May",
        description:
            "A stunning turquoise lake formed after a landslide in 2010. Offers boat rides with spectacular views of surrounding mountains."),
    DestinationModel(
        id: "27",
        name: "Phander Lake",
        rating: "4.5",
        location: "Upper Chitral",
        image: 'assets/images/phander_lake.png',
        price: "65,000 PKR",
        dates: "8th Aug - 15th Aug",
        description:
            "A hidden gem with emerald green waters surrounded by mountains. Perfect for fishing, camping, and photography."),
    DestinationModel(
        id: "28",
        name: "Shogran",
        rating: "4.4",
        location: "Kaghan Valley",
        image: 'assets/images/shogran.png',
        price: "45,000 PKR",
        dates: "25th Jun - 30th Jun",
        description:
            "A beautiful meadow offering panoramic views of Malika Parbat and Makra Peak. Ideal for hiking and nature walks."),
    DestinationModel(
        id: "29",
        name: "Harappa",
        rating: "4.1",
        location: "Punjab",
        image: 'assets/images/harappa.png',
        price: "25,000 PKR",
        dates: "5th Feb - 8th Feb",
        description:
            "Archaeological site of the ancient Indus Valley Civilization, contemporary with Mohenjo-daro. Explore ruins dating back to 2600 BCE."),
    DestinationModel(
        id: "30",
        name: "Makli Necropolis",
        rating: "4.3",
        location: "Thatta, Sindh",
        image: 'assets/images/makli_necropolis.png',
        price: "30,000 PKR",
        dates: "18th Dec - 22nd Dec",
        description:
            "One of the world's largest funeral sites with tombs and graves spanning 400 years. A UNESCO World Heritage Site showcasing Islamic architecture."),
    DestinationModel(
        id: "31",
        name: "Malam Jabba",
        rating: "4.5",
        location: "Swat Valley",
        image: 'assets/images/malam_jabba.png',
        price: "60,000 PKR",
        dates: "10th Jan - 15th Jan",
        description:
            "Pakistan's premier ski resort with modern facilities. Enjoy skiing, snowboarding, and stunning views of the Hindu Kush range."),
    DestinationModel(
        id: "32",
        name: "Rama Meadow",
        rating: "4.6",
        location: "Astore Valley",
        image: 'assets/images/rama_meadow.png',
        price: "70,000 PKR",
        dates: "22nd Sep - 28th Sep",
        description:
            "A picturesque alpine meadow with crystal-clear streams and views of Nanga Parbat. Perfect for camping and trekking."),
    DestinationModel(
        id: "33",
        name: "Chitral",
        rating: "4.4",
        location: "Khyber Pakhtunkhwa",
        image: 'assets/images/chitral.png',
        price: "55,000 PKR",
        dates: "15th Aug - 22nd Aug",
        description:
            "A scenic town surrounded by high mountains, known for the Kalash Valley, Chitral Fort, and the Tirich Mir peak."),
    DestinationModel(
        id: "34",
        name: "Taxila",
        rating: "4.2",
        location: "Punjab",
        image: 'assets/images/taxila.png',
        price: "28,000 PKR",
        dates: "8th Mar - 12th Mar",
        description:
            "Ancient archaeological site dating back to Gandhara civilization. Explore Buddhist monasteries, stupas, and museums showcasing ancient artifacts."),
    DestinationModel(
        id: "35",
        name: "Kashmir",
        rating: "4.9",
        location: "Azad Kashmir",
        image: 'assets/images/kashmir.png',
        price: "70,000 PKR",
        dates: "1st May - 7th May",
        description:
            "Heaven on earth with lush valleys, serene lakes, and snow-capped mountains. Explore various valleys and enjoy the region's natural beauty."),
  ];

  static List<DestinationModel> destinationsTwo = [
    DestinationModel(
        id: "3",
        name: 'Passu Cones',
        rating: "5.0",
        location: 'Gojal Valley, Gilgit',
        image: 'assets/images/passu_cones.png',
        price: "85,000 PKR",
        dates: "10th Nov - 16th Nov",
        description:
            "The iconic Passu Cones are dramatic pyramid-shaped peaks that rise majestically from the Hunza Valley. These geological wonders offer spectacular views and are a photographer's paradise. The unique formation and surrounding glacial landscape make it one of Pakistan's most recognizable landmarks."),
    DestinationModel(
        id: "4",
        name: 'Fairy Meadows',
        rating: "4.9",
        location: 'Gilgit Baltistan',
        image: 'assets/images/fairy_meadows.png',
        price: "95,000 PKR",
        dates: "5th Dec - 12th Dec",
        description:
            "Fairy Meadows is a grassland near the base of Nanga Parbat, the ninth highest mountain in the world. This enchanting destination offers unparalleled views of the killer mountain and serves as a base camp for mountaineers. The pristine meadows and crystal-clear streams create a magical atmosphere."),
    DestinationModel(
        id: "9",
        name: 'Cholistan Desert',
        rating: "4.8",
        location: 'Bhawalpur, Punjab',
        image: 'assets/images/cholistan_desert.png',
        price: "35,000 PKR",
        dates: "8th Oct - 11th Oct",
        description:
            "The Cholistan Desert, also known as Rohi, is a vast desert region famous for its golden sand dunes and the historic Derawar Fort. This desert offers camel safaris, cultural experiences with local communities, and stunning sunsets. The annual Cholistan Desert Rally adds adventure to this mystical landscape."),
  ];
}
