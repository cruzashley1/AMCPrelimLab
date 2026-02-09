import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../widgets/chat_bubble.dart';
import '../services/gemini_services.dart';
import '../screens/personas.dart';
import 'package:lottie/lottie.dart';


class ChatMessagePage extends StatefulWidget {
  final String aiName; // e.g., Doctor, Chef, Artist

  const ChatMessagePage({super.key, required this.aiName});

  @override
  State<ChatMessagePage> createState() => _ChatMessagePageState();
}

class _ChatMessagePageState extends State<ChatMessagePage> {
  final TextEditingController _controller = TextEditingController();
  static final Map<String, List<ChatMessage>> chatHistory = {};
  List<ChatMessage> messages = [];

  @override
  void initState() {
    super.initState();

    // Load existing messages for this AI
    messages = chatHistory[widget.aiName] ?? [];
  }


  bool _isAiThinking = false;

  String _getPersonaImage(String aiName) {
    switch (aiName) {
      case "Doctor":
        return 'assets/images/personas/doctor.jpg';
      case "Chef":
        return 'assets/images/personas/chef.jpg';
      case "Artist":
        return 'assets/images/personas/artist.png';
      case "Teach":
        return 'assets/images/personas/teacher.png';
      case "Web Developer":
        return 'assets/images/personas/programmer.png';
      case "Lawyer":
        return 'assets/images/personas/lawyer.png';
      default:
        return 'assets/images/personas/teacher.png';
    }
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌸 Gradient Background
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFFC1CC),
                  Colors.white,
                ],
              ),
            ),
          ),

          // 🌸 Top Pattern Overlay
          Opacity(
            opacity: 0.3,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/white_hk_bg.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // 🌸 Main Content
          Column(
            children: [
              // 🔹 Top Bar (Messenger-style)
              Container(
                padding: const EdgeInsets.only(
                    top: 50, left: 5, right: 10, bottom: 10),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black87),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),

                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          _getPersonaImage(widget.aiName),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),


                    const SizedBox(width: 3),

                    Text(
                      widget.aiName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    const Spacer(),

                    IconButton(
                      icon: const Icon(Icons.more_vert, color: Colors.black87),
                      onPressed: () {
                        // temporary click test
                        showModalBottomSheet(
                          context: context,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                          ),
                          builder: (context) {
                            return SizedBox(
                              height: 150,
                              child: Column(
                                children: const [
                                  ListTile(
                                    leading: Icon(Icons.info),
                                    title: Text("AI Info"),
                                  ),
                                  ListTile(
                                    leading: Icon(Icons.settings),
                                    title: Text("Settings"),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),


                  ],
                ),
              ),


              // 🔹 Bottom shadow separator (Messenger-style)
              Container(
                height: 1,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 2,
                      offset: const Offset(0, 2), // shadow goes DOWN only
                    ),
                  ],
                ),
              ),



              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  "Hello, what can I do for you today?",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),


              // 🔹 Chat messages area (empty for now)
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  children: [
                    // Existing messages
                    ...messages.map((message) => ChatBubble(message: message)),

                    // 🌸 AI Thinking Indicator
                    if (_isAiThinking)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 5,
                              ),
                            ],
                          ),
                          child: SizedBox(
                            height: 40,
                            width: 60,
                            child: Lottie.asset(
                              'assets/animations/ai_typing.json',
                              repeat: true,
                              animate: true,
                            ),
                          ),
                        ),
                      ),

                  ],
                ),
              ),




              // 🔹 Bottom input area
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    // Text input
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: _controller,
                          style: const TextStyle(color: Colors.black87),
                          decoration: const InputDecoration(
                            hintText: "Type a message...",
                            hintStyle: TextStyle(color: Colors.grey),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 3), // small gap between text & button

                    // Send button
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Color(0xFFFFC1CC),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFFFA6B5).withOpacity(0.6), // darker pink shadow
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),

                      child: IconButton(
                        icon: const Icon(
                          Icons.send,
                          color: Colors.white,
                        ),
                        onPressed: () async {
                          if (_controller.text.trim().isEmpty) return;

                          final userText = _controller.text;

                          setState(() {
                            messages.add(ChatMessage(
                              role: "user",
                              content: userText,
                            ));
                            _controller.clear();
                            _isAiThinking = true; // 👈 SHOW thinking
                          });
                          chatHistory[widget.aiName] = messages;



                          // Choose persona
                          String systemPrompt;
                          switch (widget.aiName) {
                            case "Doctor":
                              systemPrompt = Personas.doctor;
                              break;
                            case "Chef":
                              systemPrompt = Personas.chef;
                              break;
                            case "Artist":
                              systemPrompt = Personas.artist;
                              break;
                            case "Teacher":
                              systemPrompt = Personas.teacher;
                              break;
                            case "Programmer":
                              systemPrompt = Personas.programmer;
                              break;
                            case "Lawyer":
                              systemPrompt = Personas.lawyer;
                              break;
                            default:
                              systemPrompt = Personas.teacher;
                          }

                          try {
                            final aiReply = await GeminiService.sendMessage(
                              message: userText,
                              systemPrompt: systemPrompt,
                            );

                            setState(() {
                              _isAiThinking = false; // 👈 HIDE thinking
                              messages.add(ChatMessage(
                                role: "assistant",
                                content: aiReply,
                              ));
                            });

                            chatHistory[widget.aiName] = messages;


                          } catch (e) {
                            setState(() {
                              _isAiThinking = false;
                              messages.add(ChatMessage(
                                role: "assistant",
                                content: "Error: $e",
                              ));
                            });

                            chatHistory[widget.aiName] = messages;

                          }
                        },


                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}