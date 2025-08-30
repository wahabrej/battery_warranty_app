class NotificationModel {
  bool? success;
  List<Notifications>? notifications;

  NotificationModel({this.success, this.notifications});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['notifications'] != null) {
      notifications = <Notifications>[];
      json['notifications'].forEach((v) {
        notifications!.add(new Notifications.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.notifications != null) {
      data['notifications'] =
          this.notifications!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Notifications {
  num? id;
  String? title;
  String? message;
  String? image;
  String? burryy;
  String? eventType;
  Data? data;
  num? userId;
  bool? isRead;
  bool? battery;
  bool? warranty;
  String? createdAt;
  User? user;
  WarrantyLeft? warrantyLeft;

  Notifications(
      {this.id,
      this.title,
      this.message,
      this.image,
      this.burryy,
      this.eventType,
      this.data,
      this.userId,
      this.isRead,
      this.battery,
      this.warranty,
      this.createdAt,
      this.user,
      this.warrantyLeft});

  Notifications.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    message = json['message'];
    image = json['image'];
    burryy = json['burryy'];
    eventType = json['eventType'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    userId = json['userId'];
    isRead = json['isRead'];
    battery = json['battery'];
    warranty = json['warranty'];
    createdAt = json['createdAt'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    warrantyLeft = json['warranty_left'] != null
        ? new WarrantyLeft.fromJson(json['warranty_left'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['message'] = this.message;
    data['image'] = this.image;
    data['burryy'] = this.burryy;
    data['eventType'] = this.eventType;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['userId'] = this.userId;
    data['isRead'] = this.isRead;
    data['battery'] = this.battery;
    data['warranty'] = this.warranty;
    data['createdAt'] = this.createdAt;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.warrantyLeft != null) {
      data['warranty_left'] = this.warrantyLeft!.toJson();
    }
    return data;
  }
}

class Data {
  String? burryy;
  String? status;
  String? userId;
  String? userName;
  String? batteryId;
  String? batteryName;
  String? serialNumber;
  String? congratulation;
  String? batteryImage;
  String? sorry;

  Data(
      {this.burryy,
      this.status,
      this.userId,
      this.userName,
      this.batteryId,
      this.batteryName,
      this.serialNumber,
      this.congratulation,
      this.batteryImage,
      this.sorry});

  Data.fromJson(Map<String, dynamic> json) {
    burryy = json['burryy'];
    status = json['status'];
    userId = json['userId'];
    userName = json['userName'];
    batteryId = json['batteryId'];
    batteryName = json['batteryName'];
    serialNumber = json['serialNumber'];
    congratulation = json['congratulation'];
    batteryImage = json['batteryImage'];
    sorry = json['sorry'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['burryy'] = this.burryy;
    data['status'] = this.status;
    data['userId'] = this.userId;
    data['userName'] = this.userName;
    data['batteryId'] = this.batteryId;
    data['batteryName'] = this.batteryName;
    data['serialNumber'] = this.serialNumber;
    data['congratulation'] = this.congratulation;
    data['batteryImage'] = this.batteryImage;
    data['sorry'] = this.sorry;
    return data;
  }
}

class User {
  num? id;
  String? name;
  String? email;

  User({this.id, this.name, this.email});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    return data;
  }
}

class WarrantyLeft {
  num? month;
  num? day;
  num? percentage;

  WarrantyLeft({this.month, this.day, this.percentage});

  WarrantyLeft.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    day = json['day'];
    percentage = json['percentage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['month'] = this.month;
    data['day'] = this.day;
    data['percentage'] = this.percentage;
    return data;
  }
}
