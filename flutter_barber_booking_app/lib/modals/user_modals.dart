class AppUserModals {
  final String uid;
  final String email;

  AppUserModals({required this.uid, required this.email});

  // convert user to json
  Map<String, dynamic> toJson() {
    return {"uid": uid, "email": email};
  }

  // convert json to user
  factory AppUserModals.fromJson(Map<String, dynamic> jsonUser) {
    return AppUserModals(uid: jsonUser["uid"], email: jsonUser["email"]);
  }
}
