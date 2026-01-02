plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android") // ✅ استخدم الاسم الكامل الرسمي للبلجن
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.store_app_am"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973" // ✅ تمام هنا

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = "11" // ✅ خليه نص صريح
    }

    defaultConfig {
        applicationId = "com.example.store_app_am"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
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
