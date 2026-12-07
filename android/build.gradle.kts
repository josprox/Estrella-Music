@file:Suppress("DEPRECATION")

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

// audiotags 1.4.x still declares compileSdk 31, while its AndroidX
// dependencies require API 34+. Keep the override local to that plugin.
subprojects {
    if (name == "audiotags") {
        afterEvaluate {
            (extensions.getByName("android") as com.android.build.gradle.LibraryExtension)
                .compileSdkVersion(37)
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

