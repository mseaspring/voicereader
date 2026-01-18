part of 'generated.dart';

class ListBooksVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListBooksVariablesBuilder(this._dataConnect, );
  Deserializer<ListBooksData> dataDeserializer = (dynamic json)  => ListBooksData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListBooksData, void>> execute() {
    return ref().execute();
  }

  QueryRef<ListBooksData, void> ref() {
    
    return _dataConnect.query("ListBooks", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListBooksBooks {
  final String id;
  final String title;
  final String? author;
  final String? coverImageUrl;
  ListBooksBooks.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  title = nativeFromJson<String>(json['title']),
  author = json['author'] == null ? null : nativeFromJson<String>(json['author']),
  coverImageUrl = json['coverImageUrl'] == null ? null : nativeFromJson<String>(json['coverImageUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListBooksBooks otherTyped = other as ListBooksBooks;
    return id == otherTyped.id && 
    title == otherTyped.title && 
    author == otherTyped.author && 
    coverImageUrl == otherTyped.coverImageUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, title.hashCode, author.hashCode, coverImageUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['title'] = nativeToJson<String>(title);
    if (author != null) {
      json['author'] = nativeToJson<String?>(author);
    }
    if (coverImageUrl != null) {
      json['coverImageUrl'] = nativeToJson<String?>(coverImageUrl);
    }
    return json;
  }

  ListBooksBooks({
    required this.id,
    required this.title,
    this.author,
    this.coverImageUrl,
  });
}

@immutable
class ListBooksData {
  final List<ListBooksBooks> books;
  ListBooksData.fromJson(dynamic json):
  
  books = (json['books'] as List<dynamic>)
        .map((e) => ListBooksBooks.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListBooksData otherTyped = other as ListBooksData;
    return books == otherTyped.books;
    
  }
  @override
  int get hashCode => books.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['books'] = books.map((e) => e.toJson()).toList();
    return json;
  }

  ListBooksData({
    required this.books,
  });
}

