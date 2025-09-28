// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/avatar1.png
  AssetGenImage get avatar1 => const AssetGenImage('assets/images/avatar1.png');

  /// File path: assets/images/avatar2.png
  AssetGenImage get avatar2 => const AssetGenImage('assets/images/avatar2.png');

  /// File path: assets/images/avatar3.png
  AssetGenImage get avatar3 => const AssetGenImage('assets/images/avatar3.png');

  /// File path: assets/images/avatar4.png
  AssetGenImage get avatar4 => const AssetGenImage('assets/images/avatar4.png');

  /// File path: assets/images/avatar5.png
  AssetGenImage get avatar5 => const AssetGenImage('assets/images/avatar5.png');

  /// File path: assets/images/flag.png
  AssetGenImage get flag => const AssetGenImage('assets/images/flag.png');

  /// File path: assets/images/onboarding.png
  AssetGenImage get onboarding =>
      const AssetGenImage('assets/images/onboarding.png');

  /// File path: assets/images/post_header.png
  AssetGenImage get postHeader =>
      const AssetGenImage('assets/images/post_header.png');

  /// File path: assets/images/post_image.png
  AssetGenImage get postImage =>
      const AssetGenImage('assets/images/post_image.png');

  /// File path: assets/images/user.png
  AssetGenImage get user => const AssetGenImage('assets/images/user.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    avatar1,
    avatar2,
    avatar3,
    avatar4,
    avatar5,
    flag,
    onboarding,
    postHeader,
    postImage,
    user,
  ];
}

class $AssetsSvgsGen {
  const $AssetsSvgsGen();

  /// File path: assets/svgs/apple.svg
  String get apple => 'assets/svgs/apple.svg';

  /// File path: assets/svgs/arrow-down.svg
  String get arrowDown => 'assets/svgs/arrow-down.svg';

  /// File path: assets/svgs/google.svg
  String get google => 'assets/svgs/google.svg';

  /// File path: assets/svgs/heart.svg
  String get heart => 'assets/svgs/heart.svg';

  /// File path: assets/svgs/info.svg
  String get info => 'assets/svgs/info.svg';

  /// File path: assets/svgs/mail.svg
  String get mail => 'assets/svgs/mail.svg';

  /// File path: assets/svgs/message-square.svg
  String get messageSquare => 'assets/svgs/message-square.svg';

  /// File path: assets/svgs/more-vertical.svg
  String get moreVertical => 'assets/svgs/more-vertical.svg';

  /// File path: assets/svgs/photo.svg
  String get photo => 'assets/svgs/photo.svg';

  /// File path: assets/svgs/send.svg
  String get send => 'assets/svgs/send.svg';

  /// File path: assets/svgs/settings.svg
  String get settings => 'assets/svgs/settings.svg';

  /// File path: assets/svgs/user-round-plus.svg
  String get userRoundPlus => 'assets/svgs/user-round-plus.svg';

  /// File path: assets/svgs/users.svg
  String get users => 'assets/svgs/users.svg';

  /// File path: assets/svgs/verified.svg
  String get verified => 'assets/svgs/verified.svg';

  /// File path: assets/svgs/volume-x.svg
  String get volumeX => 'assets/svgs/volume-x.svg';

  /// File path: assets/svgs/x.svg
  String get x => 'assets/svgs/x.svg';

  /// List of all assets
  List<String> get values => [
    apple,
    arrowDown,
    google,
    heart,
    info,
    mail,
    messageSquare,
    moreVertical,
    photo,
    send,
    settings,
    userRoundPlus,
    users,
    verified,
    volumeX,
    x,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsSvgsGen svgs = $AssetsSvgsGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
