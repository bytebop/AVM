import java.util.Properties

pluginManagement {
    // Read flutter.sdk from local.properties
    val properties = Properties()
    file("local.properties").inputStream().use { properties.load(it) }
    val flutterSdkPath = properties.getProperty("flutter.sdk")
        ?: error("flutter.sdk not set in local.properties")

    // This is the critical part that makes dev.flutter.flutter-gradle-plugin resolvable.
    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    // Flutter plugin loader (required by recent Flutter templates)
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"

    // You can keep these versions; they match modern Flutter toolchains.
    id("com.android.application") version "8.2.2" apply false
    id("com.android.library") version "8.2.2" apply false
    id("org.jetbrains.kotlin.android") version "1.9.22" apply false
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.PREFER_SETTINGS)
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.name = "anesthesia_volume_manager"
include(":app")