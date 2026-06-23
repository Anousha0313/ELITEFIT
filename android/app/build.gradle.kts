//plugins {
//    id("com.android.application")
//    id("kotlin-android")
//    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
//    id("dev.flutter.flutter-gradle-plugin")
//    id("com.google.gms.google-services")
//}
//android {
//    namespace = "com.example.newproject"
//    compileSdk = 34
//    ndkVersion = "27.0.12077973"
//    compileOptions {
//        sourceCompatibility = JavaVersion.VERSION_11
//        targetCompatibility = JavaVersion.VERSION_11
//    }
//
//    kotlinOptions {
//        jvmTarget = "11"
//
//    }
//
//    defaultConfig {
//        applicationId = "com.example.newproject"
//        minSdk = 21 // ✅ Explicitly set this
//        targetSdk = 34
//        versionCode = 1
//        versionName = "1.0"
//    }
//
//    buildTypes {
//        release {
//            // TODO: Add your own signing config for the release build.
//            // Signing with the debug keys for now, so `flutter run --release` works.
//            signingConfig = signingConfigs.getByName("debug")
//        }
//    }
//}
//flutter {
//    source = "../.."
//}
//dependencies {
//    implementation(platform("com.google.firebase:firebase-bom:32.7.0"))  // ✅ Required
//    implementation("com.google.firebase:firebase-auth-ktx")              // ✅ Required
//    implementation("androidx.core:core-ktx:1.10.1")
//    implementation("com.google.firebase:firebase-messaging:24.1.1")
//// Example
//}
//
plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.newproject"
    compileSdk = 35
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = "11" // ✅ Correct
    }

    defaultConfig {
        applicationId = "com.example.newproject"
        minSdk = 24
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    implementation(platform("com.google.firebase:firebase-bom"))
    implementation("com.google.firebase:firebase-auth-ktx")
    implementation("androidx.core:core-ktx")
    implementation("com.google.firebase:firebase-messaging")
}
