import 'package:flutter/material.dart';
import 'package:rebuy_app/custom_bottom_navbar.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  bool _isChatOpen = false;
  bool isDarkMode = false;

  void _toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  void _showMenuDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDarkMode ? Colors.grey[900] : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                Icons.logout,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
              title: Text(
                "Logout",
                style: TextStyle(
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
                // TODO: logout function
              },
            ),
            ListTile(
              leading: Icon(
                Icons.dark_mode,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
              title: Text(
                "Dark Theme",
                style: TextStyle(
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
                if (!isDarkMode) _toggleTheme();
              },
            ),
            ListTile(
              leading: Icon(
                Icons.light_mode,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
              title: Text(
                "Light Theme",
                style: TextStyle(
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
                if (isDarkMode) _toggleTheme();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = isDarkMode ? Colors.black : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: _isChatOpen
            ? IconButton(
                icon: Icon(Icons.arrow_back, color: textColor),
                onPressed: () {
                  setState(() {
                    _isChatOpen = false;
                  });
                },
              )
            : IconButton(
                icon: Icon(
                  Icons.menu,
                  color: textColor,
                ), // ✅ 3 lines (hamburger menu)
                onPressed: () => _showMenuDialog(context),
              ),
        title: Text(
          _isChatOpen ? "Chat" : "Messages",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        centerTitle: true,
      ),

      body: _isChatOpen
          ? _buildChatView(bgColor, textColor)
          : _buildMessagesList(bgColor, textColor),

      // ✅ Custom Navbar
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: 3, // 👈 Message screen index
        isDarkMode: isDarkMode,
      ),

      floatingActionButton: !_isChatOpen
          ? FloatingActionButton(
              backgroundColor: const Color(0xFFFF5A5F),
              child: const Icon(Icons.message, color: Colors.white),
              onPressed: () {},
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  // ✅ Messages List UI (Modern look)
  Widget _buildMessagesList(Color bgColor, Color textColor) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        _messageTile(
          "John Doe",
          "Hey, how are you?",
          "assets/user1.jpg",
          textColor,
        ),
        _messageTile(
          "Alice",
          "Are you available tomorrow?",
          "assets/user2.jpg",
          textColor,
        ),
        _messageTile(
          "Michael",
          "Let’s catch up soon!",
          "assets/user3.jpg",
          textColor,
        ),
      ],
    );
  }

  Widget _messageTile(
    String name,
    String subtitle,
    String image,
    Color textColor,
  ) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        leading: CircleAvatar(backgroundImage: AssetImage(image), radius: 28),
        title: Text(
          name,
          style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: textColor.withOpacity(0.7)),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
          color: Colors.grey,
        ),
        onTap: () {
          setState(() {
            _isChatOpen = true;
          });
        },
      ),
    );
  }

  // ✅ Chat View UI
  Widget _buildChatView(Color bgColor, Color textColor) {
    return Container(
      decoration: BoxDecoration(
        gradient: isDarkMode
            ? LinearGradient(
                colors: [Colors.black, Colors.grey[900]!],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : LinearGradient(
                colors: [Colors.white, Colors.grey[100]!],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _chatBubble("Hello!", false),
                _chatBubble("Hi, how are you?", true),
                _chatBubble("I’m good, what about you?", false),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.grey[850] : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    style: TextStyle(color: textColor),
                    decoration: InputDecoration(
                      hintText: "Type a message...",
                      hintStyle: TextStyle(color: textColor.withOpacity(0.6)),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFFFF5A5F)),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Chat bubble widget (modern look)
  Widget _chatBubble(String text, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(14),
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          gradient: isMe
              ? const LinearGradient(
                  colors: [Color(0xFFFF5A5F), Color(0xFFC1839F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : LinearGradient(colors: [Colors.grey, Colors.grey]),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isMe ? Colors.white : Colors.black,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
