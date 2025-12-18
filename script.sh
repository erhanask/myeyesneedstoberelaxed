#!/bin/zsh

# ==============================================================================
# GÖZ DİNLENDİRME ARACI - KURULUM SCRİPTİ
# ==============================================================================

echo "🚀 Göz Dinlendirme Aracı kurulumu (Sanal Ortam ile) başlıyor..."

# 1. Klasör yapısını oluştur
mkdir -p ~/.scripts/eye_rest_env

# 2. Sanal ortam oluştur ve kütüphaneyi kur
echo "📦 Sanal ortam oluşturuluyor ve kütüphaneler yükleniyor..."
python3 -m venv ~/.scripts/eye_rest_env
~/.scripts/eye_rest_env/bin/pip install rumps --quiet

# 3. Kullanıcı adını al
USER_NAME=$(whoami)

# 4. Python scriptini oluştur
echo "🐍 Python scripti yazılıyor..."
cat <<EOF > ~/.scripts/eye_rest_app.py
import rumps
import subprocess
import time

class EyeRestApp(rumps.App):
    def __init__(self):
        super(EyeRestApp, self).__init__("👁️ 20:00", quit_button="Çıkış")
        self.remaining_time = 1200 
        self.timer = rumps.Timer(self.update_timer, 1)
        self.timer.start()

    def update_timer(self, _):
        mins, secs = divmod(self.remaining_time, 60)
        self.title = f"👁️ {mins:02d}:{secs:02d}"
        if self.remaining_time <= 0:
            self.remind_me()
            self.remaining_time = 1200
        else:
            self.remaining_time -= 1

    @rumps.clicked("Sayacı Sıfırla")
    def reset_timer(self, _):
        self.remaining_time = 1200

    def remind_me(self):
        # Mola penceresi
        as_code = 'display dialog "20 saniye uzağa bak!" with title "Göz Dinlendirme" buttons {"Tamam"} default button "Tamam" with icon caution'
        subprocess.run(['osascript', '-e', as_code])
        rumps.notification("Mola Bitti", "Gözlerin tazelendi!", "Çalışmaya dönebilirsin.")

if __name__ == "__main__":
    EyeRestApp().run()
EOF

# 5. Launch Agent (Plist) dosyasını oluştur
echo "⚙️ Otomatik başlatma ayarları yapılıyor..."
cat <<EOF > ~/Library/LaunchAgents/com.gozdinlendir.plist
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.gozdinlendir</string>
    <key>ProgramArguments</key>
    <array>
        <string>/Users/$USER_NAME/.scripts/eye_rest_env/bin/python3</string>
        <string>/Users/$USER_NAME/.scripts/eye_rest_app.py</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
</dict>
</plist>
EOF

# 6. Servisi aktif et
launchctl unload ~/Library/LaunchAgents/com.gozdinlendir.plist 2>/dev/null
launchctl load ~/Library/LaunchAgents/com.gozdinlendir.plist

echo "✅ Kurulum tamamlandı! Menü çubuğuna bakabilirsin. 👁️"

# ==============================================================================
# UNINSTALL (KALDIRMA) KOMUTLARI
# ------------------------------------------------------------------------------
# Eğer bu aracı kaldırmak istersen aşağıdaki satırları Terminal'e sırayla yapıştır:
#
# launchctl unload ~/Library/LaunchAgents/com.gozdinlendir.plist
# rm ~/Library/LaunchAgents/com.gozdinlendir.plist
# rm -rf ~/.scripts/eye_rest_app.py ~/.scripts/eye_rest_env
# ==============================================================================