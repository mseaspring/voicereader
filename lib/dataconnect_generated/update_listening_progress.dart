part of 'generated.dart';

class UpdateListeningProgressVariablesBuilder {
  String id;
  String currentPosition;

  final FirebaseDataConnect _dataConnect;
  UpdateListeningProgressVariablesBuilder(this._dataConnect, {required  this.id,required  this.currentPosition,});
  Deserializer<UpdateListeningProgressData> dataDeserializer = (dynamic json)  => UpdateListeningProgressData.fromJson(jsonDecode(json));
  Serializer<UpdateListeningProgressVariables> varsSerializer = (UpdateListeningProgressVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpdateListeningProgressData, UpdateListeningProgressVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpdateListeningProgressData, UpdateListeningProgressVariables> ref() {
    UpdateListeningProgressVariables vars= UpdateListeningProgressVariables(id: id,currentPosition: currentPosition,);
    return _dataConnect.mutation("UpdateListeningProgress", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpdateListeningProgressListeningProgressUpdate {
  final String id;
  UpdateListeningProgressListeningProgressUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateListeningProgressListeningProgressUpdate otherTyped = other as UpdateListeningProgressListeningProgressUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  UpdateListeningProgressListeningProgressUpdate({
    required this.id,
  });
}

@immutable
class UpdateListeningProgressData {
  final UpdateListeningProgressListeningProgressUpdate? listeningProgress_update;
  UpdateListeningProgressData.fromJson(dynamic json):
  
  listeningProgress_update = json['listeningProgress_update'] == null ? null : UpdateListeningProgressListeningProgressUpdate.fromJson(json['listeningProgress_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateListeningProgressData otherTyped = other as UpdateListeningProgressData;
    return listeningProgress_update == otherTyped.listeningProgress_update;
    
  }
  @override
  int get hashCode => listeningProgress_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (listeningProgress_update != null) {
      json['listeningProgress_update'] = listeningProgress_update!.toJson();
    }
    return json;
  }

  UpdateListeningProgressData({
    this.listeningProgress_update,
  });
}

@immutable
class UpdateListeningProgressVariables {
  final String id;
  final String currentPosition;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpdateListeningProgressVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  currentPosition = nativeFromJson<String>(json['currentPosition']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateListeningProgressVariables otherTyped = other as UpdateListeningProgressVariables;
    return id == otherTyped.id && 
    currentPosition == otherTyped.currentPosition;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, currentPosition.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['currentPosition'] = nativeToJson<String>(currentPosition);
    return json;
  }

  UpdateListeningProgressVariables({
    required this.id,
    required this.currentPosition,
  });
}

