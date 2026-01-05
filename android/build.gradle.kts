
buildscript {
    repositories {
        google()
        mavenCentral()
        maven(url = "https://chaquo.com/maven")   // ✅ Add Chaquopy repo
    }
    dependencies {
        classpath("com.android.tools.build:gradle:8.9.1")  // ✅ Your AGP version
        classpath("com.chaquo.python:gradle:16.0.0")       // ✅ Chaquopy plugin
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
