/// Performance configuration for low-end devices
class PerformanceConfig {
  // Image cache configuration
  static const int imageCacheWidth = 120;
  static const int imageCacheHeight = 120;
  static const int heroImageCacheWidth = 150;
  static const int heroImageCacheHeight = 150;
  
  // Grid configuration
  static const int gridCrossAxisCount = 2;
  static const double gridSpacing = 4.0;
  static const double gridPadding = 12.0;
  
  // Animation configuration
  static const bool enableAnimations = false;
  static const Duration animationDuration = Duration(milliseconds: 0);
  
  // UI configuration
  static const double cardBorderRadius = 8.0;
  static const double buttonBorderRadius = 4.0;
  static const double inputBorderRadius = 4.0;
  
  // Font sizes (reduced for better performance)
  static const double fontSizeSmall = 8.0;
  static const double fontSizeMedium = 10.0;
  static const double fontSizeLarge = 12.0;
  static const double fontSizeXLarge = 14.0;
  static const double fontSizeXXLarge = 16.0;
  
  // Spacing configuration
  static const double spacingSmall = 2.0;
  static const double spacingMedium = 4.0;
  static const double spacingLarge = 8.0;
  static const double spacingXLarge = 12.0;
  static const double spacingXXLarge = 16.0;
  
  // Container heights
  static const double heroHeight = 200.0;
  static const double cardHeight = 120.0;
  static const double loadingHeight = 150.0;
  
  // Icon sizes
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeXLarge = 48.0;
}
