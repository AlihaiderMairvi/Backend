import 'package:backendproject2/Models/user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserServices {

  //signup

  // what is the purpose of this below code:
  // It saves the user data (like name, email, phone),
  // to Firebase Firestore in a collection called "userCollection".

  Future createUser(UserModel model) async {
    return await FirebaseFirestore.instance // purpose of FirebaseFirestore.instance : It connects to your Firestore database.

        .collection('userCollection')//It chooses a collection in Firestore named "userCollection" — like a folder where user documents will be stored.

        .doc(model.docId)//It creates a document using the user’s ID (model.docId) as the document name.
                         //So each user will have their own document with a unique ID.

        .set(model.toJson(model.docId.toString()));//It saves the user's data to that document.
                                                   //model.toJson(...) turns the user model into a map (a JSON-like format that Firebase accepts).
  }
}
