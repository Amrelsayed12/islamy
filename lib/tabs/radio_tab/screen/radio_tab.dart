import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:islami_c15_friday/tabs/radio_tab/models/radio_model.dart';
import 'package:islami_c15_friday/tabs/radio_tab/servises/radio_service.dart';
import 'package:islami_c15_friday/tabs/radio_tab/models/reciter_model.dart';
import 'package:islami_c15_friday/tabs/radio_tab/servises/reciter_service.dart';


class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  final RadioService _radioService = RadioService();
  final ReciterService _reciterService = ReciterService();

  String? _currentUrl;
  bool _isPlaying = false;
  final Map<String, bool> _mutedStations = {};

  late Future<List<RadioModel>> _radiosFuture;
  late Future<List<ReciterModel>> _recitersFuture;

  bool _showRadio = true; // toggle state

  @override
  void initState() {
    super.initState();
    _radiosFuture = _radioService.fetchRadios();
    _recitersFuture = _reciterService.fetchReciters();
  }

  Future<void> _playAudio(String url) async {
    if (_currentUrl == url && _isPlaying) {
      await _audioPlayer.pause();
      setState(() => _isPlaying = false);
    } else {
      await _audioPlayer.play(UrlSource(url));
      setState(() {
        _currentUrl = url;
        _isPlaying = true;
      });
    }
  }

  Future<void> _toggleMute(String url) async {
    final isMuted = _mutedStations[url] ?? false;
    await _audioPlayer.setVolume(isMuted ? 1.0 : 0.0);
    setState(() => _mutedStations[url] = !isMuted);
  }

  Widget _buildToggleButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildToggleButton("Radio", _showRadio, () {
          setState(() => _showRadio = true);
        }),
         SizedBox(width: 10),
        _buildToggleButton("Reciters", !_showRadio, () {
          setState(() => _showRadio = false);
        }),
      ],
    );
  }

  Widget _buildToggleButton(String text, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:  EdgeInsets.symmetric(vertical: 8, horizontal: 20),
        decoration: BoxDecoration(
          color: selected ?  Color(0xFFE2BE7F) : Colors.black,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          style: GoogleFonts.elMessiri(
            textStyle: TextStyle(
              color: selected ? Colors.black : Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRadioList() {
    return FutureBuilder<List<RadioModel>>(
      future: _radiosFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return  Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else {
          final radios = snapshot.data!;
          return ListView.builder(
            itemCount: radios.length,
            itemBuilder: (context, index) {
              final radio = radios[index];
              final isPlaying = _currentUrl == radio.url && _isPlaying;
              final isMuted = _mutedStations[radio.url] ?? false;

              return _buildCard(
                title: radio.name,
                isPlaying: isPlaying,
                isMuted: isMuted,
                onPlayPause: () => _playAudio(radio.url),
                onMute: () => _toggleMute(radio.url),
              );
            },
          );
        }
      },
    );
  }

  Widget _buildReciterList() {
    return FutureBuilder<List<ReciterModel>>(
      future: _recitersFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return  Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else {
          final reciters = snapshot.data!;
          return ListView.builder(
            itemCount: reciters.length,
            itemBuilder: (context, index) {
              final reciter = reciters[index];
              final moshaf = reciter.moshaf.first; // first version
              final url = moshaf.server;

              final isPlaying = _currentUrl == url && _isPlaying;
              final isMuted = _mutedStations[url] ?? false;

              return _buildCard(
                title: reciter.name,
                isPlaying: isPlaying,
                isMuted: isMuted,
                onPlayPause: () => _playAudio(url),
                onMute: () => _toggleMute(url),
              );
            },
          );
        }
      },
    );
  }

  Widget _buildCard({
    required String title,
    required bool isPlaying,
    required bool isMuted,
    required VoidCallback onPlayPause,
    required VoidCallback onMute,
  }) {
    return Container(
      height: 130,
      margin:  EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE2BE7F),
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage(
            isPlaying
                ? "assets/images/radio_on.png"
                : "assets/images/radio_tap.png",
          ),
          alignment: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding:  EdgeInsets.all(10.0),
            child: Text(
              title,
              style: GoogleFonts.elMessiri(
                textStyle:  TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const Spacer(),
          Padding(
            padding:  EdgeInsets.only(left: 60),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(
                    isPlaying ? Icons.pause : Icons.play_arrow,
                    size: 40,
                    color: Colors.black,
                  ),
                  onPressed: onPlayPause,
                ),
                 SizedBox(width: 10),
                IconButton(
                  icon: Icon(
                    isMuted ? Icons.volume_off : Icons.volume_up,
                    size: 40,
                    color: Colors.black,
                  ),
                  onPressed: onMute,
                ),
              ],
            ),
          ),
           SizedBox(height: 10),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),
        _buildToggleButtons(),
        const SizedBox(height: 10),
        Expanded(
          child: _showRadio ? _buildRadioList() : _buildReciterList(),
        ),
      ],
    );
  }
}
