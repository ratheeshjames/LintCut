# LintCut R8 / ProGuard Rules

# Preserve source/line metadata for readable stack traces without leaking local paths
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# Room Database, Entities, DAOs, and generated _Impl classes
-keep class * extends androidx.room.RoomDatabase
-keepclassmembers class * extends androidx.room.RoomDatabase {
    public <methods>;
}
-keep class com.lintcut.app.data.local.*_Impl { *; }
-keep @androidx.room.Entity class *
-keepclassmembers @androidx.room.Entity class * {
    <fields>;
    <init>(...);
}
-keep @androidx.room.Dao interface *
-dontwarn androidx.room.paging.**

# Kotlinx Serialization (@Serializable Navigation routes & Backup JSON DTOs)
-keepattributes *Annotation*,InnerClasses,Signature
-dontnote kotlinx.serialization.AnnotationsKt

-keepclassmembers class kotlinx.serialization.json.** {
    *** Companion;
}
-keepclasseswithmembers class kotlinx.serialization.json.** {
    kotlinx.serialization.KSerializer serializer(...);
}

-keep,includedescriptorclasses class com.lintcut.app.**$$serializer { *; }
-keepclassmembers class com.lintcut.app.** {
    *** Companion;
}
-keepclasseswithmembers class com.lintcut.app.** {
    kotlinx.serialization.KSerializer serializer(...);
}

-keep @kotlinx.serialization.Serializable class com.lintcut.app.ui.navigation.** { *; }
-keep @kotlinx.serialization.Serializable class com.lintcut.app.data.repository.** { *; }
