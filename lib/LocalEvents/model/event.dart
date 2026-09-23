class Event {
  final String imagePath;
  final String title;
  final String description;
  final String location;
  final String duration;
  final String punchLine1;
  final String punchLine2;
  final List<int> categoryIds;
  final List<String> galleryImages;

  Event({
    required this.imagePath,
    required this.title,
    required this.description,
    required this.location,
    required this.duration,
    required this.punchLine1,
    required this.punchLine2,
    required this.categoryIds,
    this.galleryImages = const [],
  });
}

final fiveKmRunEvent = Event(
  imagePath: "https://images.unsplash.com/photo-1517457373958-b7bdd4587205",
  title: "5 kilometer downtown run",
  description: "",
  location: "",
  duration: "",
  punchLine1: "",
  punchLine2: "",
  categoryIds: [0, 1],
);

final cookingEvent = Event(
  imagePath: "https://images.unsplash.com/photo-1517457373958-b7bdd4587205",
  title: "Cooking event",
  description: "",
  location: "",
  duration: "",
  punchLine1: "",
  punchLine2: "",
  categoryIds: [0, 1],
);

final musicConcert = Event(
  imagePath: "https://images.unsplash.com/photo-1517457373958-b7bdd4587205",
  title: "Music concert",
  description: "",
  location: "",
  duration: "",
  punchLine1: "",
  punchLine2: "",
  categoryIds: [0, 1],
);

final golfCompetition = Event(
  imagePath: "https://images.unsplash.com/photo-1517457373958-b7bdd4587205",
  title: "Golf competition",
  description: "",
  location: "",
  duration: "",
  punchLine1: "",
  punchLine2: "",
  categoryIds: [0, 1],
);

final events = [fiveKmRunEvent, cookingEvent, musicConcert, golfCompetition];
