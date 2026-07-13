
import 'package:flutter/material.dart';
import 'package:youtube/widgets/ytActionButtonWidget.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Videoplayerscreen extends StatefulWidget {
  const Videoplayerscreen({super.key});

  @override
  State<Videoplayerscreen> createState() => _VideoplayerscreenState();
}
class _VideoplayerscreenState extends State<Videoplayerscreen> {
  late YoutubePlayerController _controller;
  String textValue = "Subscribe";
  bool isliked = false;
  bool isDisliked = false;

  @override
  void initState() {
    super.initState();

    final videoId = YoutubePlayer.convertUrlToId(
      "https://www.youtube.com/watch?v=_mJ94cgYpEI",
    );

    _controller = YoutubePlayerController(
      initialVideoId: videoId!,
      flags: const YoutubePlayerFlags(autoPlay: true, mute: false, loop: true),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Widget _buildActionButton(IconData icon, String label) {
  //   return Container(
  //     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  //     decoration: BoxDecoration(
  //       color: Colors.grey.shade100,
  //       borderRadius: BorderRadius.circular(20),
  //     ),
  //     child: Row(
  //       children: [
  //         Icon(icon, size: 20, color: Colors.black),
  //         const SizedBox(width: 6),
  //         Text(
  //           label,
  //           style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget suggestedVideo(Color color, String title) {
  //   return Padding(
  //     padding: const EdgeInsets.only(bottom: 12),
  //     child: Column(
  //       children: [
  //         Container(height: 220, width: double.infinity, color: color),
  //         const SizedBox(height: 8),
  //         Row(
  //           children: [
  //             const CircleAvatar(radius: 20, child: Icon(Icons.person)),
  //             const SizedBox(width: 10),
  //             Expanded(
  //               child: Text(
  //                 title,
  //                 style: const TextStyle(fontWeight: FontWeight.w600),
  //               ),
  //             ),
  //             const Icon(Icons.more_vert),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerBuilder(
      player: YoutubePlayer(
        controller: _controller,
        showVideoProgressIndicator: true,
        progressIndicatorColor: Colors.red,
        progressColors: const ProgressBarColors(
          playedColor: Colors.red,
          handleColor: Colors.redAccent,
        ),
      ),
      builder: (context, player) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              children: [
                // Video Player
                player,

                // Scrollable Content
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "[Hindi Dub] SPY×FAMILY - Episode 43 (S3E06) | Anime studio",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            "1.5M views • 11 years ago",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade700,
                            ),
                          ),

                          const SizedBox(height: 16),

                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 20,
                                backgroundImage: NetworkImage(
                                  "https://yt3.ggpht.com/hL4_6TXgK_FlEPGxHxjOmThfKaRnn-7TZDM2dy4XaEQ-5phtJRLuZ8fVGKIEF-A63t4KPyvfOw=s88-c-k-c0x00ffffff-no-rj",
                                ),
                              ),

                              const SizedBox(width: 12),

                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Anime studio",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "7.1M subscribers",
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    if (textValue == "Subscribe") {
                                      textValue = "Subscribed";
                                    } else {
                                      textValue = "Subscribe";
                                    }
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: textValue == "Subscribe"? Colors.grey.shade300 : Colors.black,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        textValue,
                                        style: TextStyle(
                                          color: textValue =="Subscribe" ? Colors.black : Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (isliked == false) {
                                        isliked = true;
                                      } else {
                                        isliked = false;
                                      }
                                    });
                                  },
                                  child: buildActionButton(
                                    isliked
                                        ? Icons.thumb_up
                                        : Icons.thumb_up_alt_outlined,
                                    "1.5K",
                                  ),
                                ),
                                const SizedBox(width: 8),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (isDisliked == false) {
                                        isDisliked = true;
                                      } else {
                                        isDisliked = false;
                                      }
                                    });
                                  },
                                  child: buildActionButton(
                                    isDisliked
                                        ? Icons.thumb_down
                                        : Icons.thumb_down_alt_outlined,
                                    "Dislike",
                                  ),
                                ),
                                const SizedBox(width: 8),
                                buildActionButton(
                                  Icons.reply_outlined,
                                  "Share",
                                ),
                                const SizedBox(width: 8),
                                buildActionButton(
                                  Icons.download_outlined,
                                  "Download",
                                ),
                                const SizedBox(width: 8),
                                buildActionButton(
                                  Icons.library_add_outlined,
                                  "Save",
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),

                          const Text(
                            "Suggested Videos",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 12),

                          suggestedVideo(
                            Colors.grey,
                            "NASA discovers alien life on Mars",
                             'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcST3i1NIouE7PhQIGsZPNUE-BlmW5_lWF42NaBYkU0huw&s=10',
                             'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRT3Nx1pJ0-L62rozHTnaYdl39iijbAMTmDf6WuDNMMpQ&s',
                          ),

                          suggestedVideo(Colors.red, 
                          "Top 10 Doraemon Gadgets", 
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSemJTIqIB1JwtCcpc4UjRdJAHG2ZlojPSpRYEn1i_9bw&s=10',
                          'https://wallpapers.com/images/featured/doraemon-6ag1ry72uy2s9jmg.jpg',),

                          suggestedVideo(
                            Colors.green,
                            "Shinchan Funny Moments",
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGopMHCrf4j0niByAxCoeXegJIMo6tY3sKCZvPI4lrTA&s=10',
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5z3MC2r_K_QE1Uxc4e_9_ypmk39_a1BWF0O9MAB9A9Q&s=10',
                          ),

                          suggestedVideo(
                            Colors.blue,
                            "Amazing Space Documentary",
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRzgcdtRKAiRlgOMAn2i5JzubWWoErEAl1XgEySPYMFkA&s=10',
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTGvJqKuQu5oBeGz2D5jcgtsJyqD4PygFmpqvXM9QmydQ&s',
                          ),

                          suggestedVideo(
                            Colors.orange,
                            "Flutter Complete Course",
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxuiQt3M18Sgd8GEIetQNK_BM0aqf0_2L-yhIh8TrAaA&s=10',
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRwLmOp3T9BI1zCBjTvA3kIWCo-atcWWcA1oeoXJKDvCg&s=10',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
