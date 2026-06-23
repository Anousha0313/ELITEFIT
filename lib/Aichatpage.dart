import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AIChatPage extends StatefulWidget {
  const AIChatPage({super.key});

  @override
  State<AIChatPage> createState() => _AIChatPageState();
}

class _AIChatPageState extends State<AIChatPage> {
  // ── Ollama Config ─────────────────────────────────────────────────
  static const String _ollamaIp   = '10.152.109.149';
  static const int    _ollamaPort = 11434;
  static const String _model      = 'llama3.2';
  String get _baseUrl => 'http://$_ollamaIp:$_ollamaPort';

  // ── Palette ───────────────────────────────────────────────────────
  static const Color bgPage        = Color(0xFFF7F5FF);
  static const Color bgMid         = Color(0xFFEFEBFF);
  static const Color surfaceCard   = Color(0xFFFFFFFF);
  static const Color borderColor   = Color(0xFFDDD6FE);
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color deepViolet    = Color(0xFF5B21B6);
  static const Color textDark      = Color(0xFF1E1B2E);
  static const Color textMuted     = Color(0xFF7C6FAF);
  static const Color scoreGreen    = Color(0xFF059669);
  static const Color scoreRed      = Color(0xFFDC2626);

  // ── State ─────────────────────────────────────────────────────────
  final TextEditingController _controller       = TextEditingController();
  final ScrollController      _scrollController = ScrollController();

  final List<Map<String, String>> _messages = [];
  bool _isTyping     = false;
  bool _serverOnline = false;
  bool _checking     = true;

  // ── Notifications for this page ───────────────────────────────────
  final List<Map<String, String>> _notifications = [
    {'icon': '💡', 'text': 'Tip: Stay hydrated during workouts!'},
    {'icon': '🏆', 'text': 'You\'re on a 3-day streak — keep going!'},
    {'icon': '🤖', 'text': 'Ask me anything about fitness or nutrition.'},
    {'icon': '🥗', 'text': 'Meal planning tip: eat protein within 30 mins after workout.'},
  ];
  bool _showNotifications = false;
  int  _unreadCount       = 4;

  // ── System prompt ─────────────────────────────────────────────────
  static const String _systemPrompt = '''
You are an expert AI fitness coach and health advisor built into a smart fitness app.
Your role is to:
- Give personalized workout advice and exercise tips
- Explain proper form and technique for exercises
- Suggest workout plans based on user goals
- Answer nutrition and diet questions
- Motivate and encourage users
- Provide injury prevention advice
- Track and celebrate user progress

Keep responses concise, friendly, and actionable. Use bullet points for lists.
Always prioritize safety and recommend consulting a doctor for medical concerns.
''';

  @override
  void initState() {
    super.initState();
    _checkServer();
    _messages.add({
      'role': 'assistant',
      'content':
      'Hi! 👋 I\'m your AI Fitness Coach powered by Llama 3.2.\n\n'
          'I can help you with:\n'
          '• 🏋️ Workout plans\n'
          '• 💪 Exercise form tips\n'
          '• 🥗 Nutrition advice\n'
          '• 🎯 Fitness goals\n\n'
          'What would you like to know?',
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // ── Server ────────────────────────────────────────────────────────

  Future<void> _checkServer() async {
    setState(() => _checking = true);
    try {
      final res = await http
          .get(Uri.parse('$_baseUrl'))
          .timeout(const Duration(seconds: 5));
      setState(() {
        _serverOnline = res.statusCode == 200;
        _checking     = false;
      });
    } catch (_) {
      setState(() {
        _serverOnline = false;
        _checking     = false;
      });
    }
  }

  // ── Send message ──────────────────────────────────────────────────

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _isTyping) return;

    await _checkServer();
    if (!_serverOnline) {
      _showSnack('AI server offline — run: ollama serve on your PC');
      return;
    }

    _controller.clear();
    setState(() {
      _messages.add({'role': 'user', 'content': text});
      _isTyping = true;
    });
    _scrollToBottom();

    try {
      final List<Map<String, String>> apiMessages = [
        {'role': 'system', 'content': _systemPrompt},
        ..._messages
            .where((m) => m['role'] != 'system')
            .map((m) => {'role': m['role']!, 'content': m['content']!}),
      ];

      final response = await http
          .post(
        Uri.parse('$_baseUrl/api/chat'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'model':    _model,
          'messages': apiMessages,
          'stream':   false,
        }),
      )
          .timeout(const Duration(seconds: 60));

      if (response.statusCode == 200) {
        final data    = jsonDecode(response.body);
        final aiReply = data['message']?['content'] ?? 'Sorry, I could not respond.';
        setState(() {
          _messages.add({'role': 'assistant', 'content': aiReply});
          _isTyping = false;
        });
      } else {
        _handleError('Server error: ${response.statusCode}');
      }
    } catch (e) {
      _handleError('Could not reach AI server. Make sure ollama serve is running.');
    }

    _scrollToBottom();
  }

