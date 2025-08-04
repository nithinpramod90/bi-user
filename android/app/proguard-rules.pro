# Flutter and Kotlin support
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.embedding.** { *; }

# Keep all annotations
-keepattributes *Annotation*

# Prevent shrinking of Flutter-related classes
-keep class com.example.brands_info.** { *; }

# Keep Play Core library classes used by Flutter's deferred components
-keep class com.google.android.play.core.** { *; }
-dontwarn com.google.android.play.core.**
