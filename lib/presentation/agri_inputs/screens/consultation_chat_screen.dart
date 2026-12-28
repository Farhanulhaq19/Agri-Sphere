import 'package:flutter/material.dart';

class ConsultationChatScreen extends StatefulWidget {
  final String farmerName;
  final String queryTitle;

  const ConsultationChatScreen({
    super.key,
    this.farmerName = 'Ali Khan',
    this.queryTitle = 'Crop disease',
  });

  @override
  State<ConsultationChatScreen> createState() => _ConsultationChatScreenState();
}

class _Msg {
  final String? text;
  final bool mine;
  final bool isImage;
  final String time;
  _Msg({this.text, required this.mine, this.isImage = false, required this.time});
}

class _ConsultationChatScreenState extends State<ConsultationChatScreen> {
  static const Color green = Color(0xFF1E8E3E);
  static const Color dark = Color(0xFF0F5F2A);

  final TextEditingController input = TextEditingController();
  final ScrollController scroll = ScrollController();
  bool open = true;

  late final List<_Msg> messages = [
    _Msg(
        text: 'Assalam o Alaikum Doctor, my wheat leaves have yellow patches.',
        mine: false,
        time: '10:02'),
    _Msg(
        text:
            'Walaikum assalam ${widget.farmerName.split(' ').first}. Please send a close-up photo of the underside of the leaf.',
        mine: true,
        time: '10:04'),
    _Msg(isImage: true, mine: false, time: '10:06'),
    _Msg(
        text:
            'This looks like leaf rust. Spray propiconazole within 2 days and avoid overhead irrigation.',
        mine: true,
        time: '10:09'),
  ];

  final List<String> quick = ['Dose per acre?', 'Send photo', 'Thank you'];

  @override
  void dispose() {
    input.dispose();
    scroll.dispose();
    super.dispose();
  }

  String _now() {
    final t = TimeOfDay.now();
    return '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
  }

  void _scrollDown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scroll.hasClients) {
        scroll.animateTo(scroll.position.maxScrollExtent + 80,
            duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      }
    });
  }

  void _send([String? quickText]) {
    final text = (quickText ?? input.text).trim();
    if (text.isEmpty) return;
    setState(() {
      messages.add(_Msg(text: text, mine: true, time: _now()));
      input.clear();
    });
    _scrollDown();
  }

  void _sendPhoto() {
    setState(() => messages.add(_Msg(isImage: true, mine: true, time: _now())));
    _scrollDown();
  }

  void _attach() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ListTile(
            leading: const Icon(Icons.photo_camera, color: green),
            title: const Text('Camera'),
            onTap: () {
              Navigator.pop(context);
              _sendPhoto();
            },
          ),
          ListTile(
            leading: const Icon(Icons.photo_library, color: green),
            title: const Text('Gallery'),
            onTap: () {
              Navigator.pop(context);
              _sendPhoto();
            },
          ),
        ]),
      ),
    );
  }

  void _call() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Call ${widget.farmerName}?'),
        content: const Text('A voice call will be started.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: green, foregroundColor: Colors.white),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text('Calling ${widget.farmerName}...'),
                  backgroundColor: dark));
            },
            child: const Text('Call'),
          ),
        ],
      ),
    );
  }

  void _toggleStatus() {
    setState(() => open = !open);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(open ? 'Query reopened' : 'Query closed'),
      backgroundColor: dark,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: dark,
      body: Column(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF2FA24F), dark],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 8, 14, 14),
                child: Column(children: [
                  Row(children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(20)),
                        child: const Icon(Icons.arrow_back,
                            color: Colors.white, size: 20),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, color: green),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.farmerName,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16)),
                          Row(children: const [
                            Icon(Icons.circle,
                                size: 8, color: Color(0xFF7CFC9F)),
                            SizedBox(width: 4),
                            Text('Online · Rahim Yar',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 11)),
                          ]),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: _call,
                      child: Container(
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(20)),
                        child: const Icon(Icons.call,
                            color: Colors.white, size: 20),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: _toggleStatus,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(14)),
                      child: Row(children: [
                        const Icon(Icons.eco, color: Colors.white, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text('Query #218 · ${widget.queryTitle}',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13)),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10)),
                          child: Text(open ? 'Open' : 'Closed',
                              style: TextStyle(
                                  color: open ? green : Colors.red,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ]),
                    ),
                  ),
                ]),
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xFFF3F7F4),
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(children: [
                Expanded(
                  child: ListView.builder(
                    controller: scroll,
                    padding: const EdgeInsets.all(16),
                    itemCount: messages.length,
                    itemBuilder: (_, i) => _bubble(messages[i]),
                  ),
                ),
                SizedBox(
                  height: 38,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: quick
                        .map((q) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ActionChip(
                                label: Text(q,
                                    style: const TextStyle(fontSize: 12)),
                                backgroundColor: Colors.white,
                                side: BorderSide(color: Colors.grey.shade300),
                                onPressed: () =>
                                    q == 'Send photo' ? _sendPhoto() : _send(q),
                              ),
                            ))
                        .toList(),
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                    child: Row(children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(26),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(children: [
                            Expanded(
                              child: TextField(
                                controller: input,
                                onSubmitted: (_) => _send(),
                                decoration: const InputDecoration(
                                  hintText: 'Type your advice...',
                                  hintStyle: TextStyle(fontSize: 13),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: _attach,
                              child: const Icon(Icons.photo_camera_outlined,
                                  color: Colors.grey),
                            ),
                          ]),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: _send,
                        child: const CircleAvatar(
                          radius: 24,
                          backgroundColor: green,
                          child: Icon(Icons.send, color: Colors.white, size: 20),
                        ),
                      ),
                    ]),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bubble(_Msg m) {
    return Align(
      alignment: m.mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        constraints:
            BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
        padding: m.isImage ? const EdgeInsets.all(4) : const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: m.mine ? green : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(m.mine ? 16 : 4),
            bottomRight: Radius.circular(m.mine ? 4 : 16),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (m.isImage)
              GestureDetector(
                onTap: () => showDialog(
                  context: context,
                  builder: (_) => Dialog(
                    child: Container(
                      height: 280,
                      color: const Color(0xFFF5D7A1),
                      child: const Center(
                        child: Icon(Icons.eco,
                            size: 90, color: Color(0xFFB5651D)),
                      ),
                    ),
                  ),
                ),
                child: Container(
                  width: 170,
                  height: 120,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5D7A1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.eco,
                      size: 40, color: Color(0xFFB5651D)),
                ),
              )
            else
              Text(m.text ?? '',
                  style: TextStyle(
                      fontSize: 13,
                      color: m.mine ? Colors.white : Colors.black87)),
            const SizedBox(height: 4),
            Padding(
              padding: m.isImage
                  ? const EdgeInsets.only(right: 6, bottom: 2)
                  : EdgeInsets.zero,
              child: Text(m.time,
                  style: TextStyle(
                      fontSize: 9,
                      color: m.mine ? Colors.white70 : Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }
}
