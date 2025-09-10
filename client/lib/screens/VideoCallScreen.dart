import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

class VideoCallScreen extends StatefulWidget {
  const VideoCallScreen({super.key});

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  final _localRenderer = RTCVideoRenderer();
  MediaStream? _localStream;
  bool _micEnabled = true;
  bool _videoEnabled = true;

  @override
  void initState() {
    super.initState();
    _initRenderer();
    _initLocalStream();
  }

  Future<void> _initRenderer() async {
    await _localRenderer.initialize();
  }

  Future<void> _initLocalStream() async {
    try {
      final stream = await navigator.mediaDevices.getUserMedia({
        'audio': true,
        'video': {
          'facingMode': 'user', // front camera on mobile
        },
      });

      setState(() {
        _localStream = stream;
        _localRenderer.srcObject = stream;
      });
    } catch (e) {
      debugPrint("Error getting user media: $e");
    }
  }

  void _toggleMic() {
    if (_localStream != null) {
      for (var track in _localStream!.getAudioTracks()) {
        track.enabled = !_micEnabled;
      }
      setState(() {
        _micEnabled = !_micEnabled;
      });
    }
  }

  void _toggleVideo() {
    if (_localStream != null) {
      for (var track in _localStream!.getVideoTracks()) {
        track.enabled = !_videoEnabled;
      }
      setState(() {
        _videoEnabled = !_videoEnabled;
      });
    }
  }

  @override
  void dispose() {
    _localRenderer.dispose();
    _localStream?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Local video preview
          RTCVideoView(
            _localRenderer,
            mirror: true,
          ),

          // Floating bar at the bottom
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Mute button
                  IconButton(
                    icon: Icon(
                      _micEnabled ? Icons.mic : Icons.mic_off,
                      color: Colors.white,
                    ),
                    onPressed: _toggleMic,
                  ),

                  const SizedBox(width: 20),

                  // Turn off video button
                  IconButton(
                    icon: Icon(
                      _videoEnabled ? Icons.videocam : Icons.videocam_off,
                      color: Colors.white,
                    ),
                    onPressed: _toggleVideo,
                  ),

                  const SizedBox(width: 20),

                  // Finish call button
                  CircleAvatar(
                    backgroundColor: Colors.red,
                    radius: 24,
                    child: IconButton(
                      icon: const Icon(Icons.call_end, color: Colors.white),
                      onPressed: () {
                        Navigator.pop(context);
                      },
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
}
