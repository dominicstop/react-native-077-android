FROM reactnativecommunity/react-native-android:v22.0

LABEL org.opencontainers.image.source="https://github.com/dominicstop/react-native-077-android" \
      org.opencontainers.image.description="Prebuilt Android CI image for React Native 0.77 (Node 22, JDK 17, Android SDK 36, NDK 28.2, gcloud, Firebase CLI)"

ENV DEBIAN_FRONTEND=noninteractive \
    ANDROID_HOME=/opt/android \
    ANDROID_SDK_ROOT=/opt/android \
    FIREBASE_VERSION=15.21.0

RUN apt-get update && apt-get install -y --no-install-recommends \
      apt-transport-https ca-certificates curl gnupg xz-utils \
    && mkdir -p /usr/share/keyrings \
    && curl -fsSL https://packages.cloud.google.com/apt/doc/apt-key.gpg \
       | gpg --dearmor -o /usr/share/keyrings/cloud.google.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main" \
       > /etc/apt/sources.list.d/google-cloud-sdk.list \
    && apt-get update && apt-get install -y --no-install-recommends google-cloud-cli \
    && rm -rf /var/lib/apt/lists/*

RUN yes | sdkmanager --licenses >/dev/null || true \
    && sdkmanager "platforms;android-36" "build-tools;36.0.0" \
    && ln -sf /opt/android/build-tools/36.0.0/apksigner /usr/local/bin/apksigner

RUN curl -fsSL "https://github.com/firebase/firebase-tools/releases/download/v${FIREBASE_VERSION}/firebase-tools-linux" \
      -o /usr/local/bin/firebase \
    && chmod +x /usr/local/bin/firebase

ENV PATH="/opt/android/build-tools/36.0.0:${PATH}"
