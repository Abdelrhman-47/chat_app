import 'package:chat_app/core/routing/app_routs.dart';
import 'package:chat_bubbles/bubbles/bubble_special_three.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../model/messages_model.dart';

class ChatScreen extends StatefulWidget {
  ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final CollectionReference messageCollection = FirebaseFirestore.instance
      .collection('messages');

  final TextEditingController _message = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  Stream<QuerySnapshot> get messagesStream =>
      messageCollection.orderBy('time').snapshots();

  @override
  void dispose() {
    _message.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void scrollToEnd() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0.0, // لأن ListView.reverse = true
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;
    final String myEmail = currentUser?.email ?? '';

    return StreamBuilder<QuerySnapshot>(
      stream: messagesStream,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final allMessage = snapshot.data!.docs;
          List<Message> messageList = allMessage
              .map(
                (doc) => Message.fromJson(doc.data() as Map<String, dynamic>),
              )
              .where((msg) => msg.message.isNotEmpty)
              .toList();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            scrollToEnd();
          });

          return Scaffold(
            appBar: AppBar(
              actions: [
                IconButton(
                  onPressed: () {
                    FirebaseAuth.instance.signOut();
                    Navigator.pushReplacementNamed(context, AppRouts.logIn);
                  },
                  icon: Icon(Icons.exit_to_app),
                ),
              ],
              backgroundColor: Color(0xFF0A2349),
              centerTitle: true,
              title: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 60,
                    height: 70,
                    child: Image.asset('assets/images/logo.png'),
                  ),
                  Text('chat app', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.fromLTRB(0, 20, 2, 0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      reverse: true,
                      controller: _scrollController,
                      itemCount: messageList.length,
                      itemBuilder: (context, index) {
                        final msg = messageList[messageList.length - 1 - index];

                        bool isMe = msg.email == myEmail;

                        return Align(
                          alignment: isMe
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: BubbleSpecialThree(
                            isSender: isMe,
                            text: msg.message,
                            color: isMe
                                ? Color(0xFF1B97F3)
                                : Colors.grey.shade300,
                            tail: true,
                            textStyle: TextStyle(
                              color: isMe ? Colors.white : Colors.black,
                              fontSize: 18,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.fromLTRB(10, 4, 0, 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _message,
                            style: TextStyle(color: Colors.black),
                            decoration: InputDecoration(
                              hintText: "Send Message ...",
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 14,
                              ),
                              suffixIcon: IconButton(
                                icon: const Icon(
                                  Icons.send,
                                  color: Colors.blueGrey,
                                ),
                                onPressed: () async {
                                  if (_message.text.trim().isEmpty) return;
                                  await messageCollection.add({
                                    'message': _message.text.trim(),
                                    'time': FieldValue.serverTimestamp(),
                                    'email': myEmail,
                                  });
                                  _message.clear();
                                  scrollToEnd();
                                },
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: const BorderSide(
                                  color: Colors.grey,
                                  width: 1,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: const BorderSide(
                                  color: Colors.lightBlue,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (snapshot.hasError) {
          return Center(child: Text('حدث خطأ، حاول مرة أخرى'));
        }

        return Center(child: CircularProgressIndicator());
      },
    );
  }
}
