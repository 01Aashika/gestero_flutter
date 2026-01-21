pluginManagement {

    // 🔹 Flutter SDK path load
    val flutterSdkPath = run {
        val props = java.util.Properties()
        file("local.properties").inputStream().use { props.load(it) }
        props.getProperty("flutter.sdk")
            ?: throw GradleException("flutter.sdk not set in local.properties")
    }

    // 🔹 Flutter build include
    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    // 🔹 Repositories
    repositories {
        google()
        mavenCentral()
        maven { url = uri("https://google.github.io/mediapipe/") }
        gradlePluginPortal()
    }
}

plugins {
    // 🔹 Flutter plugin loader
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"

    // 🔥 Android Gradle Plugin (Firebase compatible)
    id("com.android.application") version "8.9.1" apply false
    id("com.android.library") version "8.9.1" apply false

    // 🔹 Kotlin
    id("org.jetbrains.kotlin.android") version "2.0.20" apply false

    // 🔥 Firebase Google Services plugin (IMPORTANT FIX)
    id("com.google.gms.google-services") version "4.4.2" apply false
}

// 🔹 App module
include(":app")
