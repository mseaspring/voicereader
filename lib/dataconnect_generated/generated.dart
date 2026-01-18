library dataconnect_generated;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_user.dart';

part 'get_books_by_user.dart';

part 'update_listening_progress.dart';

part 'list_books.dart';







class ExampleConnector {
  
  
  CreateUserVariablesBuilder createUser () {
    return CreateUserVariablesBuilder(dataConnect, );
  }
  
  
  GetBooksByUserVariablesBuilder getBooksByUser ({required String userId, }) {
    return GetBooksByUserVariablesBuilder(dataConnect, userId: userId,);
  }
  
  
  UpdateListeningProgressVariablesBuilder updateListeningProgress ({required String id, required String currentPosition, }) {
    return UpdateListeningProgressVariablesBuilder(dataConnect, id: id,currentPosition: currentPosition,);
  }
  
  
  ListBooksVariablesBuilder listBooks () {
    return ListBooksVariablesBuilder(dataConnect, );
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-east4',
    'example',
    'myapp',
  );

  ExampleConnector({required this.dataConnect});
  static ExampleConnector get instance {
    return ExampleConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
