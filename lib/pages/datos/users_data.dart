class UsersData {
  static final List<Map<String, dynamic>> users = [
    {
      "email": "prueba",
      "password": "123456",
      "role": "user",
      "vehicleIds": [
        "0199cbd6-22d9-7355-8231-fdf33c95a866", // moto AWS-231
      ],
    },
    {
      "email": "miguel",
      "password": "abc123",
      "role": "user",
      "vehicleIds": [
        "0199cbd9-aca2-71f1-8e3e-d191fc6acf38", // ejemplo otro vehículo
      ],
    },
    {
      "email": "admin",
      "password": "123",
      "role": "admin",
      "vehicleIds": [], // admin no tiene vehículos
    },
  ];

  static Map<String, dynamic>? getUser(String email, String password) {
    try {
      return users.firstWhere(
        (user) => user["email"] == email && user["password"] == password,
      );
    } catch (e) {
      return null;
    }
  }
}
