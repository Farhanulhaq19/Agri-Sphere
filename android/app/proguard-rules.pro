# Keep rules for the release build (R8).
# Flutter, Google Play services, Firebase and the Flutter plugins ship their own consumer rules,
# so nothing extra is needed for them. This file stays as the place to add a rule if a library
# ever breaks in a release build only.

# Keep line numbers so a crash report from the phone can be read back.
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile
