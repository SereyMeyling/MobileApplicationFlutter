class UserResModel {
  int? page;
  int? perPage;
  int? total;
  int? totalPages;
  List<Data>? data;
  Support? support;

  UserResModel({
    this.page,
    this.perPage,
    this.total,
    this.totalPages,
    this.data,
    this.support,
  });

  UserResModel.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    perPage = json['per_page'];
    total = json['total'];
    totalPages = json['total_pages'];

    if (json['data'] != null) {
      data = <Data>[];

      json['data'].forEach((e) {
        data!.add(Data.fromJson(e));
      });
    }

    if (json['support'] != null) {
      support = Support.fromJson(json['support']);
    }
  }
}

class Data {
  int? id;
  String? email;
  String? firstname;
  String? lastname;
  String? avatar;

  Data(this.id, this.email, this.firstname, this.lastname, this.avatar);

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    firstname = json['first_name'];
    lastname = json['last_name'];
    avatar = json['avatar'];
  }
}

class Support {
  String? url;
  String? text;

  Support({this.url, this.text});

  Support.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    text = json['text'];
  }
}
