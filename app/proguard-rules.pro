# SMCPKG_SUPPORT>>>GrokBuild002
# Retrofit / Gson
# -keepattributes Signature
# -keepattributes Exceptions
# -keep class com.apsmkimo.go2radiolive.data.remote.dto.** { *; }
# -keep class com.apsmkimo.go2radiolive.domain.model.** { *; }
# -dontwarn okhttp3.**
# -dontwarn retrofit2.**

# Play Console deobfuscation uses mapping.txt plus these attributes.
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# Gson generic signatures (TypeToken, List/Map fields) and thrown exception types.
-keepattributes Signature
-keepattributes Exceptions
-keepattributes InnerClasses,EnclosingMethod
-keepattributes RuntimeVisibleAnnotations,AnnotationDefault

# Radio-Browser DTOs. JSON keys live on @SerializedName. Gson’s own consumer
# rules keep annotated fields, and these rules also keep the field names.
-keep class com.apsmkimo.go2radiolive.data.remote.dto.** { <fields>; <init>(); }

# Persisted JSON and alarm/playback Intent JSON. Keys are the Kotlin property
# names (no @SerializedName). R8 must not rename or remove the fields, and must
# keep the no-arg constructor Gson calls when every parameter has a default.
-keep class com.apsmkimo.go2radiolive.domain.model.RadioStation { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.domain.model.PodcastShow { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.domain.model.CountResult { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.domain.model.CatalogLanguage { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.alarm.WakeAlarm { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.domain.station.PlayFailureRecord { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.data.local.CategoryCatalogStore$HubEntry { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.data.local.CategoryCatalogStore$ListEntry { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.data.local.CategoryCatalogStore$Snapshot { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.data.local.PodcastCatalogStore$RegionEntry { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.data.local.PodcastCatalogStore$Snapshot { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.data.local.PodcastEpisodeStore$Payload { <fields>; <init>(); }

# Apple podcast chart and lookup JSON parsed with Gson.fromJson.
# LookupItem.feedUrl also has @SerializedName("feedUrl").
-keep class com.apsmkimo.go2radiolive.data.repository.PodcastRepositoryImpl$ChartResponse { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.data.repository.PodcastRepositoryImpl$ChartFeed { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.data.repository.PodcastRepositoryImpl$ChartItem { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.data.repository.PodcastRepositoryImpl$LookupResponse { <fields>; <init>(); }
-keep class com.apsmkimo.go2radiolive.data.repository.PodcastRepositoryImpl$LookupItem { <fields>; <init>(); }

# DataStore stores SpatialAudioMode with Enum.name (OFF, NATURAL, SURROUND, ORBIT).
-keepclassmembers enum com.apsmkimo.go2radiolive.domain.model.SpatialAudioMode {
    public static <fields>;
}

# OkHttp, Retrofit, Gson, Media3, AdMob, UMP, and Play Billing ship consumer rules.
-dontwarn okhttp3.**
-dontwarn retrofit2.**
# SMCPKG_SUPPORT<<<GrokBuild002
