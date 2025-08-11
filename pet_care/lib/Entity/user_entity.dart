
class userEntity {
  final String userName ;
  final String age ;
  final String email ;
  final String gender ;


  userEntity({
    required this.userName,
    required this.age,
    required this.email,
    required this.gender,
  });

  Map<String, dynamic> toJson()=>{

      'name': userName,
      'age': age,
      'email': email,
      'gender': gender,
      'createdAt': DateTime.now(),

  };
}