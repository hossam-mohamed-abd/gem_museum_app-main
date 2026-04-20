import 'package:gem_museum_app/models/civilization_model.dart';

class CivilizationData {
  static const List<CivilizationModel> topics = [
    CivilizationModel(
      id: "gods",
      title: "Gods of Egypt",
      description: "Discover the powerful deities worshiped in ancient Egypt.",
      longDescription:
          "Ancient Egyptians believed in many gods who controlled nature, life, and the afterlife. Major gods included Ra, the sun god, Osiris, the god of the afterlife, and Anubis, the protector of mummies. Temples were built to honor these gods, and priests performed rituals to maintain harmony between humans and the divine world.",
      image: "assets/images/civilization/gods.jpg",
    ),

    CivilizationModel(
      id: "daily_life",
      title: "Daily Life",
      description:
          "Explore how ordinary Egyptians lived thousands of years ago.",
      longDescription:
          "Daily life in ancient Egypt revolved around farming, family, and religion. Most Egyptians were farmers who relied on the Nile River for irrigation. Homes were built from mud bricks, and people wore linen clothing. Children helped their families while learning skills needed for adulthood.",
      image: "assets/images/civilization/daily_life.jpg",
    ),

    CivilizationModel(
      id: "pyramids",
      title: "Building the Pyramids",
      description: "Learn how the great pyramids were engineered.",
      longDescription:
          "The pyramids of Egypt are among the most remarkable engineering achievements in human history. Built as tombs for pharaohs, they required thousands of workers, precise planning, and advanced construction techniques. The Great Pyramid of Giza remains one of the Seven Wonders of the Ancient World.",
      image: "assets/images/civilization/pyramids.jpg",
    ),

    CivilizationModel(
      id: "religion",
      title: "Egyptian Religion",
      description: "Understand the beliefs and rituals of ancient Egypt.",
      longDescription:
          "Religion played a central role in ancient Egyptian life. Egyptians believed in an afterlife where the soul continued its journey. Rituals, offerings, and temples were essential parts of religious practice. Priests served as intermediaries between the gods and the people.",
      image: "assets/images/civilization/religion.jpg",
    ),

    CivilizationModel(
      id: "art",
      title: "Egyptian Art",
      description: "Explore the unique artistic style of ancient Egypt.",
      longDescription:
          "Egyptian art is known for its distinctive style and symbolism. Artists followed strict rules to represent people, gods, and animals. Paintings, sculptures, and carvings decorated temples and tombs, telling stories about daily life and the afterlife.",
      image: "assets/images/civilization/art.jpg",
    ),

    CivilizationModel(
      id: "timeline",
      title: "Ancient Egypt Timeline",
      description: "Discover the historical periods of ancient Egypt.",
      longDescription:
          "The history of ancient Egypt spans thousands of years and includes several major periods. These include the Old Kingdom, known for pyramid building, the Middle Kingdom, a time of stability and art, and the New Kingdom, the era of powerful pharaohs such as Ramses II and Tutankhamun.",
      image: "assets/images/civilization/timeline.jpg",
    ),
  ];
}
