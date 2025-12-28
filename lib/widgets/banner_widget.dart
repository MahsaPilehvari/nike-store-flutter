import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nike_store/data/model/banner.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BannerWidget extends StatefulWidget {
  final List<BannerSlider> banner;
  const BannerWidget({super.key, required this.banner});

  @override
  State<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<BannerWidget> {
  final PageController _controller = PageController(initialPage: 0);
  late Future<void> _initFuture;

  @override
  void initState() {
    super.initState();
    _initFuture = Future.value();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return Stack(
            children: [
              AspectRatio(
                aspectRatio: 2,
                child: PageView.builder(
                  physics: BouncingScrollPhysics(),
                  controller: _controller,
                  itemCount: widget.banner.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(12),
                        child: CachedNetworkImage(
                          imageUrl: widget.banner[index].image,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (widget.banner.isNotEmpty)
                Positioned(
                  bottom: 4,
                  right: 0,
                  left: 0,
                  child: Center(
                    child: SmoothPageIndicator(
                      controller: _controller,
                      count: widget.banner.length,
                      axisDirection: Axis.horizontal,
                      effect: WormEffect(
                        spacing: 4.0,
                        radius: 4.0,
                        dotWidth: 16.0,
                        dotHeight: 4.0,
                        paintStyle: PaintingStyle.fill,
                        strokeWidth: 1.5,
                        dotColor: const Color.fromARGB(255, 200, 198, 198),
                        activeDotColor: Colors.lightBlueAccent,
                      ),
                    ),
                  ),
                )
              else
                SizedBox.shrink(),
            ],
          );
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
