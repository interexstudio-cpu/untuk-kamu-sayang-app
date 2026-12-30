cd ~
rm -rf my-networth-apk
mkdir -p my-networth-apk
unzip ~/storage/downloads/My-Networth-APK-Project.zip -d my-networth-apk
cd my-networth-apk
ls -la
cd ~
rm -rf .git my-networth-apk
mkdir -p my-networth-apk
unzip -o ~/storage/downloads/My-Networth-APK-Project.zip -d my-networth-apk
cd my-networth-apk
git init
git branch -M main
cat << 'EOF' > .gitignore
*.jks
*.keystore
*.apk
*.aab
local.properties
.gradle/
build/
EOF

git config user.name "interexstudio-cpu"
git config user.email "interexstudio@gmail.com"
git add -A
git commit -m "Upload project My Networth APK"
git remote add origin https://github.com/interexstudio-cpu/my-networth-apk.git
git push -u origin main
termux-setup-storage
pkg update && pkg upgrade -y
pkg install -y unzip git nodejs-lts
mkdir -p ~/untuk-kamu-sayang-build
unzip ~/storage/downloads/untuk-kamu-sayang-app.zip -d ~/untuk-kamu-sayang-build
cd ~/untuk-kamu-sayang-build
ls -la
termux-setup-storage
pkg update && pkg upgrade -y
pkg install -y unzip git nodejs-lts
mkdir -p ~/untuk-kamu-sayang-build
unzip ~/storage/downloads/untuk-kamu-sayang-app.zip -d ~/untuk-kamu-sayang-build
cd ~/untuk-kamu-sayang-build
ls -la
mkdir -p www
mv index.html manifest.json sw.js icon.svg www/
npm init -y
npm install @capacitor/core @capacitor/cli @capacitor/android
npx cap init "Untuk Kamu Sayang" "com.samsul.untukkamosayang" --web-dir=www
npx cap add android
mkdir -p .github/workflows
cat <<'EOF' > .github/workflows/build-apk.yml
name: Build APK - Untuk Kamu Sayang

on:
  workflow_dispatch:
  push:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: 20

      - name: Install dependencies
        run: npm ci

      - name: Sync Capacitor Android
        run: npx cap sync android

      - name: Setup Java
        uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: 17

      - name: Build Debug APK
        working-directory: android
        run: chmod +x gradlew && ./gradlew assembleDebug

      - name: Upload APK Artifact
        uses: actions/upload-artifact@v4
        with:
          name: untuk-kamu-sayang-debug-apk
          path: android/app/build/outputs/apk/debug/app-debug.apk
EOF

cat <<'EOF' > .gitignore
node_modules/
.DS_Store
*.log
EOF

