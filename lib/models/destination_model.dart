class DestinationModel {
  final String image;
  final String name;
  final String rating;
  final String location;

  DestinationModel({
    required this.name,
    required this.rating,
    required this.location,
    required this.image,
  });
  static List<DestinationModel> destinations = [
    DestinationModel(
        name: "Murree",
        rating: "4.5",
        location: "Pir Panjal Range, Punjab",
        image: 'assets/images/murree.png'),
    DestinationModel(
        name: "Catholic Church",
        rating: "4.7",
        location: 'Khanspur, KPK',
        image: 'assets/images/virgin_catholic_church.png'),
    DestinationModel(
        name: 'Passu Cones',
        rating: "5.0",
        location: 'Gojal Valley, Gilgit',
        image: 'assets/images/passu_cones.png'),
    DestinationModel(
        name: 'Fairy Meadows',
        rating: "4.9",
        location: 'Gilgit Baltistan',
        image: 'assets/images/fairy_meadows.png'),
    DestinationModel(
        name: 'Saif-Ul-Malook',
        rating: "4.6",
        location: 'Naran, Kaghan Valley',
        image: 'assets/saif_ul_malook.png'),
    DestinationModel(
        name: 'Sheosar Lake',
        rating: "4.4",
        location: 'Deosai National Park',
        image: 'assets/sheosar.png'),
    DestinationModel(
        name: 'Mohenjo Daro',
        rating: "4.2",
        location: 'IVC, Sindh',
        image: 'assets/mohenjo_daro.png'),
    DestinationModel(
        name: 'Kalash Valley',
        rating: "4.4",
        location: 'Chitral, KPK',
        image: 'assets/kalash_valley.png'),
    DestinationModel(
        name: 'Cholistan Desert',
        rating: "4.8",
        location: 'Bhawalpur, Punjab',
        image: 'assets/cholistan_desert.png'),
    DestinationModel(
        name: 'Rohtas Fort',
        rating: "3.8",
        location: 'Jhelum, Punjab',
        image: 'assets/rohtas_fort.png'),
    DestinationModel(
        name: 'Multan',
        rating: "4.5",
        location: 'Punjab',
        image: 'assets/multan.png'),
    DestinationModel(
        name: 'Ratti Gali Lake',
        rating: "4.7",
        location: 'Neelum Valley, Kashmir',
        image: 'assets/ratti_gali_lake.png'),
    DestinationModel(
        name: 'test',
        rating: "2.7",
        location: 'heheheh',
        image: 'assets/intro_one.png'),
  ];
}
