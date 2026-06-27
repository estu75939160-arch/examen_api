class RandomUser {
  final String firstName;
  final String lastName;
  final String email;
  final String image;

  RandomUser({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.image,
  });

  factory RandomUser.fromJson(Map<String, dynamic> json) {
    return RandomUser(
      firstName: json['name']['first'],
      lastName: json['name']['last'],
      email: json['email'],
      image: json['picture']['large'],
    );
  }
}