# react-native-077-android

Prebuilt Ubuntu 22.04 Android CI container image for React Native 0.77 builds.

## Included Toolchain

- Base: `reactnativecommunity/react-native-android:v22.0`
- Node.js `22.x` & Yarn `1.22.22`
- OpenJDK `17` (`JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64`)
- Android SDK (`ANDROID_HOME=/opt/android`):
  - `platforms;android-36` (+ `android-37.0`)
  - `build-tools;36.0.0` (+ `37.0.0`), `apksigner` on `PATH`
  - `platform-tools`, `cmdline-tools`, `cmake;3.30.5`, `ndk;28.2.13676358`
- `google-cloud-cli` (`gcloud`)
- `firebase-tools` `15.21.0` (`firebase`)

## Usage

```yaml
image: ghcr.io/dominicstop/react-native-077-android:node22-sdk36
```
