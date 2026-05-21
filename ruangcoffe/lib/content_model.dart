class UnbordingContent {
  final String image;
  final String title;
  final String description;

  UnbordingContent({
    required this.image,
    required this.title,
    required this.description,
  });
}

List<UnbordingContent> contents = [
  UnbordingContent(
    title: 'RuangCoffe',
    image: 'assets/images/a.png',
    description: "simply dummy text of the printing and typesetting industry. "
                 "Lorem Ipsum has been the industry's standard dummy text ever "
                 "since the 1500s, when an unknown printer took a galley of type and scrambled it.",
  ),
  UnbordingContent(
    title: 'Fast Delivery',
    image: 'assets/images/d.png',
    description: "simply dummy text of the printing and typesetting industry. "
                 "Lorem Ipsum has been the industry's standard dummy text ever "
                 "since the 1500s, when an unknown printer took a galley of type and scrambled it.",
  ),
  UnbordingContent(
    title: 'Quality',
    image: 'assets/images/b.png',
    description: "simply dummy text of the printing and typesetting industry. "
                 "Lorem Ipsum has been the industry's standard dummy text ever "
                 "since the 1500s, when an unknown printer took a galley of type and scrambled it.",
  ),
];
