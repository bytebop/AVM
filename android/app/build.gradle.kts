plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // Must be applied AFTER Android/Kotlin plugins
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.anesthesia_volume_manager"
    compileSdk = 36

    defaultConfig {
        applicationId = "com.example.anesthesia_volume_manager"
        minSdk = flutter.minSdkVersion
        targetSdk = 36
        versionCode = 1
        versionName = "0.1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = "17"
    }
}

flutter {
    source = "../.."
}
