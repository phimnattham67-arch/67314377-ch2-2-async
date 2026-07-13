Future<Map<String, dynamic>> fetchProfile(int userId) async {
  await Future.delayed(Duration(seconds: 2));

  if (userId <= 0) {
    throw Exception("Invalid user ID");
  }

  return {
    "id": userId,
    "name": "Ha Yerin",
    "email": "yerin.ha@example.com",
  };
}

Future<void> main() async {
  int userId = 1;

  try {
    print("Fetching profile...");

    Map<String, dynamic> profile = await fetchProfile(userId);

    print("Profile loaded successfully!");
    print("ID: ${profile["id"]}");
    print("Name: ${profile["name"]}");
    print("Email: ${profile["email"]}");
  } catch (e) {
    print("Error: $e");
  } finally {
    print("Request finished.");
  }
}