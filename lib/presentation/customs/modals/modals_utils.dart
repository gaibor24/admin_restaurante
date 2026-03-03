// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import 'generic_modal.dart';

class ModalsUtils {
  static Future<void> genericModal(
    BuildContext context, {
    String image = '',
    String title = '',
    String subtitle = '',
    String? valueAccept,
    VoidCallback? onAccept,
    bool showCancelButton = true,
    Color? imageColor,
    bool isVerifyConnection = false,
    Widget? child,
  }) async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      barrierColor: Colors.black.withOpacity(0.3),
      builder: (context) {
        return _FloatingModal(
          child: GenericModal(
            image: image,
            isVerifyConnection: isVerifyConnection,
            imageColor: imageColor,
            title: title,
            subtitle: subtitle,
            valueAccept: valueAccept,
            onAccept: onAccept,
            showCancelButton: showCancelButton,
            child: child,
          ),
        );
      },
    );
  }
}

class _FloatingModal extends StatefulWidget {
  final Widget child;

  const _FloatingModal({required this.child});

  @override
  State<_FloatingModal> createState() => _FloatingModalState();
}

class _FloatingModalState extends State<_FloatingModal> {
  Offset _offset = const Offset(0, 1); // 👇 empieza fuera de pantalla

  @override
  void initState() {
    super.initState();
    // 🔥 después de un frame, dispara la animación hacia arriba
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _offset = Offset.zero);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom + 20,
      ),
      child: AnimatedSlide(
        offset: _offset,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: _offset == Offset.zero ? 1 : 0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeIn,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            padding: const EdgeInsets.symmetric(vertical: 25),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
