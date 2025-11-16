start-emulator:
	emulator -avd Pixel_4_API_34

build-android:
	ionic build
	ionic cap sync android

run-android:
	ionic cap run android
