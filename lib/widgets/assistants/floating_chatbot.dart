// lib/widgets/assistants/floating_chatbot.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

import '../../design/tokens.dart';
import '../ui/button.dart';
import '../ui/card.dart';

class ChatMessage {
  ChatMessage({
    required this.id,
    required this.text,
    required this.isBot,
    required this.timestamp,
  });

  final int id;
  final String text;
  final bool isBot;
  final DateTime timestamp;
}

class FloatingChatbot extends StatefulWidget {
  const FloatingChatbot({
    super.key,
    this.bottomInset = 88, // keep above bottom nav
    this.rightInset = 16,
    this.draggable = true,
  });

  /// Distance from the bottom (make this ≥ your bottom nav height)
  final double bottomInset;
  final double rightInset;
  final bool draggable;

  @override
  State<FloatingChatbot> createState() => _FloatingChatbotState();
}

class _FloatingChatbotState extends State<FloatingChatbot>
    with TickerProviderStateMixin {
  bool _open = false;
  final _input = TextEditingController();
  final _scrollCtrl = ScrollController();
  double? _left; // used only when draggable = true
  double? _top;

  late final List<ChatMessage> _messages = [
    ChatMessage(
      id: 1,
      isBot: true,
      timestamp: DateTime.now(),
      text:
          "Hello! I'm your BHMCI AI assistant. I'm here to help with pregnancy questions, appointment scheduling, and health guidance. How can I assist you today?",
    ),
  ];

  // slide/scale animation for panel
  late final AnimationController _panel = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  );
  late final Animation<double> _panelScale =
      CurvedAnimation(parent: _panel, curve: Curves.easeOut);
  late final Animation<Offset> _panelSlide = Tween(
    begin: const Offset(0, .1),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: _panel, curve: Curves.easeOut));

  // keep a gentle pulse if you want (not used for glow anymore, but ok to keep)
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);
  late final Animation<double> _pulseValue =
      CurvedAnimation(parent: _pulse, curve: Curves.easeInOut);

  @override
  void dispose() {
    _panel.dispose();
    _pulse.dispose();
    _input.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _open = !_open);
    if (_open) {
      _panel.forward();
      Future.delayed(const Duration(milliseconds: 250), _scrollToBottom);
    } else {
      _panel.reverse();
    }
  }

  void _scrollToBottom() {
    if (!_scrollCtrl.hasClients) return;
    _scrollCtrl.animateTo(
      _scrollCtrl.position.maxScrollExtent + 120,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
  }

  void _send() {
    final text = _input.text.trim();
    if (text.isEmpty) return;

    final userMsg = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch,
      text: text,
      isBot: false,
      timestamp: DateTime.now(),
    );
    setState(() {
      _messages.add(userMsg);
      _input.clear();
    });
    _scrollToBottom();

    // Simulated bot response (keyword logic)
    Future.delayed(const Duration(milliseconds: 900), () {
      final lower = text.toLowerCase();
      String reply =
          "Thank you for your question. I'm here to help with pregnancy-related concerns.";

      if (lower.contains('appointment')) {
        reply =
            "I can help you schedule an appointment. Your next available slot is March 20th at 2:00 PM. Would you like me to book this for you?";
      } else if (lower.contains('weight') || lower.contains('gain')) {
        reply =
            "Based on your current week (24), a healthy weight gain range is 11–16 kg total. You're currently at +3.2 kg which is within the healthy range. Keep it up!";
      } else if (lower.contains('baby') || lower.contains('development')) {
        reply =
            "At 24 weeks, your baby is about the size of a corn cob! Hearing is improving and they can hear your voice. Want more details about this week's milestones?";
      } else if (lower.contains('symptoms') || lower.contains('feeling')) {
        reply =
            "Common symptoms at 24 weeks include back pain, mild fatigue, and occasional heartburn. If you're concerned, please consult Dr. Santos.";
      }

      final botMsg = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch + 1,
        text:
            "$reply For medical emergencies, please contact your healthcare provider immediately.",
        isBot: true,
        timestamp: DateTime.now(),
      );

      if (!mounted) return;
      setState(() => _messages.add(botMsg));
      _scrollToBottom();
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // Constants
    const double buttonSize = 64;
    const double panelWidth = 340;
    const double margin = 8;

    // === Button position (depends on draggable) ===
    double currentLeft =
        _left ?? (size.width - widget.rightInset - buttonSize);
    double currentTop =
        _top ?? (size.height - widget.bottomInset - buttonSize);

    // Clamp when draggable (keeps it on-screen)
    currentLeft =
        currentLeft.clamp(margin, size.width - buttonSize - margin);
    currentTop = currentTop.clamp(margin, size.height - buttonSize - margin);

    // For panel placement when draggable
    final double buttonBottom =
        size.height - (currentTop + buttonSize); // distance to bottom

    double panelLeft = currentLeft + buttonSize - panelWidth;
    panelLeft = panelLeft.clamp(margin, size.width - panelWidth - margin);
    final double panelBottom =
        (buttonBottom + buttonSize + 8).clamp(margin, size.height - margin - 100);

    return Stack(
      children: [
        // PANEL (Full Screen)
        if (_open)
          Positioned.fill(
            child: _animatedPanel(),
          ),

        // FLOATING BUTTON (hide when chat is open)
        if (!_open)
          widget.draggable
              ? Positioned(
                  left: currentLeft,
                  top: currentTop,
                  child: _buildDraggableButton(
                    onDrag: (dx, dy) {
                      setState(() {
                        _left = (currentLeft + dx)
                            .clamp(margin, size.width - buttonSize - margin);
                        _top = (currentTop + dy)
                            .clamp(margin, size.height - buttonSize - margin);
                      });
                    },
                  ),
                )
              : Positioned(
                  right: widget.rightInset,
                  bottom: widget.bottomInset,
                  child: _buildStaticButton(),
                ),
      ],
    );
  }

  // === Helpers ===

  Widget _animatedPanel() {
    return FadeTransition(
      opacity: _panelScale,
      child: SlideTransition(
        position: _panelSlide,
        child: ScaleTransition(
          scale: _panelScale,
          child: _ChatWindow(
            messages: _messages,
            input: _input,
            onClose: _toggle,
            onSend: _send,
            scrollCtrl: _scrollCtrl,
          ),
        ),
      ),
    );
  }

  Widget _buildStaticButton() {
    return AnimatedBuilder(
      animation: _pulseValue,
      builder: (context, _) => _cleanFab(),
    );
  }

  Widget _buildDraggableButton({
    required void Function(double dx, double dy) onDrag,
  }) {
    return AnimatedBuilder(
      animation: _pulseValue,
      builder: (context, _) {
        return GestureDetector(
          onPanUpdate: (d) => onDrag(d.delta.dx, d.delta.dy),
          child: _cleanFab(),
        );
      },
    );
  }

  /// The FAB with animated circular shadow effect
  Widget _cleanFab() {
    return AnimatedBuilder(
      animation: _pulseValue,
      builder: (context, child) {
        return Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              // Animated shadow that pulses
              BoxShadow(
                color: AppColors.primary.withOpacity(0.3 + (_pulseValue.value * 0.2)),
                blurRadius: 8 + (_pulseValue.value * 4),
                spreadRadius: 2 + (_pulseValue.value * 2),
                offset: Offset(0, 2 + (_pulseValue.value * 1)),
              ),
            ],
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: _toggle,
              customBorder: const CircleBorder(),
              splashColor: Colors.transparent,   // remove rectangular splash
              highlightColor: Colors.transparent, // remove highlight box
              child: Ink(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: _open
                        ? const [AppColors.accent, AppColors.secondary]
                        : const [AppColors.primary, AppColors.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // subtle ring only
                    IgnorePointer(
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _open ? AppColors.accent : AppColors.primary,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                    Icon(
                      _open ? LucideIcons.x : LucideIcons.messageCircle,
                      size: 26,
                      color: Colors.white,
                    ),
                    // Red notification dot
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ChatWindow extends StatelessWidget {
  const _ChatWindow({
    required this.messages,
    required this.input,
    required this.onClose,
    required this.onSend,
    required this.scrollCtrl,
  });

  final List<ChatMessage> messages;
  final TextEditingController input;
  final VoidCallback onClose;
  final VoidCallback onSend;
  final ScrollController scrollCtrl;

  String _fmtTime(DateTime t) {
    final h = t.hour % 12 == 0 ? 12 : t.hour % 12;
    final m = t.minute.toString().padLeft(2, '0');
    final ampm = t.hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $ampm';
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.xl);

    return Container(
      margin: const EdgeInsets.all(16), // Add margin for shadow effect
      decoration: BoxDecoration(
        borderRadius: radius,
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Color(0x40000000), // Shadow for floating effect
            blurRadius: 20,
            offset: Offset(0, 8),
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: SizedBox(
          width: double.infinity, // Full width
          height: double.infinity, // Full height
          child: Column(
            children: [
              // Header (gradient)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.2),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        LucideIcons.messageCircle,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'BHMCI Assistant',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 2),
                          Row(
                            children: [
                              _OnlineDot(),
                              SizedBox(width: 6),
                              Text(
                                'Available 24/7',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: onClose,
                      icon: const Icon(LucideIcons.x, color: Colors.white),
                    ),
                  ],
                ),
              ),

              // Messages
              Expanded(
                child: ListView.separated(
                  controller: scrollCtrl,
                  padding: const EdgeInsets.all(12),
                  itemCount: messages.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final m = messages[i];
                    final alignEnd = !m.isBot;
                    final bg = m.isBot ? AppColors.muted : AppColors.primary;
                    final fg = m.isBot ? AppColors.foreground : Colors.white;
                    final sub =
                        m.isBot ? AppColors.mutedForeground : Colors.white70;

                    return Row(
                      mainAxisAlignment: alignEnd
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      children: [
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 240),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: bg,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Column(
                              crossAxisAlignment: alignEnd
                                  ? CrossAxisAlignment.end
                                  : CrossAxisAlignment.start,
                              children: [
                                Text(
                                  m.text,
                                  style: TextStyle(color: fg, fontSize: 13.5),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _fmtTime(m.timestamp),
                                  style: TextStyle(color: sub, fontSize: 11),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Input
              Container(
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                padding: EdgeInsets.only(
                  left: 12,
                  right: 8,
                  top: 8,
                  bottom: 8 + MediaQuery.of(context).viewPadding.bottom,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: input,
                        onSubmitted: (_) => onSend(),
                        decoration: const InputDecoration().copyWith(
                          hintText: 'Type your message...',
                          filled: true,
                          fillColor: AppColors.inputBg,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            borderSide: const BorderSide(color: AppColors.border),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            borderSide: const BorderSide(color: AppColors.border),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            borderSide: const BorderSide(
                              color: AppColors.ring,
                              width: 1.4,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      height: 44,
                      child: UiButton(
                        onPressed: onSend,
                        child: const Icon(LucideIcons.send, size: 18),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnlineDot extends StatelessWidget {
  const _OnlineDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: Color(0xFF22C55E),
        shape: BoxShape.circle,
      ),
    );
  }
}
