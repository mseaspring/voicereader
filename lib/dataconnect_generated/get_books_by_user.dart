part of 'generated.dart';

class GetBooksByUserVariablesBuilder {
  String userId;

  final FirebaseDataConnect _dataConnect;
  GetBooksByUserVariablesBuilder(this._dataConnect, {required  this.userId,});
  Deserializer<GetBooksByUserData> dataDeserializer = (dynamic json)  => GetBooksByUserData.fromJson(jsonDecode(json));
  Serializer<GetBooksByUserVariables> varsSerializer = (GetBooksByUserVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetBooksByUserData, GetBooksByUserVariables>> execute() {
    return ref().execute();
  }

  QueryRef<GetBooksByUserData, GetBooksByUserVariables> ref() {
    GetBooksByUserVariables vars= GetBooksByUserVariables(userId: userId,);
    return _dataConnect.query("GetBooksByUser", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetBooksByUserBooks {
  final String id;
  final String title;
  final String? author;
  GetBooksByUserBooks.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  title = nativeFromJson<String>(json['title']),
  author = json['author'] == null ? null : nativeFromJson<String>(json['author']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetBooksByUserBooks otherTyped = other as GetBooksByUserBooks;
    return id == otherTyped.id && 
    title == otherTyped.title && 
    author == otherTyped.author;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, title.hashCode, author.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['title'] = nativeToJson<String>(title);
    if (author != null) {
      json['author'] = nativeToJson<String?>(author);
    }
    return json;
  }

  GetBooksByUserBooks({
    required this.id,
    required this.title,
    this.author,
  });
}

@immutable
class GetBooksByUserData {
  final List<GetBooksByUserBooks> books;
  GetBooksByUserData.fromJson(dynamic json):
  
  books = (json['books'] as List<dynamic>)
        .map((e) => GetBooksByUserBooks.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetBooksByUserData otherTyped = other as GetBooksByUserData;
    return books == otherTyped.books;
    
  }
  @override
  int get hashCode => books.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['books'] = books.map((e) => e.toJson()).toList();
    return json;
  }

  GetBooksByUserData({
    required this.books,
  });
}

@immutable
class GetBooksByUserVariables {
  final String userId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetBooksByUserVariables.fromJson(Map<String, dynamic> json):
  
  userId = nativeFromJson<String>(json['userId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetBooksByUserVariables otherTyped = other as GetBooksByUserVariables;
    return userId == otherTyped.userId;
    
  }
  @override
  int get hashCode => userId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['userId'] = nativeToJson<String>(userId);
    return json;
  }

  GetBooksByUserVariables({
    required this.userId,
  });
}

