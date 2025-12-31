import 'dart:async';
import 'dart:io';

import 'package:ct_app/ct_app/global.dart';
import 'package:ct_app/ct_app/reusables.dart';
import 'package:ct_app/ct_app/utils.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketLogRoute extends StatelessWidget {
  const WebSocketLogRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const CTBackButton(), automaticallyImplyLeading: false,),
      body: Container(child: MainStateContainer()),
    );
  }
}

class MainStateContainer extends StatefulWidget {
  const MainStateContainer({super.key});

  @override
  State<MainStateContainer> createState() => MainStateContainerState();
}

class MainStateContainerState extends State<MainStateContainer> {
  final TextEditingController _textEditingController = TextEditingController();
  WebSocketChannel? _wsChannel;

  bool _isConnected = false;
  bool _wsIsConnecting = false;
  String? _failReason;

  Future<void> connectWS() async {
    final bool isRightNetwork = await isConnectedToCorrectNetwork();

    if (!isRightNetwork) {
      l.w("network is not correct");
      _wsIsConnecting = false;
      setState(() => _failReason = "incorrect network");
    }

    _wsIsConnecting = true;
    _wsChannel = WebSocketChannel.connect(Uri.parse(ws_async_url));

    try {
      await _wsChannel?.ready;
    } on SocketException catch (e) {
      l.e("error in socket connection; e=$e");
    } finally {
      _wsIsConnecting = false;
    }
  }

  void disconnectWS() {
    unawaited(_wsChannel?.sink.close());
    _wsChannel = null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StreamBuilder(
          stream: _wsChannel?.stream ?? const Stream.empty(),
          builder: (context, asyncSnapshot) {
            if (asyncSnapshot.hasData) {
              _textEditingController.text = asyncSnapshot.data.toString();
            }

            return ShadTextarea(
              enabled: false,
              maxHeight: 200,
              placeholder: (asyncSnapshot.hasData)
                  ? null
                  : const Text("future log messages will occur here."),
              controller: _textEditingController,
            );
          },
        ),
        ShadButton(
          decoration: ShadDecoration(
            border: ShadBorder.all(
              color: (_failReason != null)
                  ? Colors.redAccent
                  : Colors.transparent,
              width: 2.0,
            ),
          ),
          child: Text(
            (_failReason != null)
                ? _failReason!
                : ((_isConnected) ? "disconnect" : "connect"),
          ),
          onPressed: () {
            _failReason = null;
            if (_wsIsConnecting) {
              l.w("ws is already attempting to connect.");
              return;
            }

            if (_isConnected) {
              disconnectWS();
              setState(() => _isConnected = false);
            } else {
              connectWS();
              setState(() => _isConnected = true);
            }
          },
        ),
      ],
    );
  }
}
