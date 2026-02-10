import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor")

    productFlavors {
        create("dev") {
            dimension = "flavor"
            applicationId = "com.example.app.dev"
            resValue(type = "string", name = "app_name", value = "App Dev")
        }
        create("uat") {
            dimension = "flavor"
            applicationId = "com.example.app.uat"
            resValue(type = "string", name = "app_name", value = "App UAT")
        }
        create("prod") {
            dimension = "flavor"
            applicationId = "com.example.app"
            resValue(type = "string", name = "app_name", value = "App")
        }
    }
}