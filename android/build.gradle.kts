// --------------------
// CLEAN + CORRECT BUILD.GRADLE FOR FLUTTER
// No plugin versions here — versions set in settings.gradle
// --------------------

buildscript { }

plugins {
    id("com.android.application") apply false
    id("com.android.library") apply false
    id("org.jetbrains.kotlin.android") apply false
}

// Flutter build directory fix (recommended by Flutter)
val newBuildDir = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newDir = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newDir)
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
