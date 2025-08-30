class RegisteredBatteryModel {
  bool? success;
  List<Batteries>? batteries;

  RegisteredBatteryModel({this.success, this.batteries});

  RegisteredBatteryModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['batteries'] != null) {
      batteries = <Batteries>[];
      json['batteries'].forEach((v) {
        batteries!.add(Batteries.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = this.success;
    if (this.batteries != null) {
      data['batteries'] = this.batteries!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  @override
  String toString() {
    return 'RegisteredBatteryModel(success: $success, batteries: $batteries)';
  }
}

class Batteries {
  int? id;
  String? name;
  String? serialNumber;
  String? image;
  String? purchaseDate;
  int? userId;
  String? status;
  User? user;
  WarrantyLeft? warrantyLeft;

  Batteries({
    this.id,
    this.name,
    this.serialNumber,
    this.image,
    this.purchaseDate,
    this.userId,
    this.status,
    this.user,
    this.warrantyLeft,
  });

  Batteries.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    serialNumber = json['serialNumber'];
    image = json['image'];
    purchaseDate = json['purchaseDate'];
    userId = json['userId'];
    status = json['status'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    warrantyLeft = json['warranty_left'] != null
        ? WarrantyLeft.fromJson(json['warranty_left'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['serialNumber'] = this.serialNumber;
    data['image'] = this.image;
    data['purchaseDate'] = this.purchaseDate;
    data['userId'] = this.userId;
    data['status'] = this.status;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.warrantyLeft != null) {
      data['warranty_left'] = this.warrantyLeft!.toJson();
    }
    return data;
  }

  @override
  String toString() {
    return 'Batteries(id: $id, name: $name, serialNumber: $serialNumber, image: $image, purchaseDate: $purchaseDate, userId: $userId, status: $status, user: $user, warrantyLeft: $warrantyLeft)';
  }
}

class User {
  int? id;
  String? name;
  String? email;
  String? image;

  User({this.id, this.name, this.email, this.image});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['image'] = this.image;
    return data;
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, image: $image)';
  }
}

class WarrantyLeft {
  int? month;
  int? day;
  int? percentage;

  WarrantyLeft({this.month, this.day, this.percentage});

  WarrantyLeft.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    day = json['day'];
    percentage = json['percentage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['month'] = this.month;
    data['day'] = this.day;
    data['percentage'] = this.percentage;
    return data;
  }

  @override
  String toString() {
    return 'WarrantyLeft(month: $month, day: $day, percentage: $percentage)';
  }
}