  void _handleError(String msg) {
    setState(() {
      _messages.add({'role': 'assistant', 'content': '⚠️ $msg'});
      _isTyping = false;
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _showSnack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: scoreRed,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
  }

  void _clearChat() {
    setState(() {
      _messages.clear();
      _messages.add({
        'role': 'assistant',
        'content': 'Chat cleared! How can I help you with your fitness journey? 💪',
      });
    });
  }

  void _toggleNotifications() {
    setState(() {
      _showNotifications = !_showNotifications;
      if (_showNotifications) _unreadCount = 0;
    });
  }

  // ── Build ─────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgPage,
      appBar: AppBar(
        backgroundColor: bgPage,
        elevation: 0,
        // ✅ No back button — embedded as tab in ModeSelectionPage
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [primaryPurple, deepViolet]),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.smart_toy_rounded,
                  color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('AI Fitness Coach',
                    style: TextStyle(
                      color: textDark,
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    )),
                Text(
                  _checking
                      ? 'Connecting...'
                      : _serverOnline
                      ? 'Llama 3.2 • Online'
                      : 'Offline',
                  style: TextStyle(
                    color: _checking
                        ? textMuted
                        : _serverOnline
                        ? scoreGreen
                        : scoreRed,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          // ── Notification bell ──────────────────────────────────
          GestureDetector(
            onTap: _toggleNotifications,
            child: Container(
              margin: const EdgeInsets.only(right: 4),
              padding: const EdgeInsets.all(8),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(
                    _showNotifications
                        ? Icons.notifications_rounded
                        : Icons.notifications_none_rounded,
                    color: _showNotifications ? primaryPurple : textMuted,
                    size: 24,
                  ),
                  if (_unreadCount > 0)
                    Positioned(
                      top: -2, right: -2,
                      child: Container(
                        width: 14, height: 14,
                        decoration: const BoxDecoration(
                          color: scoreRed,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '$_unreadCount',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // ── Refresh ────────────────────────────────────────────
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: textMuted),
            onPressed: _checkServer,
            tooltip: 'Check server',
          ),

          // ── Clear chat ─────────────────────────────────────────
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded, color: textMuted),
            onPressed: _clearChat,
            tooltip: 'Clear chat',
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Server status bar ──────────────────────────────────
          if (!_serverOnline && !_checking)
            Container(
              width: double.infinity,
              color: scoreRed.withOpacity(0.08),
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Icon(Icons.warning_rounded, color: scoreRed, size: 14),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'AI offline — run: ollama serve on your PC',
                      style: TextStyle(
                        color: scoreRed,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _checkServer,
                    child: const Text('Retry',
                        style: TextStyle(
                          color: primaryPurple,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        )),
                  ),
                ],
              ),
            ),

          // ── Notification panel ─────────────────────────────────
          if (_showNotifications)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              decoration: BoxDecoration(
                color: surfaceCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: borderColor, width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: primaryPurple.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: primaryPurple.withOpacity(0.10),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.notifications_rounded,
                              color: primaryPurple, size: 14),
                        ),
                        const SizedBox(width: 8),
                        const Text('Notifications',
                            style: TextStyle(
                              color: textDark,
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            )),
                        const Spacer(),
                        GestureDetector(
                          onTap: _toggleNotifications,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: bgMid,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Icon(Icons.close_rounded,
                                color: textMuted, size: 14),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Divider(color: borderColor, height: 1),
                  // Notification items
                  ..._notifications.map((n) => Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(n['icon']!,
                                style: const TextStyle(fontSize: 16)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(n['text']!,
                                  style: const TextStyle(
                                    color: textDark,
                                    fontSize: 12,
                                    height: 1.4,
                                  )),
                            ),
                          ],
                        ),
                      ),
                      if (n != _notifications.last)
                        Divider(
                            color: borderColor,
                            height: 1,
                            indent: 14,
                            endIndent: 14),
                    ],
                  )),
                  const SizedBox(height: 4),
                ],
              ),
            ),

          // ── Messages ───────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isTyping && index == _messages.length) {
                  return _buildTypingIndicator();
                }
                final msg  = _messages[index];
                final isMe = msg['role'] == 'user';
                return _buildMessageBubble(msg['content'] ?? '', isMe);
              },
            ),
          ),

          // ── Input bar ──────────────────────────────────────────
          SafeArea(
            top: false,
            child: Container(
              decoration: BoxDecoration(
                color: surfaceCard,
                border: Border(
                    top: BorderSide(color: borderColor, width: 1.2)),
              ),
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      style:
                      const TextStyle(color: textDark, fontSize: 14),
                      maxLines: 3,
                      minLines: 1,
                      decoration: InputDecoration(
                        hintText: 'Ask your fitness coach...',
                        hintStyle: const TextStyle(
                            color: textMuted, fontSize: 13),
                        filled: true,
                        fillColor: surfaceCard,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                              color: borderColor, width: 1.5),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                              color: borderColor, width: 1.5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                              color: primaryPurple, width: 1.5),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _isTyping ? null : _sendMessage,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        gradient: _isTyping
                            ? null
                            : const LinearGradient(
                          colors: [primaryPurple, deepViolet],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        color: _isTyping ? borderColor : null,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: _isTyping
                            ? []
                            : [
                          BoxShadow(
                            color: primaryPurple.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        _isTyping
                            ? Icons.hourglass_empty_rounded
                            : Icons.send_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Message bubble ────────────────────────────────────────────────

  Widget _buildMessageBubble(String text, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Row(
        mainAxisAlignment:
        isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe) ...[
            Container(
              width: 30, height: 30,
              margin: const EdgeInsets.only(right: 8, bottom: 4),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [primaryPurple, deepViolet]),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.smart_toy_rounded,
                  color: Colors.white, size: 16),
            ),
          ],
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.70,
            ),
            margin: const EdgeInsets.symmetric(vertical: 4),
            padding: const EdgeInsets.symmetric(
                horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              gradient: isMe
                  ? const LinearGradient(
                colors: [primaryPurple, deepViolet],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
                  : null,
              color: isMe ? null : surfaceCard,
              borderRadius: BorderRadius.only(
                topLeft:     const Radius.circular(16),
                topRight:    const Radius.circular(16),
                bottomLeft:  Radius.circular(isMe ? 16 : 4),
                bottomRight: Radius.circular(isMe ? 4 : 16),
              ),
              border: isMe
                  ? null
                  : Border.all(color: borderColor, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: primaryPurple.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              text,
              style: TextStyle(
                color: isMe ? Colors.white : textDark,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Typing indicator ──────────────────────────────────────────────

  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 30, height: 30,
            margin: const EdgeInsets.only(right: 8, bottom: 4),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [primaryPurple, deepViolet]),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.smart_toy_rounded,
                color: Colors.white, size: 16),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: surfaceCard,
              borderRadius: const BorderRadius.only(
                topLeft:     Radius.circular(16),
                topRight:    Radius.circular(16),
                bottomLeft:  Radius.circular(4),
                bottomRight: Radius.circular(16),
              ),
              border: Border.all(color: borderColor, width: 1.5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dot(0),
                const SizedBox(width: 4),
                _dot(150),
                const SizedBox(width: 4),
                _dot(300),
                const SizedBox(width: 8),
                const Text('AI is thinking...',
                    style: TextStyle(color: textMuted, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dot(int delayMs) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 600 + delayMs),
      builder: (context, value, child) {
        return Container(
          width: 7, height: 7,
          decoration: BoxDecoration(
            color: primaryPurple.withOpacity(0.3 + (value * 0.7)),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}